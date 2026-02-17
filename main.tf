module "ipam" {
  source       = "./modules/ipam"
  project_name = var.project_name
   region       = var.region
}

module "vpc" {
  source                = "./modules/vpc"
  project_name          = var.project_name
  ipam_pool_id          = module.ipam.ipam_pool_id
  vpc_cidr_netmask      = var.vpc_cidr_netmask
  public_subnet_count   = var.public_subnet_count
  private_subnet_count  = var.private_subnet_count
}

module "ec2" {
  source        = "./modules/ec2"
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_ids[0]
  security_group_id = module.vpc.security_group_id
}

