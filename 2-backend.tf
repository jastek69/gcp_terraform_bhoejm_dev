terraform {
  backend "gcs" {
    bucket      = "arm-vpn-gcp-8-10-25" # Name of the Google Cloud Storage bucket
    prefix      = "terraform/state"     # Creates file path. GCP creates a default.tfstate file
    credentials = "gcpworldboss3-11-25-12ccb4a9a9a6.json"
  }

  required_providers {
    google = {
      source  = "hashicorp/google",
      version = "~> 6.36.0"
    }
  }
}
