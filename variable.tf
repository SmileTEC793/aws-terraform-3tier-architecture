variable "aws_region" {
  type        = string
  description = "AWS region for the infrastructure"
  default     = "us-west-1"
}

# Update this block in variable.tf
variable "az_zones" {
  type    = list(string)
  default = ["us-west-1a", "us-west-1c"] # Changed from 1b to 1c
}

variable "instance_type" {
  type = map(string)
  default = {
    dev  = "t3.small"
    uat  = "t3.small"
    prod = "t3.small"
  }
}

variable "ssh_user" {
  type    = string
  default = "ubuntu"
}

# --- ⚡ Networking Variables ---
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

# --- ⚡ Storage Variables ---
variable "s3_bucket_name" {
  type        = string
  description = "Must be globally unique"
  default     = "bta-prod-data-storage-2026-xyz" # Students: Change this!
}