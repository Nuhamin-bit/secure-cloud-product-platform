provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source              = "../../modules/vpc"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
}

module "s3" {
  source      = "../../modules/s3"
  bucket_name = "nuhamin-secure-cloud-platform-2026-123"
}