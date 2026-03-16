provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_vpc" "lab8_vpc" {
  cidr_block = "10.8.0.0/16"
  tags = {
    Name = "az104-08-vpc-sneakhokage"
  }
}

resource "aws_subnet" "lab8_subnet" {
  vpc_id            = aws_vpc.lab8_vpc.id
  cidr_block        = "10.8.1.0/24"
  availability_zone = "eu-north-1a"
  tags = {
    Name = "az104-08-subnet"
  }
}

resource "aws_security_group" "lab8_sg" {
  name   = "allow_ssh"
  vpc_id = aws_vpc.lab8_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "lab8_vm" {
  ami           = "ami-0fe8bec493a81c7da"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.lab8_subnet.id
  vpc_security_group_ids = [aws_security_group.lab8_sg.id]

  tags = {
    Name = "az104-08-vm-sneakhokage"
  }
}