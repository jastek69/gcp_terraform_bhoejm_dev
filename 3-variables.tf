variable "naming_convention-8-10" {
  description = "creates names for resource ids"
  type = map(object({
    project_id                = string
    region                    = string
    zone                      = string
    cidr_block                = string
    credentials               = string
    iam_member_email          = string
    iam_member_serviceAccount = string
    tags                      = map(string)
  }))

  default = {

    "singapore" = {
      project_id = "", #John's Project
      #project_id = "changing3-15-25" #A temporary 2nd project in Michael Dale's account
      region      = "asia-southeast1",
      zone        = "asia-southeast1-a",
      credentials = "", #John's json/ may be make a project & service account just for Armageddon/ Hub doesn't have to share
      #credentials      = "changing3-15-25-189138593e66.json" #A temporary 2nd project in Michael Dale's account
      cidr_block                = "10.20.0.0/24"
      iam_member_email          = "user:jastek.sweeney@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      #iam_member_serviceAccount = "serviceAccount:terraform-service-delta@changing3-15-25.iam.gserviceaccount.com" #A temporary 2nd project in Michael Dale's account
      tags = {
        Name    = "ForBalerica",
        Service = "Balerica-Singapore-Hub"
    } }


    "toronto" = {
      project_id                = "gcpworldboss3-11-25", #Dale's Project Id
      region                    = "northamerica-northeast2",
      zone                      = "northamerica-northeast2-a",
      credentials               = "gcpworldboss3-11-25-12ccb4a9a9a6.json",
      cidr_block                = "10.22.0.0/24"
      iam_member_email          = "user:king.konvoy1@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@gcpworldboss3-11-25.iam.gserviceaccount.com"
      tags = {
        Name    = "Fortoronto",
        Service = "toronto-Spoke"
    } },

    "Virginia" = {
      project_id                = "vpn-8-10-2025", #Dwayne's project ID
      region                    = "us-east4",
      zone                      = "us-east4-a",
      credentials               = "", #Dwayne's json/ may be make a project & service account just for Armageddon 
      cidr_block                = "10.28.0.0/24"
      iam_member_email          = "user:dwayne.dawes12@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      tags = {
        Name    = "ForVirginia",
        Service = "Virginia-Spoke"
    } },

    "London" = {
      project_id                = "", #Samael's Project Name
      region                    = "europe-west2",
      zone                      = "europe-west2-a",
      credentials               = "", #Samael's json/ may be make a project & service account just for Armageddon
      cidr_block                = "10.24.0.0/24"
      iam_member_email          = "user:youralltoeasy@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      tags = {
        Name    = "ForLondon",
        Service = "London-Spoke"
    } },

    "Sao-Paulo" = {
      project_id                = "", #TIQS' Project Name 
      region                    = "southamerica-east1",
      zone                      = "southamerica-east1-a",
      credentials               = "", #TIQS' json/ may be make a project & service account just for Armageddon
      cidr_block                = "10.23.0.0/24"
      iam_member_email          = "user:daquietstorm22@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      tags = {
        Name    = "ForSao-Paulo",
        Service = "Sao-Paulo-Spoke"
    } },

    "south-africa" = {
      project_id                = "kazapes1", #Cass Project Name
      region                    = "africa-south1",
      zone                      = "africa-south1-a",
      credentials               = "kazapes1-d5061cf53f9a.json", #Cass' json/ may be make a project & service account just for Armageddon
      cidr_block                = "10.25.0.0/24"
      iam_member_email          = "user:cassiem.davids316@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform@kazapes1.iam.gserviceaccount.com"
      tags = {
        Service = "south-africa-Spoke"
        Name    = "Forsouth-africa",
    } },




    /*AZ 1a not available in California/ Can I still create placeholder routes?*/
    "california" = {
      project_id                = "", #John's Project
      region                    = "us-west2",
      zone                      = "us-west2-b",
      credentials               = "", #John's json/ may be make a project & service account just for Armageddon/ Hub doesn't have to share
      cidr_block                = "10.21.0.0/24"
      iam_member_email          = "user:jastek.sweeney@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      tags = {
        Name    = "california-Spoke",
        Service = "Forcalifornia"
    } }


    "hong-kong" = {
      project_id                = "", #Ben's Project
      region                    = "asia-east2",
      zone                      = "asia-east2-a",
      credentials               = "", #Ben's json/ may be make a project & service account just for Armageddon/ Hub doesn't have to share
      cidr_block                = "10.26.0.0/24"
      iam_member_email          = "user:benjam9191@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      tags = {
        Name    = "ForBalerica",
        Service = "Balerica-Hong-Kong-Hub"
    } }

    "dallas" = {
      project_id                = "", #Uriah's Project
      region                    = "us-south1",
      zone                      = "us-south1-a",
      credentials               = "", #Uriah's json/ may be make a project & service account just for Armageddon/ Hub doesn't have to share
      cidr_block                = "10.27.0.0/24"
      iam_member_email          = "user:UriahVictorious@gmail.com"
      iam_member_serviceAccount = "serviceAccount:terraform-service@<projectname>.iam.gserviceaccount.com"
      tags = {
        Name    = "ForBalerica",
        Service = "Balerica-Dallas-Hub"
    } }
  }

}

variable "shared_secret" {
  description = "the four secret keys"
  type = map(object({
    secret_key1 = string
    secret_key2 = string
    secret_key3 = string
    secret_key4 = string
    tags        = map(string)
  }))

  default = {
    "wolfpack" = {
      secret_key1 = "1xQMf6b3fjmuS82pdzkPdeVzzpklr8lP",
      secret_key2 = "8urRVdMXDaACpyu2rBWEhAsYNhKfbK40",
      secret_key3 = "lZ0dNXansRKOfumeKKgTPSPx1sC9YNzJFjNKPeEsHLazHmEdsaV7TDHhQtZ0sAT",
      secret_key4 = "i7m39EsDjm4qkatgsDDRynMrrfONlks4qFy0fWdYTG8ntvhMd2Wh1hkJPzS8jWGQ"
      tags = {
        Name    = "pre-shared key",
        Service = "shared-secret"
      }
    }
  }
}