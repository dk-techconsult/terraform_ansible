provider "aws" {
  region = "us-west-2"
}

###########################
# VPC Module
###########################
module "vpc" {
  source = "./modules/vpc"
  
  vpc_cidr     = var.vpc_info.vpc_cidr
  subnets      = var.subnets
  common_tags  = var.common_tags
}

###########################
# Security Group Module
###########################
module "security_group" {
  source = "./modules/security_group"
  
  vpc_id        = module.vpc.vpc_id
  ingress_rules = var.ingress_rules
  common_tags   = var.common_tags
}

###########################
# EC2 Module
###########################
module "ec2" {
  source = "./modules/ec2"
  
  ami_id                 = var.ami_id
  instance_type          = var.env == "prod" ? "t3.micro" : "t2.micro"
  subnet_id              = module.vpc.public_subnet_ids["frontend"]
  security_group_ids     = [module.security_group.security_group_id]
  key_name               = var.key_name
  env                    = var.env
  common_tags            = var.common_tags
}

###########################
# Outputs
###########################
output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID of the VPC"
}

output "subnet_ids" {
  value       = module.vpc.public_subnet_ids
  description = "Map of subnet IDs"
}

output "instance_public_ip" {
  value       = module.ec2.public_ip
  description = "Public IP of the EC2 instance"
}

output "instance_public_dns" {
  value       = module.ec2.public_dns
  description = "Public DNS name of the EC2 instance"
}

output "ssh_command" {
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${module.ec2.public_ip}"
  description = "SSH command to connect to the instance"
}

output "web_url" {
  value       = "http://${module.ec2.public_ip}"
  description = "URL to access the web server"
}
