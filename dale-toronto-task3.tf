#John will create the vpc
#Creates Toronto Subnet
resource "google_compute_subnetwork" "dale-subnet-toronto" {
  name                     = "dale-subnet-toronto"
  ip_cidr_range            = "10.22.0.0/24"
  region                   = "northamerica-northeast2"
  network                  = google_compute_network.balerica-vpc.id
  private_ip_google_access = true

}

#Create cloud router for Toronto
resource "google_compute_router" "router-toronto" {
  name    = "router-toronto"
  region  = "northamerica-northeast2"
  network = google_compute_network.balerica-vpc.id
}

#Create NAT Gateway
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_nat
resource "google_compute_router_nat" "nat-toronto" {
  name   = "nat-toronto"
  router = google_compute_router.router-toronto.name
  region = "northamerica-northeast2"

  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  nat_ip_allocate_option             = "MANUAL_ONLY"

  subnetwork {
    name                    = google_compute_subnetwork.dale-subnet-toronto.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  nat_ips = [google_compute_address.nat-toronto.self_link]
}

#Graps external address?
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_address
resource "google_compute_address" "nat-toronto" {
  name         = "nat-toronto"
  address_type = "EXTERNAL"
  network_tier = "PREMIUM"
  #Theo deleted this line
  /*depends_on = [google_project_service.compute]*/
  region = "northamerica-northeast2"

}

#ssh firewall rule
resource "google_compute_firewall" "allow-ssh-toronto" {
  name    = "allow-ssh-toronto"
  network = google_compute_network.balerica-vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_firewall" "allow-http-toronto" {
  name    = "allow-web-toronto"
  network = google_compute_network.balerica-vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_instance_template" "app-toronto" {
  name = "app-toronto-template-terraform"
  #region is needed when the subnet is not in the default region
  region       = "northamerica-northeast2"
  description  = "This template is used to clone our vm"
  machine_type = "e2-medium"

  # Create a new disk from an image and set as boot disk
  disk {
    source_image = "debian-cloud/debian-12"
    boot         = true
  }

  # Network Configurations 
  network_interface {
    subnetwork = google_compute_subnetwork.dale-subnet-toronto.id
    # Include this section to give the VM an external IP address
    /*access_config {// Ephemeral public IP
          } */
  }
  # Install Webserver using file() function
  metadata_startup_script = file("./dale-startup-t-dot.sh")
}

# https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/compute_zones
  # Datasource: Get a list of Google Compute zones that are UP in a region
  data "google_compute_zones" "available-toronto" {
    status = "UP"
    region       = "northamerica-northeast2" #(optional if provider default is set)
  }

  # https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_region_instance_group_manager
  # Resource: Managed Instance Group
  resource "google_compute_region_instance_group_manager" "app-toronto"  {
    depends_on         = [google_compute_router_nat.nat-toronto]
    name               = "app-toronto-mig"
    base_instance_name = "app-toronto"
    #There is not auto scaler so we are using target size
    #target_size = 2
    region       = "northamerica-northeast2" #(optional if provider default is set)

    # Compute zones to be used for VM creation
    distribution_policy_zones = data.google_compute_zones.available-toronto.names

    # Instance Template
    version {
      instance_template = google_compute_instance_template.app-toronto.id
    }

    # Named Port
    named_port {
      name = "webserver"
      port = 80
    }

    # # Autohealing Config
    # auto_healing_policies {
    #   health_check      = google_compute_region_health_check.app.id
    #   initial_delay_sec = 300
    # }
  }


# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_region_autoscaler
# Resource: MIG Autoscaling
resource "google_compute_region_autoscaler" "app-asg-toronto" {
  name   = "app-autoscaler-toronto"
  region       = "northamerica-northeast2" #(optional if provider default is set)
  target = google_compute_region_instance_group_manager.app-toronto.id

  autoscaling_policy {
    max_replicas    = 2
    min_replicas    = 1
    cooldown_period = 60

    # 50% CPU for autoscaling event
    cpu_utilization {
      target = 0.60
    }
  }
}

#Outputs/lists the zones used in Toronto
# https://developer.hashicorp.com/terraform/language/functions/join
output "compute_zones-toronto" {
  description = "Comma-separated compute zones"
  # convert set into string delimited by commas (CSV) before output
  value = join(", ", data.google_compute_zones.available-toronto.names)
  }
