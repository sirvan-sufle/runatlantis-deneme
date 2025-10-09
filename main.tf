terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
  required_version = ">= 1.5.0"
}

provider "aws" {
  region = "eu-west-1"
}

resource "aws_s3_bucket" "example" {
  bucket = "sirvan-tf-demo-bucket"
  tags = {
    Name        = "sirvan-demo-bucket"
    Environment = "Dev"
    Owner       = "Şirvan"   # <-- Yeni eklenen tag
  }
}

# (Opsiyonel) Bucket versiyonlama açmak istersen:
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.example.id

  versioning_configuration {
    status = "Enabled"
  }
}

