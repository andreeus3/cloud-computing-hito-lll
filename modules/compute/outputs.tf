output "bus_instance_id" {
  description = "ID Instance assigned for bus"
  value       = aws_instance.bus.id
}

output "bus_public_ip" {
  description = "Public IP assigned for bus"
  value       = aws_instance.bus.public_ip
}

output "bus_private_ip" {
  description = "Private IP assigned for bus"
  value       = aws_instance.bus.private_ip
}

output "user_instance_id" {
  description = "ID Instance assigned for User"
  value       = aws_instance.user.id
}

output "user_public_ip" {
  description = "Public IP assigned for user"
  value       = aws_instance.user.public_ip
}

output "user_private_ip" {
  description = "Private IP assigned to user"
  value       = aws_instance.user.private_ip
}