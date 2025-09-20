# GCP VPN Tunnels
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_vpn_tunnel
# Tunnel 0 to south africa
resource "google_compute_vpn_tunnel" "tunnel0-singapore-to-south-africa" {
  provider              = google.singapore
  project               = var.naming_convention-8-10["singapore"].project_id
  name                  = "tunnel0-singapore-to-south-africa"
  region                = var.naming_convention-8-10["singapore"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-1.id
  vpn_gateway_interface = 0
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-1.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key1
  router                = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  ike_version           = 2
}

# Tunnel 1 to south africa
resource "google_compute_vpn_tunnel" "tunnel1-singapore-to-south-africa" {
  provider              = google.singapore
  project               = var.naming_convention-8-10["singapore"].project_id
  name                  = "tunnel1-singapore-to-south-africa"
  region                = var.naming_convention-8-10["singapore"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-1.id
  vpn_gateway_interface = 1
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-1.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key2
  router                = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  ike_version           = 2
}

#Tunnel 2 to south africa
resource "google_compute_vpn_tunnel" "tunnel2-singapore-to-south-africa" {
  provider              = google.singapore
  project               = var.naming_convention-8-10["singapore"].project_id
  name                  = "tunnel2-singapore-to-south-africa"
  region                = var.naming_convention-8-10["singapore"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-2.id
  vpn_gateway_interface = 0
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-2.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key3
  router                = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  ike_version           = 2
}

# Tunnel 3 to south africa
resource "google_compute_vpn_tunnel" "tunnel3-singapore-to-south-africa" {
  provider              = google.singapore
  project               = var.naming_convention-8-10["singapore"].project_id
  name                  = "tunnel3-singapore-to-south-africa"
  region                = var.naming_convention-8-10["singapore"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-2.id
  vpn_gateway_interface = 1
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-south-africa-2.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key4
  router                = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  ike_version           = 2
}

# GCP Router Interface and Peer Connection
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_interface
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_peer
# Tunnel 0 to south africa
resource "google_compute_router_interface" "gcp-router-interface-tunnel0-singapore-to-south-africa" {
  provider = google.singapore
  #project  = var.naming_convention-8-10["singapore"].project_id
  name     = "gcp-router-interface-tunnel0-singapore-to-south-africa"
  router   = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region   = var.naming_convention-8-10["singapore"].region
  ip_range = "169.254.0.1/30" #From the GCP HUB

  vpn_tunnel = google_compute_vpn_tunnel.tunnel0-singapore-to-south-africa.name
}

resource "google_compute_router_peer" "gcp-router-peer-tunnel0-singapore-to-south-africa" {
  provider = google.singapore
  #project         = var.naming_convention-8-10["singapore"].project_id
  name                      = "gcp-router-peer-tunnel0-singapore-to-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region                    = var.naming_convention-8-10["singapore"].region
  peer_ip_address           = "169.254.0.2"
  peer_asn                  = 65525 #south-africa
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel0-singapore-to-south-africa.name
}

# Tunnel 1 to south africa
resource "google_compute_router_interface" "gcp-router-interface-tunnel1-singapore-to-south-africa" {
  provider   = google.singapore
  project    = var.naming_convention-8-10["singapore"].project_id
  name       = "gcp-router-interface-tunnel1-singapore-to-south-africa"
  router     = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region     = var.naming_convention-8-10["singapore"].region
  ip_range   = "169.254.1.1/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel1-singapore-to-south-africa.name
}

resource "google_compute_router_peer" "gcp-router-peer-tunnel1-singapore-to-south-africa" {
  provider                  = google.singapore
  project                   = var.naming_convention-8-10["singapore"].project_id
  name                      = "gcp-router-peer-tunnel1-singapore-to-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region                    = var.naming_convention-8-10["singapore"].region
  peer_ip_address           = "169.254.1.2"
  peer_asn                  = 65525 #south-africa
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel1-singapore-to-south-africa.name
}

# Tunnel 2 to south africa
resource "google_compute_router_interface" "gcp-router-interface-tunnel2-singapore-to-south-africa" {
  provider   = google.singapore
  project    = var.naming_convention-8-10["singapore"].project_id
  name       = "gcp-router-interface-tunnel2-singapore-to-south-africa"
  router     = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region     = var.naming_convention-8-10["singapore"].region
  ip_range   = "169.254.2.1/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel2-singapore-to-south-africa.name
}
resource "google_compute_router_peer" "gcp-router-peer-tunnel2-singapore-to-south-africa" {
  provider                  = google.singapore
  project                   = var.naming_convention-8-10["singapore"].project_id
  name                      = "gcp-router-peer-tunnel2-singapore-to-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region                    = var.naming_convention-8-10["singapore"].region
  peer_ip_address           = "169.254.2.2"
  peer_asn                  = 65525 #south-africa
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel2-singapore-to-south-africa.name
}

# Tunnel 3 to south africa
resource "google_compute_router_interface" "gcp-router-interface-tunnel3-singapore-to-south-africa" {
  provider   = google.singapore
  project    = var.naming_convention-8-10["singapore"].project_id
  name       = "gcp-router-interface-tunnel3-singapore-to-south-africa"
  router     = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region     = var.naming_convention-8-10["singapore"].region
  ip_range   = "169.254.3.1/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel3-singapore-to-south-africa.name
}
resource "google_compute_router_peer" "gcp-router-peer-tunnel3-singapore-to-south-africa" {
  provider                  = google.singapore
  project                   = var.naming_convention-8-10["singapore"].project_id
  name                      = "gcp-router-peer-tunnel3-singapore-to-south-africa"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-singapore.name
  region                    = var.naming_convention-8-10["singapore"].region
  peer_ip_address           = "169.254.3.2"
  peer_asn                  = 65525 #south-africa
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel3-singapore-to-south-africa.name
}


