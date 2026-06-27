output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.alb.dns_name
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_1" {
  description = "ID of Public Subnet 1"
  value       = aws_subnet.public_subnet_1.id
}

output "public_subnet_2" {
  description = "ID of Public Subnet 2"
  value       = aws_subnet.public_subnet_2.id
}

output "private_subnet_1" {
  description = "ID of Private Subnet 1"
  value       = aws_subnet.private_subnet_1.id
}

output "private_subnet_2" {
  description = "ID of Private Subnet 2"
  value       = aws_subnet.private_subnet_2.id
}
