module "vpc" {
  source      = "../../modules/vpc"
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
  env         = var.env
}

module "ec2" {
  source         = "../../modules/ec2"
  ami            = var.ami
  instance_type  = var.instance_type
  key_name       = var.key_name
  subnet_id      = module.vpc.subnet_id
  sg_id          = module.vpc.sg_id
  env            = var.env
}

module "s3" {
  source = "../../modules/s3"
  env    = var.env
}
