terraform {
  required_version = ">= 0.13, < 0.14"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "3.76.1"
    }
  }

  backend "s3" {}
}

provider "aws" {
  region = var.region
}

module "hash-generate" {
  source = "./hash-generate"

  environment                           = var.environment
  lambda_handler_name                   = var.lambda_handler_name
  lambda_logs_retention_days            = var.lambda_logs_retention_days
  lambda_memory_size                    = var.lambda_memory_size
  lambda_runtime                        = var.lambda_runtime
  lambda_timeout_seconds                = var.lambda_timeout_seconds
  release_artifact_key                  = var.release_artifact_key
  release_bucket_name                   = var.release_bucket_name
  service                               = var.service
}
