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

output "secondary_private_subnet_id" {
  description = "ID of the secondary private subnet"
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

# BBDD 

output "db_instance_id" {
  description = "ID of the RDS instance"
  value       = module.persistence.db_instance_id
}

output "db_address" {
  description = "RDS hostname"
  value       = module.persistence.db_address
}

output "db_port" {
  description = "RDS connection port"
  value       = module.persistence.db_port
}

output "db_endpoint" {
  description = "RDS connection endpoint"
  value       = module.persistence.db_endpoint
}

output "db_subnet_group_name" {
  description = "Name of the database subnet group"
  value       = module.persistence.db_subnet_group_name
}

#Outputs para instancias EC2 de user y bus
output "bus_instance_id" {
  description = "ID Instance assigned for bus"
  value       = module.compute.bus_instance_id
}

output "bus_public_ip" {
  description = "Public IP assigned for bus"
  value       = module.compute.bus_public_ip
}

output "bus_private_ip" {
  description = "Private IP assigned for bus"
  value       = module.compute.bus_private_ip
}

output "user_instance_id" {
  description = "ID Instance assigned for User"
  value       = module.compute.user_instance_id
}

output "user_public_ip" {
  description = "Public IP assigned for user"
  value       = module.compute.user_public_ip
}

output "user_private_ip" {
  description = "Private IP assigned to user"
  value       = module.compute.user_private_ip
}