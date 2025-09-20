# GCP Network Infrastructure
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_network
# GCP Network Infrastructure 
resource "google_compute_network" "balerica-vpc" {
  provider                = google.singapore
  project                 = var.naming_convention-8-10["singapore"].project_id
  name                    = "balerica-vpc"
  auto_create_subnetworks = false
}

#GCP singapore Subnetwork 
resource "google_compute_subnetwork" "balerica-publicsub-singapore" {
  provider      = google.singapore
  name          = "balerica-publicsub-singapore"
  ip_cidr_range = "10.20.0.0/24"
  region        = var.naming_convention-8-10["singapore"].region
  network       = google_compute_network.balerica-vpc.id
}




# GCP HA VPN Gateway
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_ha_vpn_gateway
resource "google_compute_ha_vpn_gateway" "gcp-to-gcp-vpn-gw-singapore-1" {
  provider = google.singapore
  project  = var.naming_convention-8-10["singapore"].project_id
  name     = "gcp-to-gcp-vpn-gw-singapore-1"
  region   = var.naming_convention-8-10["singapore"].region
  network  = google_compute_network.balerica-vpc.id
}

#A second vpn for to expand to four tunnels.
resource "google_compute_ha_vpn_gateway" "gcp-to-gcp-vpn-gw-singapore-2" {
  provider = google.singapore
  project  = var.naming_convention-8-10["singapore"].project_id
  name     = "gcp-to-gcp-vpn-gw-singapore-2"
  region   = var.naming_convention-8-10["singapore"].region
  network  = google_compute_network.balerica-vpc.id
}

# GCP Cloud Router
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router

resource "google_compute_router" "gcp-to-gcp-cloud-router-singapore" {
  provider = google.singapore
  project  = var.naming_convention-8-10["singapore"].project_id
  name     = "gcp-to-gcp-cloud-router-singapore"
  region   = var.naming_convention-8-10["singapore"].region
  network  = google_compute_network.balerica-vpc.id
  bgp {
    asn               = 65520 #GCP ASN for singapore
    advertise_mode    = "CUSTOM"
    advertised_groups = ["ALL_SUBNETS"]
    advertised_ip_ranges {
      range = "10.200.0.0/24" #I used 10.20.0.0/24 for gcp VPC/gcp subnet 
    }
  }
}

# GCP Firewall Rules
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall
# Allow IPSEC traffic
resource "google_compute_firewall" "allow_ipsec_from_gcp-singapore" {
  provider = google.singapore
  project  = var.naming_convention-8-10["singapore"].project_id
  name     = "allow-ipsec-from-other-gcp-account-singapore" #gcp uses ipsec/ does gcp?
  network  = google_compute_network.balerica-vpc.name
  allow {
    protocol = "udp"
    ports    = ["500", "4500"]
  }
  source_ranges = ["0.0.0.0/0"
    # #gcp_vpn_connection.gcp-to-gcp-vpn1.tunnel1-singapore_address,
    # google_compute_vpn_tunnel.tunnel0-toronto.self_link,
    # #gcp_vpn_connection.gcp-to-gcp-vpn1.tunnel2-singapore_address,
    # google_compute_vpn_tunnel.tunnel1-toronto.self_link,
    # #gcp_vpn_connection.gcp-to-gcp-vpn2.tunnel1-singapore_address,
    # google_compute_vpn_tunnel.tunnel2-toronto.self_link,
    # #gcp_vpn_connection.gcp-to-gcp-vpn2.tunnel2-singapore_address
    # google_compute_vpn_tunnel.tunnel3-toronto.self_link
  ]
  direction   = "EGRESS"
  target_tags = ["vpn-access"]
  priority    = 1000
}

# # Allow VPN traffic
resource "google_compute_firewall" "allow-vpn-traffic-singapore" {
  provider = google.singapore
  project  = var.naming_convention-8-10["singapore"].project_id
  name     = "allow-vpn-traffic-singapore"
  network  = google_compute_network.balerica-vpc.name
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
