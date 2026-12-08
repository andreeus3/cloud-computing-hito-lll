variable "db_subnet_group_name" {
  description = "Name of the database subnet group"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for RDS"
  type        = list(string)
}

variable "persistence_security_group_id" {
  description = "Security group ID for the persistence layer"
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
}

variable "availability_zone" {
  description = "Availability zone for the RDS instance"
  type        = string
}