locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Practice    = "12"
    Revision    = var.tag_revision
  }
}

resource "aws_vpc" "practice" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-vpc"
  })
}

resource "aws_subnet" "private_a" {
  vpc_id                  = aws_vpc.practice.id
  cidr_block              = var.private_subnet_a_cidr
  availability_zone       = var.availability_zone_a
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-private-a"
    Tier = "private"
  })
}

resource "aws_subnet" "private_c" {
  vpc_id                  = aws_vpc.practice.id
  cidr_block              = var.private_subnet_c_cidr
  availability_zone       = var.availability_zone_c
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-private-c"
    Tier = "private"
  })
}
