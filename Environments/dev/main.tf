terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "networking" {
  source = "../../modules/networking"
  name   = "${var.name}-network"

  tags = {
    Environment = "dev"
  }
}

module "compute" {
  source          = "../../modules/compute"
  name            = "${var.name}-compute"
  vpc_id          = module.networking.vpc_id
  public_subnets  = module.networking.public_subnet_ids
  private_subnets = module.networking.private_subnet_ids
  alb_sg_id = module.networking.alb_sg_id
  app_sg_id = module.networking.app_sg_id
  db_sg_id  = module.networking.db_sg_id
  key_name        = var.key_name
  ssh_access_cidr = var.ssh_access_cidr

  tags = {
    Environment = "dev"
  }
}

module "database" {
  source             = "../../modules/database"
  name               = "${var.name}-db"
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
  app_sg_id          = module.networking.app_sg_id
  db_password        = var.db_password

  tags = {
    Environment = "dev"
  }
}

module "monitoring" {
  source = "../../modules/monitoring"
  name   = "${var.name}-monitoring"

  alb_name  = module.compute.alb_dns_name
  alb_arn   = module.compute.alb_arn
  asg_name  = module.compute.autoscaling_group_name
  sns_email = "youremail@example.com" 

  tags = {
    Environment = "dev"
  }
}

# Fetch latest Amazon Linux 2 AMI
data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}
