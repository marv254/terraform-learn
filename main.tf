
provider "aws" {}

variable "cidr_blocks" {
  description = "cidr blocks for vpc and subnets"
  type = list(object({
    cidr_block = string
    name = string
  }))
}
variable "availability_zone" {
  
}
variable "environment" {
  description = "deployment environment"
}

resource "aws_vpc" "development-vpc" {
  cidr_block = var.cidr_blocks[0].cidr_block
  tags = {
    Name: var.environment
  }
}
resource "aws_subnet" "dev-subnet-1" {
  vpc_id = aws_vpc.development-vpc.id
  cidr_block = var.cidr_blocks[1].cidr_block
  availability_zone = var.availability_zone
  tags = {
    Name = "subnet-1-dev"
  }

}

data "aws_vpc" "existing-vpc" {
    default = true
  
}

resource "aws_subnet" "dev-subnet-2" {
  vpc_id = data.aws_vpc.existing-vpc.id
  cidr_block = var.cidr_blocks[2].cidr_block
  availability_zone = var.availability_zone 
  tags = {
    Name: "dev-subnet-2"
  }
}

output "dev-vpc-id" {
  value = aws_vpc.development-vpc.id
}
output "dev-subnet-id" {
  value = aws_subnet.dev-subnet-1.id
}