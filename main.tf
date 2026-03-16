provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_vpc" "lab6_vpc" {
  cidr_block = "10.6.0.0/16"
  tags = {
    Name = "az104-06-vpc-sneakhokage"
  }
}

resource "aws_internet_gateway" "lab6_igw" {
  vpc_id = aws_vpc.lab6_vpc.id
  tags = {
    Name = "az104-06-igw-sneakhokage"
  }
}

resource "aws_subnet" "subnet_a" {
  vpc_id            = aws_vpc.lab6_vpc.id
  cidr_block        = "10.6.1.0/24"
  availability_zone = "eu-north-1a"
  tags = {
    Name = "az104-06-subnet-a"
  }
}

resource "aws_subnet" "subnet_b" {
  vpc_id            = aws_vpc.lab6_vpc.id
  cidr_block        = "10.6.2.0/24"
  availability_zone = "eu-north-1b"
  tags = {
    Name = "az104-06-subnet-b"
  }
}

resource "aws_lb" "lab6_alb" {
  name               = "az104-06-alb-sneakhokage"
  internal           = false
  load_balancer_type = "application"
  subnets            = [aws_subnet.subnet_a.id, aws_subnet.subnet_b.id]
}