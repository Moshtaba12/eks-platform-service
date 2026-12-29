module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = var.vpc_name
  cidr = var.vpc_cidr + "/" + var.prefix_length

  azs             = [var.region + "a", var.region + "b", var.region + "c"]
  private_subnets = [var.vpc_cidr + "/24", var.vpc_cidr + "/24", var.vpc_cidr + "/24"]
  public_subnets  = [var.vpc_cidr + "/24", var.vpc_cidr + "/24", var.vpc_cidr + "/24"]

  enable_nat_gateway = true
  enable_vpn_gateway = false

  tags = {
    Terraform = "true"
    Environment = "dev"
  }
}