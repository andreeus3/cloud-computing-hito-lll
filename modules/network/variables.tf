variable "vpc_name" {
  description = "Name of the MiBus VPC"
  type        = string
}
variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}
variable "public_subnet_cidr" {
  description = "CIDR block of the public subnet"
  type        = string
}
variable "private_subnet_cidr" {
  description = "CIDR block of the private subnet"
  type        = string
}
variable "availability_zone" {
  description = "Availability zone for network resources"
  type        = string
}

variable "allowed_client_cidr" {
  description = "CIDR block allowed to access the microservices"
  type        = string
}

variable "secondary_private_subnet_cidr" {
  description = "CIDR block of the secondary private subnet"
  type        = string
}

variable "secondary_availability_zone" {
  description = "Availability zone for the secondary private subnet"
  type        = string
}