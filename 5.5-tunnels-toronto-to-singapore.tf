# GCP VPN Tunnels
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_vpn_tunnel
# Tunnel 0 to singapore

resource "google_compute_vpn_tunnel" "tunnel0-toronto-to-singapore" {
  provider              = google.toronto
  project               = var.naming_convention-8-10["toronto"].project_id
  name                  = "tunnel0-toronto-to-singapore"
  region                = var.naming_convention-8-10["toronto"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-toronto-1.id
  vpn_gateway_interface = 0
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-1.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key1
  router                = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  ike_version           = 2
}

# Tunnel 1 to singapore

resource "google_compute_vpn_tunnel" "tunnel1-toronto-to-singapore" {
  provider              = google.toronto
  project               = var.naming_convention-8-10["toronto"].project_id
  name                  = "tunnel1-toronto-to-singapore"
  region                = var.naming_convention-8-10["toronto"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-toronto-1.id
  vpn_gateway_interface = 1
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-1.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key2
  router                = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  ike_version           = 2
}

#Tunnel 2 to singapore

resource "google_compute_vpn_tunnel" "tunnel2-toronto-to-singapore" {
  provider              = google.toronto
  project               = var.naming_convention-8-10["toronto"].project_id
  name                  = "tunnel2-toronto-to-singapore"
  region                = var.naming_convention-8-10["toronto"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-toronto-2.id
  vpn_gateway_interface = 0
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-2.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key3
  router                = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  ike_version           = 2
}

# Tunnel 3 to singapore

resource "google_compute_vpn_tunnel" "tunnel3-toronto-to-singapore" {
  provider              = google.toronto
  project               = var.naming_convention-8-10["toronto"].project_id
  name                  = "tunnel3-toronto-to-singapore"
  region                = var.naming_convention-8-10["toronto"].region
  vpn_gateway           = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-toronto-2.id
  vpn_gateway_interface = 1
  peer_gcp_gateway      = google_compute_ha_vpn_gateway.gcp-to-gcp-vpn-gw-singapore-2.id
  shared_secret         = var.shared_secret["wolfpack"].secret_key4
  router                = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  ike_version           = 2
}

# GCP Router Interface and Peer Connection
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_interface
# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_router_peer
# Tunnel 0 to singapore

resource "google_compute_router_interface" "gcp-router-interface-tunnel0-toronto-to-singapore" {
  provider = google.toronto
  #project  = var.naming_convention-8-10["toronto"].project_id
  name     = "gcp-router-interface-tunnel0-toronto-to-singapore"
  router   = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region   = var.naming_convention-8-10["toronto"].region
  ip_range = "169.254.4.1/30" #From the GCP HUB

  vpn_tunnel = google_compute_vpn_tunnel.tunnel0-toronto-to-singapore.name
}

resource "google_compute_router_peer" "gcp-router-peer-tunnel0-toronto-to-singapore" {
  provider = google.toronto
  #project         = var.naming_convention-8-10["toronto"].project_id
  name                      = "gcp-router-peer-tunnel0-toronto-to-singapore"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region                    = var.naming_convention-8-10["toronto"].region
  peer_ip_address           = "169.254.4.2"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel0-toronto-to-singapore.name
}

# Tunnel 1 to singapore

resource "google_compute_router_interface" "gcp-router-interface-tunnel1-toronto-to-singapore" {
  provider   = google.toronto
  project    = var.naming_convention-8-10["toronto"].project_id
  name       = "gcp-router-interface-tunnel1-toronto-to-singapore"
  router     = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region     = var.naming_convention-8-10["toronto"].region
  ip_range   = "169.254.5.1/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel1-toronto-to-singapore.name
}

resource "google_compute_router_peer" "gcp-router-peer-tunnel1-toronto-to-singapore" {
  provider                  = google.toronto
  project                   = var.naming_convention-8-10["toronto"].project_id
  name                      = "gcp-router-peer-tunnel1-toronto-to-singapore"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region                    = var.naming_convention-8-10["toronto"].region
  peer_ip_address           = "169.254.5.2"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel1-toronto-to-singapore.name
}

# Tunnel 2 to singapore

resource "google_compute_router_interface" "gcp-router-interface-tunnel2-toronto-to-singapore" {
  provider   = google.toronto
  project    = var.naming_convention-8-10["toronto"].project_id
  name       = "gcp-router-interface-tunnel2-toronto-to-singapore"
  router     = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region     = var.naming_convention-8-10["toronto"].region
  ip_range   = "169.254.6.1/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel2-toronto-to-singapore.name
}
resource "google_compute_router_peer" "gcp-router-peer-tunnel2-toronto-to-singapore" {
  provider                  = google.toronto
  project                   = var.naming_convention-8-10["toronto"].project_id
  name                      = "gcp-router-peer-tunnel2-toronto-to-singapore"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region                    = var.naming_convention-8-10["toronto"].region
  peer_ip_address           = "169.254.6.2"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel2-toronto-to-singapore.name
}

# Tunnel 3 to singapore

resource "google_compute_router_interface" "gcp-router-interface-tunnel3-toronto-to-singapore" {
  provider   = google.toronto
  project    = var.naming_convention-8-10["toronto"].project_id
  name       = "gcp-router-interface-tunnel3-toronto-to-singapore"
  router     = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region     = var.naming_convention-8-10["toronto"].region
  ip_range   = "169.254.7.1/30"
  vpn_tunnel = google_compute_vpn_tunnel.tunnel3-toronto-to-singapore.name
}
resource "google_compute_router_peer" "gcp-router-peer-tunnel3-toronto-to-singapore" {
  provider                  = google.toronto
  project                   = var.naming_convention-8-10["toronto"].project_id
  name                      = "gcp-router-peer-tunnel3-toronto-to-singapore"
  router                    = google_compute_router.gcp-to-gcp-cloud-router-toronto.name
  region                    = var.naming_convention-8-10["toronto"].region
  peer_ip_address           = "169.254.7.2"
  peer_asn                  = 65520 #singapore-Hub
  advertised_route_priority = 100
  interface                 = google_compute_router_interface.gcp-router-interface-tunnel3-toronto-to-singapore.name
}
