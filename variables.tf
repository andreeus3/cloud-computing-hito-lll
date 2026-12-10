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

#Base de datos

variable "db_subnet_group_name" {
  description = "Name of the database subnet group"
  type        = string
}

variable "db_identifier" {
  description = "Identifier of the RDS instance"
  type        = string
}

variable "db_engine" {
  description = "Database engine"
  type        = string
}

variable "db_engine_version" {
  description = "Database engine version"
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "db_allocate_storage" {
  description = "Allocated storage in GiB"
  type        = number
}

variable "db_storage_type" {
  description = "Database storage type"
  type        = string
}

variable "db_port" {
  description = "Database connection port"
  type        = number
}

variable "db_multi_az" {
  description = "Enable Multi-AZ deployment"
  type        = bool
}

variable "db_publicly_accessible" {
  description = "Enable public access to RDS"
  type        = bool
}

variable "db_storage_encrypted" {
  description = "Enable storage encryption"
  type        = bool
}

variable "db_master_username" {
  description = "Master username for RDS"
  type        = string
}

variable "db_master_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

#EC2 Asignación de variables para bus y user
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