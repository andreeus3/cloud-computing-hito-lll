resource "aws_db_subnet_group" "main" {
  name        = var.db_subnet_group_name
  description = "Private subnet group for MiBus RDS"
  subnet_ids  = var.private_subnet_ids
  tags = {
    Name = var.db_subnet_group_name
  }
}

resource "aws_db_instance" "main" {
  identifier        = var.db_identifier
  engine            = var.db_engine
  engine_version    = var.db_engine_version
  instance_class    = var.db_instance_class
  allocated_storage = var.db_allocate_storage
  storage_type      = var.db_storage_type
  port              = var.db_port

  #Red y seguridad
  multi_az               = var.db_multi_az
  publicly_accessible    = var.db_publicly_accessible
  storage_encrypted      = var.db_storage_encrypted
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.persistence_security_group_id]

  #Credenciales
  username = var.db_master_username
  password = var.db_master_password

  #Ciclo de vida
  backup_retention_period    = 1
  auto_minor_version_upgrade = true
  skip_final_snapshot        = true
  deletion_protection        = false
  tags = {
    Name = var.db_identifier
  }

  availability_zone = var.availability_zone
}