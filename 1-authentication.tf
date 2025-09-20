provider "google" {
  #alias = "toronto" #Dale is toronto/ not necessary from my account because I can establish default
  credentials = var.naming_convention-8-10["toronto"].credentials # Your JSON Key Here
  #remember to include json file in this folder
  project = var.naming_convention-8-10["toronto"].project_id
  region  = var.naming_convention-8-10["toronto"].region
  zone    = var.naming_convention-8-10["toronto"].zone
}


provider "google" {
  alias = "toronto" #Dale is toronto/ not necessary from my account because I can establish default
  #credentials = "gcpworldboss3-11-25-12ccb4a9a9a6.json" # Your JSON Key Here
  #remember to include json file in this folder
  credentials = var.naming_convention-8-10["toronto"].credentials
  project     = var.naming_convention-8-10["toronto"].project_id
  region      = var.naming_convention-8-10["toronto"].region
  zone        = var.naming_convention-8-10["toronto"].zone
}

provider "google" {
  alias = "south-africa" #Cass is South Africa
  #credentials = "kazapes1-d5061cf53f9a.json" # Your JSON Key Here/ Cass Json or variable connecting 
  credentials = var.naming_convention-8-10["south-africa"].credentials #My Account in a different project
  #remember to include json file in this folder
  project = var.naming_convention-8-10["south-africa"].project_id
  region  = var.naming_convention-8-10["south-africa"].region #africa-south1
  zone    = var.naming_convention-8-10["south-africa"].zone   #africa-south1-a
}

provider "google" {
  alias = "singapore" #Balerica is in Signapore
  #credentials = "John.json"    # Your JSON Key Here/ TIQS Json or variable connecting 
  #remember to include json file in this folder
  credentials = var.naming_convention-8-10["singapore"].credentials #A temporary 2nd project in Michael Dale's account
  project     = var.naming_convention-8-10["singapore"].project_id
  region      = var.naming_convention-8-10["singapore"].region #southamerica-east1
  zone        = var.naming_convention-8-10["singapore"].zone   #southamerica-east1-a
}


# provider "google" {
#   alias = "virginia" #Dwayne is Virginia
#   credentials = "dwayne.json"    # Your JSON Key Here/ Dwayne Json or variable connecting 
#    #remember to include json file in this folder
#   project     = var.naming_convention-8-10["Virginia"].project_id
#   region      = var.naming_convention-8-10["Virginia"].region #us-east4
#   zone        = var.naming_convention-8-10["Virginia"].zone #us-east4-a
# }

# provider "google" {
#   alias = "california-hub" #John is California
#   credentials = "john-hub.json"    # Your JSON Key Here/ John Json or variable connecting 
#    #remember to include json file in this folder
#   project     = var.naming_convention-8-10["California"].project_id
#   region      = var.naming_convention-8-10["California"].region #us-west2
#   zone        = var.naming_convention-8-10["California"].zone #us-west2-a
# }

# provider "google" {
#   alias = "Sao-Paulo" #TIQS is Sao Paulo
#   credentials = "TIQS.json"    # Your JSON Key Here/ TIQS Json or variable connecting 
#    #remember to include json file in this folder
#   project     = var.naming_convention-8-10["Sao-Paulo"].project_id
#   region      = var.naming_convention-8-10["Sao-Paulo"].region #southamerica-east1
#   zone        = var.naming_convention-8-10["Sao-Paulo"].zone #southamerica-east1-a
# }


