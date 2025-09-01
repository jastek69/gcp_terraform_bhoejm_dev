#Commenting out VPC, because John is doing the VPC.
#If I want to run the code again I would have to reverse the commenting.
#create south africa vpc
# resource "google_compute_network" "balerica-vpc" {
#   name                            = "balerica-vpc"
#   routing_mode                    = "REGIONAL"
#   auto_create_subnetworks         = false
#   mtu                             = 1460
#   delete_default_routes_on_create = false
# }

#creates south africa subnet
resource "google_compute_subnetwork" "cass-subnet-southafrica" {
  name                     = "cass-subnet-southafrica"
  ip_cidr_range            = "10.25.0.0/24"
  region                   = "africa-south1"
  network                  = google_compute_network.balerica-vpc.id
  private_ip_google_access = true
}

#creates south africa router 
resource "google_compute_router" "southafrica-router" {
  name    = "southafrica-router"
  region  = "africa-south1"
  network = google_compute_network.balerica-vpc.id
}


#creates south africa southafrica-nat 
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_southafrica-nat
resource "google_compute_router_nat" "southafrica-nat" {

  name   = "southafrica-nat"
  router = google_compute_router.southafrica-router.name
  region = "africa-south1"
  #network                  = google_compute_network.balerica-vpc.id
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  nat_ip_allocate_option             = "MANUAL_ONLY"

subnetwork {
    name                    = google_compute_subnetwork.cass-subnet-southafrica.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
    }

  nat_ips = [google_compute_address.southafrica-nat.self_link]
}
#}


# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_address
 resource "google_compute_address" "southafrica-nat" {
  name         = "southafrica-nat"
  address_type = "EXTERNAL"
  network_tier = "PREMIUM"

}
#creates south africa firewall
resource "google_compute_firewall" "allow-ssh-southafrica" {
 name    = "allow-ssh-southafrica"
  network = google_compute_network.balerica-vpc.name

  allow {
   protocol = "tcp"
    ports    = ["22"]
 }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_firewall" "allow-http-southafrica" {
 name    = "allow-web-southafrica"
  network = google_compute_network.balerica-vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
}

#creates template for vm instances and manage instance group (MIG)
#From 7b-Templates

# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_region_instance_template
# https://developer.hashicorp.com/terraform/language/functions/file
# Google Compute Engine: Regional Instance Template
resource "google_compute_instance_template" "app-southafrica" {
  name = "app-southafrica-template-terraform"
  #region is needed when the subnet is not in the default region
  region       = "africa-south1"
  description  = "This template is used to clone our vm"
  machine_type = "e2-medium"

  # Create a new disk from an image and set as boot disk
  disk {
    source_image = "debian-cloud/debian-12"
    boot         = true
  }

  # Network Configurations 
  network_interface {
    subnetwork = google_compute_subnetwork.cass-subnet-southafrica.id
    # Include this section to give the Vsubnetn external IP address
   /* access_config {// Ephemeral public IP
          }*/ 
  }
  # Install Webserver using file() function
 metadata_startup_script = file("./cass-startup.sh")
}

  #From 9-mig
  # https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/compute_zones
  # Datasource: Get a list of Google Compute zones that are UP in a region
 data "google_compute_zones" "available-southafrica" {
   status = "UP"
   region = "africa-south1" #(optional if provider default is set)
  }

  # https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_region_instance_group_manager
  # Resource: Managed Instance Group

  resource "google_compute_region_instance_group_manager" "app-mig-southafrica"  {
  depends_on         = [google_compute_router_nat.southafrica-nat]
    name               = "app-mig-southafrica"
    base_instance_name = "app-mig-southafrica"
    # There is not auto scaler so we are using target size
    # target_size = 2
    region = "africa-south1" #(optional if provider default is set)

    #Compute zones to be used for VM creation
   distribution_policy_zones = data.google_compute_zones.available-southafrica.names

    #Instance Template
    version {
     instance_template = google_compute_instance_template.app-southafrica.id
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

  #helps outputs zones for south africa regions
  # https://developer.hashicorp.com/terraform/language/functions/join
output "compute_zones-southafrica" {
  description = "Comma-separated compute zones"
  # convert set into string delimited by commas (CSV) before output
  value = join(", ", data.google_compute_zones.available-southafrica.names)
  }
  
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_region_autoscaler
# Resource: MIG Autoscaling
resource "google_compute_region_autoscaler" "app-asg-southafrica" {
  name   = "app-autoscaler-southafrica"
  region       = "africa-south1" #(optional if provider default is set)
  target = google_compute_region_instance_group_manager.app-mig-southafrica.id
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


