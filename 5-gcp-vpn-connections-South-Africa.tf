# GCP Network Infrastructure
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_network
# GCP Network Infrastructure 
resource "google_compute_network" "cass-vpc" {
  provider                = google.south-africa
  project                 = var.naming_convention-8-10["south-africa"].project_id
  name                    = "cass-vpc"
  auto_create_subnetworks = false
}

#GCP south-africa Subnetwork 
resource "google_compute_subnetwork" "cass-subnet-south-africa" {
  provider      = google.south-africa
  name          = "cass-subnet-south-africa"
  ip_cidr_range = "10.25.0.0/24"
  region        = var.naming_convention-8-10["south-africa"].region
  network       = google_compute_network.cass-vpc.id
}



# GCP HA VPN Gateway
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_ha_vpn_gateway
resource "google_compute_ha_vpn_gateway" "gcp-to-gcp-vpn-gw-south-africa-1" {
  provider = google.south-africa
  project  = var.naming_convention-8-10["south-africa"].project_id
  name     = "gcp-to-gcp-vpn-gw-south-africa-1"
  region   = var.naming_convention-8-10["south-africa"].region
  network  = google_compute_network.cass-vpc.id

}

#I need two more interfaces to expand two tunnels to four
resource "google_compute_ha_vpn_gateway" "gcp-to-gcp-vpn-gw-south-africa-2" {
  provider = google.south-africa
  project  = var.naming_convention-8-10["south-africa"].project_id
  name     = "gcp-to-gcp-vpn-gw-south-africa-2"
  region   = var.naming_convention-8-10["south-africa"].region
  network  = google_compute_network.cass-vpc.id
}

# GCP Cloud Router
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router
resource "google_compute_router" "gcp-to-gcp-cloud-router-south-africa" {
  provider = google.south-africa
  project  = var.naming_convention-8-10["south-africa"].project_id
  name     = "gcp-to-gcp-cloud-router-south-africa"
  region   = var.naming_convention-8-10["south-africa"].region
  network  = google_compute_network.cass-vpc.id
  bgp {
    asn               = 65525 #GCP ASN for south-africa
    advertise_mode    = "CUSTOM"
    advertised_groups = ["ALL_SUBNETS"]
    advertised_ip_ranges {
      range = "10.250.0.0/24" #I used 10.25.0.0/24 for gcp subnet 
    }
  }
}

# GCP Firewall Rules
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall
# Allow IPSEC traffic
resource "google_compute_firewall" "allow_ipsec_from_gcp-south-africa" {
  provider = google.south-africa
  project  = var.naming_convention-8-10["south-africa"].project_id
  name     = "allow-ipsec-from-other-gcp-account-south-africa" #gcp uses ipsec/ does gcp?
  network  = google_compute_network.cass-vpc.name
  allow {
    protocol = "udp"
    ports    = ["500", "4500"]
  }
  source_ranges = ["0.0.0.0/0"

    # google_compute_vpn_tunnel.tunnel0-toronto.self_link,

    # google_compute_vpn_tunnel.tunnel1-toronto.self_link,

    # google_compute_vpn_tunnel.tunnel2-toronto.self_link,

    # google_compute_vpn_tunnel.tunnel3-toronto.self_link
  ]
  direction   = "INGRESS"
  target_tags = ["vpn-access"]
  priority    = 1000
}
# Allow VPN traffic
resource "google_compute_firewall" "allow-vpn-traffic-south-africa" {
  provider = google.south-africa
  project  = var.naming_convention-8-10["south-africa"].project_id
  name     = "allow-vpn-traffic-south-africa"
  network  = google_compute_network.cass-vpc.name
  allow {
    protocol = "udp"
    ports    = ["500", "4500"]
  }
  allow {
    protocol = "icmp"
  }
  allow {
    protocol = "esp"
  }
  source_ranges = ["0.0.0.0/0"]
  direction     = "INGRESS"
  target_tags   = ["vpn-access"]
}
