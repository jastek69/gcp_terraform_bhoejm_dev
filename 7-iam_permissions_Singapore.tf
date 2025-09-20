# # IAM Policies and Roles
# variable "iam_member-singapore" {
#   description = "IAM member to grant roles"
#   type        = string
#   default     = "serviceAccount:terraform-service@gcpworldboss3-11-25.iam.gserviceaccount.com" #add to singapore terraform service account
#   #default     = "user:king.konvoy1@gmail.com" # Original user:your-email@example.com #Switch with John since he's the HUb / jastek.sweeney@gmail.com
#   #default     = var.naming_convention-8-10["singapore"].iam_member_email #Variables are not allowed
# }

# # Grant Compute Network Admin role
# #https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account_iam
# resource "google_project_iam_binding" "network_admin-singapore" {
#   provider = google.singapore                                   # Update with your project variable
#   project  = var.naming_convention-8-10["singapore"].project_id # Update with your variable
#   role     = "roles/compute.networkAdmin"
#   #role     = "roles/compute.securityAdmin"

#   members = [
#     #var.naming_convention-8-10["singapore"].iam_member_email
#     var.naming_convention-8-10["singapore"].iam_member_serviceAccount
#   ] #wolfpack emails from notion #add to my terraform service account


#   # members = [
#   # var.iam_member, jastek.sweeney@gmail.com, cassiem.davids316@gmail.com, dwayne.dawes12@gmail.com, daquietstorm22@gmail.com, youralltoeasy@gmail.com, UriahVictorious@gmail.com,benjam9191@gmail.com, roycebilliot@gmail.com,dolomosesjr@gmail.com, pnauls@gmail.com 
#   # ] #wolfpack emails from notion
# }


# # Grant Compute Network Admin role
# #https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account_iam
# resource "google_project_iam_binding" "hub_admin-singapore" {
#   provider = google.singapore                                   # Update with your project variable
#   project  = var.naming_convention-8-10["singapore"].project_id # Update with your variable
#   #role     = "roles/compute.networkAdmin"
#   role = "roles/networkconnectivity.hubAdmin"

#   members = [
#     #var.naming_convention-8-10["singapore"].iam_member_email
#     var.naming_convention-8-10["singapore"].iam_member_serviceAccount
#   ] #wolfpack emails from notion #add to my terraform service account


#   # members = [
#   # var.iam_member, jastek.sweeney@gmail.com, cassiem.davids316@gmail.com, dwayne.dawes12@gmail.com, daquietstorm22@gmail.com, youralltoeasy@gmail.com, UriahVictorious@gmail.com,benjam9191@gmail.com, roycebilliot@gmail.com,dolomosesjr@gmail.com, pnauls@gmail.com 
#   # ] #wolfpack emails from notion
# }

# # Grant Compute networkUser role
# #https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account_iam
# resource "google_project_iam_binding" "networkUser-singapore" {
#   provider = google.singapore                                   # Update with your project variable
#   project  = var.naming_convention-8-10["singapore"].project_id # Update with your variable
#   #role     = "roles/compute.networkAdmin"
#   role = "roles/compute.networkUser"

#   members = [
#     #var.naming_convention-8-10["singapore"].iam_member_email
#     var.naming_convention-8-10["singapore"].iam_member_serviceAccount
#   ] #wolfpack emails from notion #add to my terraform service account


#   # members = [
#   # var.iam_member, jastek.sweeney@gmail.com, cassiem.davids316@gmail.com, dwayne.dawes12@gmail.com, daquietstorm22@gmail.com, youralltoeasy@gmail.com, UriahVictorious@gmail.com,benjam9191@gmail.com, roycebilliot@gmail.com,dolomosesjr@gmail.com, pnauls@gmail.com 
#   # ] #wolfpack emails from notion
# }


# # Create custom IAM role
# resource "google_project_iam_custom_role" "custom_vpn_gateway_user-singapore" {
#   provider    = google.singapore # Update with your project variable
#   role_id     = "customVpnGatewayUser"
#   title       = "Custom VPN Gateway User"
#   description = "Allows using VPN gateways"
#   permissions = ["compute.vpnGateways.use"]
#   stage       = "GA" # General Availability (stable for production)
# }

# # Assign custom role (equivalent to third gcloud command)
# resource "google_project_iam_binding" "custom_vpn_binding-singapore" {
#   provider = google.singapore                                   # Update with your project variable
#   project  = var.naming_convention-8-10["singapore"].project_id # Update with your variable
#   role     = "projects/${var.naming_convention-8-10["singapore"].project_id}/roles/${google_project_iam_custom_role.custom_vpn_gateway_user-singapore.role_id}"

#   members = [
#     #var.naming_convention-8-10["singapore"].iam_member_email
#     var.naming_convention-8-10["singapore"].iam_member_serviceAccount
#   ]

#   # Ensure custom role is created first
#   depends_on = [google_project_iam_custom_role.custom_vpn_gateway_user-singapore]
# }

# # https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_project_iam_custom_role
# resource "google_project_iam_custom_role" "vpn_access_role-singapore" {
#   provider    = google.singapore # Update with your project variable
#   role_id     = "customVpnAccess_singapore"
#   title       = "Custom VPN Access Role-singapore"
#   description = "Minimal permissions for VPN gateway usage-singapore"
#   permissions = [
#     "compute.vpnGateways.use",
#     "compute.vpnTunnels.get"
#   ]
# }

# # https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_project_iam_member
# resource "google_project_iam_member" "balerica_vpn_access-singapore" {
#   provider = google.singapore                                   # Update with your project variable
#   project  = var.naming_convention-8-10["singapore"].project_id # Update with your variable
#   role     = google_project_iam_custom_role.vpn_access_role-singapore.id
#   member   = var.naming_convention-8-10["singapore"].iam_member_serviceAccount
# }
