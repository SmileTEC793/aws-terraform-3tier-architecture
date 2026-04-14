terraform {
  required_version = "~> 1.0" # Ensures the core software is compatible 

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0" # Uses the latest major AWS features 
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0" # Required for generating your SSH keys 
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0" # Required for saving the .pem file to your laptop [cite: 2]
    }
  }
}