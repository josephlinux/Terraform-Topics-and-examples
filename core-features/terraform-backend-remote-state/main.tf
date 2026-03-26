provider "aws" {
  region = var.region
}

terraform {
  backend "s3" {
    bucket = "jhooq-terraform-s3-bucket"
    key    = "jhooq/terraform/remote/s3/terraform.tfstate"
    region = "eu-central-1"
  }
}

resource "aws_instance" "ec2_example" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = var.instance_name
  }
}
