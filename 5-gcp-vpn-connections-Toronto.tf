# GCP Network Infrastructure
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_network
# GCP Network Infrastructure 
resource "google_compute_network" "dale-vpc" {
  provider = google.toronto
  project  = var.naming_convention-8-10["toronto"].project_id

  name                    = "dale-vpc"
  auto_create_subnetworks = false
}

#GCP toronto Subnetwork 
resource "google_compute_subnetwork" "dale-subnet-toronto" {
  provider      = google.toronto
  name          = "dale-subnet-toronto"
  ip_cidr_range = "10.22.0.0/24"
  region        = var.naming_convention-8-10["toronto"].region
  network       = google_compute_network.dale-vpc.id
}




# GCP HA VPN Gateway
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_ha_vpn_gateway
resource "google_compute_ha_vpn_gateway" "gcp-to-gcp-vpn-gw-toronto-1" {
  provider = google.toronto
  project  = var.naming_convention-8-10["toronto"].project_id
  name     = "gcp-to-gcp-vpn-gw-toronto-1"
  region   = var.naming_convention-8-10["toronto"].region
  network  = google_compute_network.dale-vpc.id
}

#A second vpn for to expand to four tunnels.
resource "google_compute_ha_vpn_gateway" "gcp-to-gcp-vpn-gw-toronto-2" {
  provider = google.toronto
  project  = var.naming_convention-8-10["toronto"].project_id
  name     = "gcp-to-gcp-vpn-gw-toronto-2"
  region   = var.naming_convention-8-10["toronto"].region
  network  = google_compute_network.dale-vpc.id
}

# GCP Cloud Router
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router

resource "google_compute_router" "gcp-to-gcp-cloud-router-toronto" {
  provider = google.toronto
  project  = var.naming_convention-8-10["toronto"].project_id
  name     = "gcp-to-gcp-cloud-router-toronto"
  region   = var.naming_convention-8-10["toronto"].region
  network  = google_compute_network.dale-vpc.id
  bgp {
    asn               = 65522 #GCP ASN for toronto
    advertise_mode    = "CUSTOM"
    advertised_groups = ["ALL_SUBNETS"]
    advertised_ip_ranges {
      range = "10.220.0.0/24" #I used 10.22.0.0/16 for gcp VPC/gcp subnet 
    }
  }
}

# GCP Firewall Rules
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall
# Allow IPSEC traffic
resource "google_compute_firewall" "allow_ipsec_from_gcp-toronto" {
  provider = google.toronto
  project  = var.naming_convention-8-10["toronto"].project_id
  name     = "allow-ipsec-from-other-gcp-account-toronto" #gcp uses ipsec/ does gcp?
  network  = google_compute_network.dale-vpc.name
  allow {
    protocol = "udp"
    ports    = ["500", "4500"]
  }
  source_ranges = ["0.0.0.0/0"
    # #gcp_vpn_connection.gcp-to-gcp-vpn1.tunnel1-toronto_address,
    # google_compute_vpn_tunnel.tunnel0-south-africa.self_link,
    # #gcp_vpn_connection.gcp-to-gcp-vpn1.tunnel2-toronto_address,
    # google_compute_vpn_tunnel.tunnel1-south-africa.self_link,
    # #gcp_vpn_connection.gcp-to-gcp-vpn2.tunnel1-toronto_address,
    # google_compute_vpn_tunnel.tunnel2-south-africa.self_link,
    # #gcp_vpn_connection.gcp-to-gcp-vpn2.tunnel2-toronto_address
    # google_compute_vpn_tunnel.tunnel3-south-africa.self_link
  ]
  direction   = "EGRESS"
  target_tags = ["vpn-access"]
  priority    = 1000
}

# # Allow VPN traffic
resource "google_compute_firewall" "allow-vpn-traffic-toronto" {
  provider = google.toronto
  project  = var.naming_convention-8-10["toronto"].project_id
  name     = "allow-vpn-traffic-toronto"
  network  = google_compute_network.dale-vpc.name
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
  direction     = "EGRESS"
  target_tags   = ["vpn-access"]
}
