provider "aws" {
  region = "ap-southeast-2"
}

variable vpc_cidr_block {}
variable private_subnet_blocks {}
variable public_subnet_blocks {}


data "aws_availability_zones" "azs" {
  
}
module "myapp-vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.5.1"

  name = "myapp-vpc"
  cidr = var.vpc_cidr_block
  private_subnets = var.private_subnet_blocks
  public_subnets = var.public_subnet_blocks
  azs = data.aws_availability_zones.azs.names

  enable_nat_gateway = true
  single_nat_gateway = true
  enable_dns_hostnames = true

  tags = {
    "kubernetes.io/cluser/myapp-eks-cluser" = "shared"
  }
  
  public_subnet_tags = {
    "kubernetes.io/cluser/myapp-eks-cluser" = "shared"
    "kubernetes.io/role/elb" = 1
  }
   private_subnet_tags = {
    "kubernetes.io/cluser/myapp-eks-cluser" = "shared"
    "kubernetes.io/role/internal-elb" = 1
  }
}