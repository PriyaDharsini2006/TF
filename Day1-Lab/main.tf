# This block specifies the required providers for Terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

# This block configures the AWS provider and specifies the region
provider "aws" {
  # Configuration options
  region = "ap-south-1"
}

# Creates an S3 bucket in AWS
resource "aws_s3_bucket" "my_bucket" {
  bucket = "tf-day1-12122026"

  tags = {
    Name        = "TF-bucket"
    Environment = "dev"
  }
}


# Creates an EC2 virtual machine in AWS
resource "aws_instance" "TF" {
  ami           = "ami-03db9d0d2480429f1"
  instance_type = "t3.micro"

  tags = {
    Name = "terraform-ec2"
  }
}