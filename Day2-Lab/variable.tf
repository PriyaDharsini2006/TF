variable "my_bucket" {
  type        = string
  description = "Name of the S3 bucket"
  default     = "default-bucket-12345"
}

variable "environment" {
  type        = string
  description = "Environment of the bucket"
  default     = "Development"
}

variable "owner" {
  type        = string
  description = "Owner of the bucket"
  default     = "Priya"
}