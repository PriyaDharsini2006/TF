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
  region = "ap-south-2"
}