#########################################
# Terraform AWS EC2 Example Configuration
#########################################

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"   # Must match the region where your 'test' key pair exists
}

#########################################
# Data Source: Default VPC
#########################################

data "aws_vpc" "default" {
  default = true
}

#########################################
# Security Group (Allow SSH & HTTP)
#########################################

resource "aws_security_group" "ec2_sg" {
  name        = "terraform-ec2-sg"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-ec2-sg"
  }
}

#########################################
# EC2 Instance (uses existing key pair 'test')
#########################################

resource "aws_instance" "example" {
  ami                    = "ami-06b8679c701ff297c"   # Amazon Linux 2 AMI (us-east-2)
  instance_type          = "t2.micro"
  key_name               = "test"                    # Must match your AWS key pair name
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name        = "Terraform-EC2"
    Environment = "Dev"
    CreatedBy   = "Terraform"
  }
}

#########################################
# Output Public IP
#########################################

output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.example.public_ip
}


