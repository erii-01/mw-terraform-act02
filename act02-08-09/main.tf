terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  required_version = "~> 1.0"
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Organization = "Mikroways"
      Project      = "Infraestructura-Base"
    }
  }
}

provider "aws" {
  region = var.aws_region

    default_tags {
    tags = {
      Organization = "Mikroways"
      Project      = "Infraestructura-Base"
    }
  }
}

# Llama al módulo network
module "network" {
  source = "./modules/network"

  vpc_cidr    = var.vpc_cidr
  default_tags = {
    Name = "mikroways-vpc"
  }
}

# Llama módulo compute
module "compute" {
  source = "./modules/compute"
  ami_id = data.aws_ami.amazon_linux.id
  subnet_id = module.network.public_subnet_a_id # <-- Usa la salida del módulo de red
  vpc_id = module.network.vpc_id      # <-- Usa la salida del módulo de red
  public_key_path = var.public_key_path
  # root_pass = var.root_pass
  default_tags = {
    Name = "mikroways-ec2"
  }
}


data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}