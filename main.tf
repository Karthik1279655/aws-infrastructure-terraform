module "network" {
  source = "./modules/network"

  name               = "karthik-aws-lab"
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
}
