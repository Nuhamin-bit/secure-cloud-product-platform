provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16" # Hardcoded value instead of variable
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "secure-cloud-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24" # Hardcoded value instead of variable

  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

resource "aws_s3_bucket" "secure_bucket" {
  bucket = "secure-cloud-platform-dev-bucket" # Hardcoded value instead of variable

  tags = {
    Name = "secure-storage"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.secure_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
