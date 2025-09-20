#Adding a spoke to each tunnel of the Hub
#spoke for tunnel 0 from hub / singapore to south-africa
resource "google_network_connectivity_spoke" "spoke-tunnel0-singapore-connected-to-south-africa" {
  provider    = google.singapore
  name        = "vpn-tunnel-0-spoke-singapore-connected-to-south-africa"
  location    = var.naming_convention-8-10["singapore"].region
  description = "A sample spoke with a linked VPN Tunnel-singapore" #Temporary Hub
  labels = {
    label-one = "value-one"
  }
  hub = google_network_connectivity_hub.Balerica_hub-John.id
  linked_vpn_tunnels {
    uris                       = [google_compute_vpn_tunnel.tunnel0-singapore-to-south-africa.self_link]
    site_to_site_data_transfer = true
    include_import_ranges      = ["ALL_IPV4_RANGES"]
  }
}

#spoke for tunnel 1 from hub / singapore to south-africa
resource "google_network_connectivity_spoke" "spoke-tunnel1-singapore-connected-to-south-africa" {
  provider    = google.singapore
  name        = "vpn-tunnel-1-spoke-singapore-connected-to-south-africa"
  location    = var.naming_convention-8-10["singapore"].region
  description = "A sample spoke with a linked VPN Tunnel-singapore" #Temporary Hub
  labels = {
    label-one = "value-one"
  }
  hub = google_network_connectivity_hub.Balerica_hub-John.id
  linked_vpn_tunnels {
    uris                       = [google_compute_vpn_tunnel.tunnel1-singapore-to-south-africa.self_link]
    site_to_site_data_transfer = true
    include_import_ranges      = ["ALL_IPV4_RANGES"]
  }
}

#spoke for tunnel 2 from hub / singapore to south-africa
resource "google_network_connectivity_spoke" "spoke-tunnel2-singapore-connected-to-south-africa" {
  provider    = google.singapore
  name        = "vpn-tunnel-2-spoke-singapore-connected-to-south-africa"
  location    = var.naming_convention-8-10["singapore"].region
  description = "A sample spoke with a linked VPN Tunnel-singapore" #Temporary Hub
  labels = {
    label-one = "value-one"
  }
  hub = google_network_connectivity_hub.Balerica_hub-John.id
  linked_vpn_tunnels {
    uris                       = [google_compute_vpn_tunnel.tunnel2-singapore-to-south-africa.self_link]
    site_to_site_data_transfer = true
    include_import_ranges      = ["ALL_IPV4_RANGES"]
  }
}

#spoke for tunnel 3 from hub / singapore to south-africa
resource "google_network_connectivity_spoke" "spoke-tunnel3-singapore-connected-to-south-africa" {
  provider    = google.singapore
  name        = "vpn-tunnel-3-spoke-singapore-connected-to-south-africa"
  location    = var.naming_convention-8-10["singapore"].region
  description = "A sample spoke with a linked VPN Tunnel-singapore" #Temporary Hub
  labels = {
    label-one = "value-one"
  }
  hub = google_network_connectivity_hub.Balerica_hub-John.id
  linked_vpn_tunnels {
    uris                       = [google_compute_vpn_tunnel.tunnel3-singapore-to-south-africa.self_link]
    site_to_site_data_transfer = true
    include_import_ranges      = ["ALL_IPV4_RANGES"]
  }
}
