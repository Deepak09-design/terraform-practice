terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "test" {
  ami           = "ami-002192a70217ac181"
  instance_type = "t2.micro"

  tags = {
    Name = "Test"
  }
}