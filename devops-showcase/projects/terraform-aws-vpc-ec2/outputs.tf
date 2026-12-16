output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = aws_subnet.private[*].id
}

output "web_server_public_ip" {
  description = "Public IP of the EC2 web server"
  value       = aws_instance.web.public_ip
}

output "web_server_url" {
  description = "URL of the Nginx status page"
  value       = "http://${aws_instance.web.public_ip}"
}

output "security_group_id" {
  description = "ID of the web security group"
  value       = aws_security_group.web.id
}
