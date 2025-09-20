# GCP VPN Tunnels
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_vpn_tunnel
# Tunnel 0
resource "google_compute_vpn_tunnel" "tunnel0-south-africa" {
  provider              = google.south-africa
  project               = var.naming_convention-8-10["south-africa"].project_id
  name                  = "tunnel0-south-africa"
  region                = var.naming_convention-8-10["south-africa"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-1.id
  vpn_gateway_interface = 0
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-1.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key1
  router                = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  ike_version           = 2
}

# Tunnel 1
resource "google_compute_vpn_tunnel" "tunnel1-south-africa" {
  provider              = google.south-africa
  project               = var.naming_convention-8-10["south-africa"].project_id
  name                  = "tunnel1-south-africa"
  region                = var.naming_convention-8-10["south-africa"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-1.id
  vpn_gateway_interface = 1
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-1.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key2
  router                = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  ike_version           = 2
}

# Tunnel 2
resource "google_compute_vpn_tunnel" "tunnel2-south-africa" {
  provider              = google.south-africa
  project               = var.naming_convention-8-10["south-africa"].project_id
  name                  = "tunnel2-south-africa"
  region                = var.naming_convention-8-10["south-africa"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-2.id
  vpn_gateway_interface = 0
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-2.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key3
  router                = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  ike_version           = 2
}

# Tunnel 3
resource "google_compute_vpn_tunnel" "tunnel3-south-africa" {
  provider              = google.south-africa
  project               = var.naming_convention-8-10["south-africa"].project_id
  name                  = "tunnel3-south-africa"
  region                = var.naming_convention-8-10["south-africa"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-2.id
  vpn_gateway_interface = 1
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-2.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key4
  router                = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  ike_version           = 2
}

# GCP Router Interface and Peer Connection
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_interface
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_peer
# Tunnel 0
resource "google_compute_router_interface" "gcp-router-interface-tunnel0-south-africa" {
  provider = google.south-africa
  #project  = var.naming_convention-8-10["south-africa"].project_id
  name     = "gcp-router-interface-tunnel0-south-africa"
  router   = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region   = var.naming_convention-8-10["south-africa"].region
  ip_range = "169.254.0.2/30"

  vpn_tunnel = google_compute_vpn_tunnel.tunnel0-south-africa.name
}
resource "google_compute_router_peer" "gcp-router-peer-tunnel0-south-africa" {
  provider = google.south-africa
  #project         = var.naming_convention-8-10["south-africa"].project_id
  name                      = "gcp-router-peer-tunnel0-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region                    = var.naming_convention-8-10["south-africa"].region
  peer_ip_address           = "169.254.0.1"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel0-south-africa.name
}

# Tunnel 1
resource "google_compute_router_interface" "gcp-router-interface-tunnel1-south-africa" {
  provider   = google.south-africa
  project    = var.naming_convention-8-10["south-africa"].project_id
  name       = "gcp-router-interface-tunnel1-south-africa"
  router     = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region     = var.naming_convention-8-10["south-africa"].region
  ip_range   = "169.254.1.2/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel1-south-africa.name
}
resource "google_compute_router_peer" "gcp-router-peer-tunnel1-south-africa" {
  provider                  = google.south-africa
  project                   = var.naming_convention-8-10["south-africa"].project_id
  name                      = "gcp-router-peer-tunnel1-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region                    = var.naming_convention-8-10["south-africa"].region
  peer_ip_address           = "169.254.1.1"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel1-south-africa.name
}

#Tunnel 2
resource "google_compute_router_interface" "gcp-router-interface-tunnel2-south-africa" {
  provider   = google.south-africa
  name       = "gcp-router-interface-tunnel2-south-africa"
  router     = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region     = var.naming_convention-8-10["south-africa"].region
  ip_range   = "169.254.2.2/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel2-south-africa.name
}

resource "google_compute_router_peer" "gcp-router-peer-tunnel2-south-africa" {
  provider                  = google.south-africa
  project                   = var.naming_convention-8-10["south-africa"].project_id
  name                      = "gcp-router-peer-tunnel2-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region                    = var.naming_convention-8-10["south-africa"].region
  peer_ip_address           = "169.254.2.1"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel2-south-africa.name
}

# Tunnel 3
resource "google_compute_router_interface" "gcp-router-interface-tunnel3-south-africa" {
  provider   = google.south-africa
  project    = var.naming_convention-8-10["south-africa"].project_id
  name       = "gcp-router-interface-tunnel3-south-africa"
  router     = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region     = var.naming_convention-8-10["south-africa"].region
  ip_range   = "169.254.3.2/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel3-south-africa.name
}

resource "google_compute_router_peer" "gcp-router-peer-tunnel3-south-africa" {
  provider        = google.south-africa
  project         = var.naming_convention-8-10["south-africa"].project_id
  name            = "gcp-router-peer-tunnel3-south-africa"
  router          = google_compute_router.gcp-to-gcp-cloud-router-south-africa.name
  region          = var.naming_convention-8-10["south-africa"].region
  peer_ip_address = "169.254.3.1"
  #peer_asn                  = 65501 #gcp asn fom 6-10-25 diagram
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel3-south-africa.name
}