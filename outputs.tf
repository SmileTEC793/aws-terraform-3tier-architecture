# --- ⚡ Entry Points ---

output "load_balancer_url" {
  description = "The main URL to access the application. Note: It may take 2-3 minutes for the DNS to propagate."
  value       = "http://${aws_lb.web_alb.dns_name}"
}

output "jump_server_public_ip" {
  description = "The 'Front Door' IP address to access your private network."
  value       = aws_instance.jump_server.public_ip
}

# --- ⚡ Internal Networking ---

output "private_db_internal_ip" {
  description = "The internal IP of the database. Accessible ONLY from inside the VPC."
  value       = aws_instance.private_db.private_ip
}

# --- ⚡ Helper Commands ---

output "ssh_command_jump" {
  description = "Copy and paste this into your terminal to enter the Jump Server."
  value       = "ssh -i terraform-key.pem ${var.ssh_user}@${aws_instance.jump_server.public_ip}"
}

output "ssh_command_web" {
  description = "Command to SSH into the Web Server for debugging Nginx."
  value       = "ssh -i terraform-key.pem ${var.ssh_user}@${aws_instance.web_server.public_ip}"
}

output "s3_bucket_name" {
  description = "The globally unique name of your storage bucket."
  value       = aws_s3_bucket.app_data.id
}