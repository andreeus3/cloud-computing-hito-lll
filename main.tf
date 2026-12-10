module "network" {
  source                        = "./modules/network"
  vpc_name                      = var.vpc_name
  vpc_cidr                      = var.vpc_cidr
  public_subnet_cidr            = var.public_subnet_cidr
  private_subnet_cidr           = var.private_subnet_cidr
  availability_zone             = var.availability_zone
  allowed_client_cidr           = var.allowed_client_cidr
  secondary_private_subnet_cidr = var.secondary_private_subnet_cidr
  secondary_availability_zone   = var.secondary_availability_zone
}

module "persistence" {
  source               = "./modules/persistence"
  db_subnet_group_name = var.db_subnet_group_name
  private_subnet_ids = [
    module.network.private_subnet_id,
    module.network.secondary_private_subnet_id
  ]
  persistence_security_group_id = module.network.persistence_security_group_id
  db_identifier                 = var.db_identifier
  db_engine                     = var.db_engine
  db_engine_version             = var.db_engine_version
  db_instance_class             = var.db_instance_class
  db_allocate_storage           = var.db_allocate_storage
  db_storage_type               = var.db_storage_type
  db_port                       = var.db_port
  db_multi_az                   = var.db_multi_az
  db_publicly_accessible        = var.db_publicly_accessible
  db_storage_encrypted          = var.db_storage_encrypted
  db_master_username            = var.db_master_username
  db_master_password            = var.db_master_password
  availability_zone             = var.availability_zone
}

module "compute" {
  source                      = "./modules/compute"
  bus_instance_name           = var.bus_instance_name
  user_instance_name          = var.user_instance_name
  instance_type               = var.instance_type
  root_volume_size            = var.root_volume_size
  root_volume_type            = var.root_volume_type
  root_volume_encrypted       = var.root_volume_encrypted
  associate_public_ip_address = var.associate_public_ip_address
  public_subnet_id            = module.network.public_subnet_id
  bus_security_group_id       = module.network.bus_security_group_id
  user_security_group_id      = module.network.user_security_group_id
  ami_id                      = var.ami_id
  depends_on                  = [module.network]
}