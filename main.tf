provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}


resource "aws_ebs_volume" "lab3_disk" {
  availability_zone = "eu-north-1a"
  size              = 10

  tags = {
    Name = "az104-03b-disk-sneakhokage"
  }
}