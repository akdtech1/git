terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Configures separate state tracking file inside a global backend bucket
 # backend "s3" {
  #  bucket         = "anand-mycompany-terraform-states"
   # key            = "environments/dev/s3/terraform.tfstate"
    #region         = "ap-southeast-1"
    #dynamodb_table = "terraform-locks"
  #}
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