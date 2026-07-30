terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region
}

module "vpc" {
  source               = "./modules/vpc"
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  azs                  = var.azs
  project_name         = var.project_name
}

module "s3" {
  source       = "./modules/S3"
  project_name = var.project_name
  bucket_name  = var.bucket_name
}

module "iam" {
  source        = "./modules/Iam"
  project_name  = var.project_name
  s3_bucket_arn = module.s3.bucket_arn
}

module "security_groups" {
  source       = "./modules/security-group"
  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
}

module "rds" {
  source              = "./modules/RDS"
  project_name        = var.project_name
  private_subnet_ids  = module.vpc.private_subnet_ids
  rds_sg_id           = module.security_groups.rds_sg_id
  db_username         = var.db_username
  db_password         = var.db_password
}

module "ec2" {
  source                     = "./modules/EC2"
  project_name               = var.project_name
  vpc_id                     = module.vpc.vpc_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  private_subnet_ids         = module.vpc.private_subnet_ids
  alb_sg_id                  = module.security_groups.alb_sg_id
  ec2_sg_id                  = module.security_groups.ec2_sg_id
  ec2_instance_profile_name  = module.iam.ec2_instance_profile_name
  ami_id                     = var.ami_id
}

module "lambda" {
  source                = "./modules/Lambda"
  project_name          = var.project_name
  lambda_role_arn        = module.iam.lambda_role_arn
  bucket_name           = module.s3.bucket_name
  bucket_arn            = module.s3.bucket_arn
}

module "api_gateway" {
  source                = "./modules/API"
  project_name          = var.project_name
  lambda_function_name  = module.lambda.lambda_function_name
  lambda_invoke_arn     = module.lambda.lambda_invoke_arn
}

module "cloudwatch" {
  source          = "./modules/CloudWatch"
  project_name    = var.project_name
  asg_name        = module.ec2.asg_name
  db_instance_id  = module.rds.db_instance_id
  alert_email     = var.alert_email
}