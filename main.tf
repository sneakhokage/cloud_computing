provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_s3_bucket" "lab7_storage" {
  bucket = "az104-07-storage-sneakhokage"

  tags = {
    Name        = "Lab 07 Storage"
    Environment = "Lab"
  }
}

resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.lab7_storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.lab7_storage.id
  versioning_configuration {
    status = "Enabled"
  }
}