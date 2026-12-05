terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.56.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}
provider "aws" {
  region = "us-west-2"
}
resource "random_id" "random_id" {
  byte_length = 8 
}
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-xavier444x-bucket-namex-${random_id.random_id.hex}"
}


