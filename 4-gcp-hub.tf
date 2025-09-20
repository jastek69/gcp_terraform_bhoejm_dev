#GCP Create Hub/ Will be John/ 
#https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/network_connectivity_spoke#example-usage---network-connectivity-spoke-vpn-tunnel-basic
resource "google_network_connectivity_hub" "Balerica_hub-John" {
  provider    = google.singapore #change to john's alias
  name        = "Balerica_hub-John"
  description = "Balerica_hub-John"
  labels = {
    label-two = "value-one"
  }
}