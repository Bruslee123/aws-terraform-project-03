provider "aws" {
  region = var.aws_region
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
  availability_zone_1  = var.availability_zone_1
  availability_zone_2  = var.availability_zone_2
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  project_name     = var.project_name
  environment      = var.environment
  instance_type    = var.instance_type
  vpc_id           = module.networking.vpc_id
  public_subnet_id = module.networking.public_subnet_1_id
}

# Storage Module
module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
  environment  = var.environment
}