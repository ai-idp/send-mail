terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {}
}

provider "aws" {
  region = var.aws_region
}

module "lambda" {
  source = "./modules/lambda"

  project          = var.project
  aws_region       = var.aws_region
  lambda_runtime   = var.lambda_runtime
  lambda_handler   = var.lambda_handler
  lambda_timeout   = var.lambda_timeout
  lambda_memory    = var.lambda_memory
  lambda_env_vars  = var.lambda_env_vars
  vpc_id           = var.vpc_id
  subnet_ids       = var.subnet_ids
}
