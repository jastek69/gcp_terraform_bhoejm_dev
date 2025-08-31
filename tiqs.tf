# =============================================================
#                           VPC
# =============================================================

resource "google_compute_network" "tiqs-vpc" {
  name                    = "tiqs-vpc"
  auto_create_subnetworks = false
  
  routing_mode = "GLOBAL"
}

# =============================================================
#                         Subnet
# =============================================================

resource "google_compute_subnetwork" "tiqs-subnet" {
  name                     = "tiqs-subnet"
  ip_cidr_range            = "10.23.0.0/24"
  region                   = "southamerica-east1"
  network                  = google_compute_network.tiqs-vpc.id
  private_ip_google_access = true
}

# =============================================================
#                    Instance Template
# =============================================================

resource "google_compute_instance_template" "tiqs-instance-template" {
  name         = "tiqs"
  description  = "TIQS Instance Template"
  machine_type = "e2-medium"
  region       = "southamerica-east1"

  disk {
    source_image = "debian-cloud/debian-12"
    boot         = true
  }

  network_interface {
    subnetwork = google_compute_subnetwork.tiqs-subnet.id
    access_config {}
  }

  tags = ["tiqs"]

  metadata_startup_script = file("./tiqs.sh")
}

# =============================================================
#               Managed Instance Group (MIG)
# =============================================================

resource "google_compute_region_instance_group_manager" "tiqs" {
  name               = "tiqs-mig"
  region             = "southamerica-east1"
  base_instance_name = "tiqs"
  target_size        = 2

  version {
    instance_template = google_compute_instance_template.tiqs-instance-template.self_link
  }

  distribution_policy_zones = [
    "southamerica-east1-a",
    "southamerica-east1-b"
    ]

  named_port {
    name = "http"
    port = 80
  }

  auto_healing_policies {
  health_check      = google_compute_health_check.tsa-health-check.id
  initial_delay_sec = 60
  }
}