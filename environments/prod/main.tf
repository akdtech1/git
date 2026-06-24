terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Fully isolated state file key path
  backend "s3" {
    bucket         = "mycompany-terraform-states"
    key            = "environments/prod/s3/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
  }
}

provider "aws" {
  region = var.aws_region
}

module "s3_app_storage" {
  source             = "../../modules/s3_bucket"
  bucket_name        = var.bucket_name
  environment        = var.environment
  versioning_enabled = var.versioning_enabled
  force_destroy      = var.force_destroy
}