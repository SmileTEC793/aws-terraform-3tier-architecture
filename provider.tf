provider "aws" {
  region  = var.aws_region # Pulls from your variable.tf
  profile = "default"      # Uses your 'aws configure' credentials
}