# AWS 3-Tier Infrastructure with Terraform 🚀

This repository contains the **Terraform** configuration for a secure, high-availability 3-tier architecture on AWS. This project demonstrates a real-world deployment of a web application backend, utilizing public and private subnets, an Application Load Balancer, and a NAT Gateway for secure database isolation.

## 🏗️ Architecture Overview

The infrastructure is designed with security and scalability as priorities:

- **Public Tier:**
    - **Application Load Balancer (ALB):** Distributes incoming HTTP traffic across web instances.
    - **Jump Server (Bastion):** A secure entry point for administrative SSH access to private instances.
    - **Nginx Web Server:** A PHP-enabled web server processing frontend requests.
- **Private Tier:**
    - **MariaDB Database:** Isolated in a private subnet, shielded from direct internet access.
- **Networking:**
    - **NAT Gateway:** Allows the private Database server to securely download updates (Outbound-only internet).
    - **Custom VPC:** Segmented into Public and Private subnets across multiple Availability Zones.

---

## 🛠️ Key Challenges & Solutions

During the development of this project, I solved several critical infrastructure hurdles:

1. **Private Subnet Internet Access:** The DB server initially couldn't download MariaDB. I implemented a **NAT Gateway** and configured **Private Route Tables** to bridge the gap.
2. **Security Group Hardening:** Configured granular rules for **ICMP (Ping)** for diagnostics and **SSH (Port 22)** for secure management from the Jump Server.
3. **Database Connectivity:** Resolved "Connection Refused" errors by modifying the MariaDB `bind-address` and granting specific remote permissions for the Web Server.

---

## 🚀 Getting Started

### Prerequisites
- [Terraform](https://www.terraform.io/downloads.html) installed.
- AWS CLI configured with appropriate credentials.
- An SSH Key Pair (The code generates a local `terraform-key.pem`).

### Deployment
1. **Clone the repository:**
   ```bash
   git clone [https://github.com/YOUR_USERNAME/AWS-Terraform-Secure-Three-Tier-Arch.git](https://github.com/YOUR_USERNAME/AWS-Terraform-Secure-Three-Tier-Arch.git)
   cd AWS-Terraform-Secure-Three-Tier-Arch

2. Initialize & Apply:
terraform init
terraform apply -auto-approve

3. Verify:
Copy the alb_dns_name from the output and paste it into your browser to see the "Success!" page.


Technologies Used
Cloud: AWS (EC2, VPC, ALB, S3, NAT Gateway)

IaC: Terraform

Web/DB: Nginx, PHP-FPM, MariaDB

Security: IAM Roles, Security Groups, Private Subnets

💡 Lessons Learned
Infrastructure as Code (IaC): Automating complex networking dependencies.

Networking Logic: Traffic flow through IGW vs. NAT Gateway.

Security Best Practices: Adhering to the "Principle of Least Privilege."


Created by Stephen Fordjour