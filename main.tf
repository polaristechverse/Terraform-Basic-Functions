resource "aws_vpc" "prodemovpc" {
  cidr_block           = var.prod_vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
  }
}

resource "aws_internet_gateway" "proddemoigw" {
  vpc_id = aws_vpc.prodemovpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}