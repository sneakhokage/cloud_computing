provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_vpc" "vpc_core" {
  cidr_block           = "10.50.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "az104-05-vpc-core-sneakhokage"
  }
}

resource "aws_vpc" "vpc_manufacturing" {
  cidr_block           = "10.60.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "az104-05-vpc-mfg-sneakhokage"
  }
}

resource "aws_vpc_peering_connection" "core_to_mfg" {
  peer_vpc_id   = aws_vpc.vpc_manufacturing.id
  vpc_id        = aws_vpc.vpc_core.id
  auto_accept   = true
  tags = {
    Name = "az104-05-peering-sneakhokage"
  }
}