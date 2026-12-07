output "vpc_id" {
  description = "Main VPC"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Subnet public"
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "Subnet private"
  value       = module.network.private_subnet_id
}

output "bus_security_group_id" {
  description = "Bus security group"
  value       = module.network.bus_security_group_id
}

output "user_security_group_id" {
  description = "User security group"
  value       = module.network.user_security_group_id
}

output "persistence_security_group_id" {
  description = "Persistence security group"
  value       = module.network.persistence_security_group_id
}