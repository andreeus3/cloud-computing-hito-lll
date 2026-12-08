output "vpc_id" {
  description = "Main VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "Subnet public"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Subnet private"
  value       = aws_subnet.private.id
}

output "secondary_private_subnet_id" {
  description = "Subnet private for BBDD secondary"
  value       = aws_subnet.private_secondary.id
}

output "bus_security_group_id" {
  description = "Bus security group"
  value       = aws_security_group.bus.id
}

output "user_security_group_id" {
  description = "User security group"
  value       = aws_security_group.user.id
}

output "persistence_security_group_id" {
  description = "Persistence security group"
  value       = aws_security_group.persistence.id
}

