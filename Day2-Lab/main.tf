resource "aws_s3_bucket" "my_bucket" {

  bucket = var.my_bucket

  tags = {
    Name        = var.my_bucket
    Environment = var.environment
    Owner       = var.owner
  }

}