variable "bus_instance_name" {
  description = "Name of the BusService EC2 instance"
  type        = string
}

variable "user_instance_name" {
  description = "Name of the UserService EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_subnet_id" {
  description = "ID of the public subnet"
  type        = string
}

variable "bus_security_group_id" {
  description = "Security group ID for BusService"
  type        = string
}

variable "user_security_group_id" {
  description = "Security group ID for UserService"
  type        = string
}

variable "root_volume_size" {
  description = "Root volume size in GiB"
  type        = number
}

variable "root_volume_type" {
  description = "Root volume storage type"
  type        = string
}

variable "root_volume_encrypted" {
  description = "Enable root volume encryption"
  type        = bool
}

variable "associate_public_ip_address" {
  description = "Enable public IP address assignment"
  type        = bool
}

variable "ami_id" {
  description = "AMI ID for MiBus EC2 instances"
  type        = string
}