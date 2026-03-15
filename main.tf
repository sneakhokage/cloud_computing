provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_vpc" "lab4_vpc" {
  cidr_block           = "10.4.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "az104-04-vpc-sneakhokage"
  }
}

resource "aws_subnet" "subnet0" {
  vpc_id            = aws_vpc.lab4_vpc.id
  cidr_block        = "10.4.0.0/24"
  availability_zone = "eu-north-1a"

  tags = {
    Name = "az104-04-subnet0"
  }
}

resource "aws_subnet" "subnet1" {
  vpc_id            = aws_vpc.lab4_vpc.id
  cidr_block        = "10.4.1.0/24"
  availability_zone = "eu-north-1b"

  tags = {
    Name = "az104-04-subnet1"
  }
}

resource "aws_route53_zone" "private_dns" {
  name = "contoso.local"

  vpc {
    vpc_id = aws_vpc.lab4_vpc.id
  }
}