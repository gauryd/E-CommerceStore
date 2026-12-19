
output "ec2_public_ip" {
  description = "Public IP address of the E-Commerce application"
  value       = aws_instance.ecommerce.public_ip
}

output "frontend_url" {
  description = "Public URL of the E-Commerce frontend"
  value       = "http://${aws_instance.ecommerce.public_ip}"
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.ecommerce.id
}
