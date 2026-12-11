terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "key_name" {
  type    = string
  default = "ansible-lab-key"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

resource "aws_instance" "slaves" {
  count = 3

  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name    = "Slave${count.index + 1}"
    Project = "Ansible-Assignment"
  }
}

output "slave_private_ips" {
  value = {
    for index, instance in aws_instance.slaves :
    "Slave${index + 1}" => instance.private_ip
  }
}
