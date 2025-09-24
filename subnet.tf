resource "aws_subnet" "Public_Subnets" {
  count             = length(var.Public_Subnets_cidr)
  vpc_id            = aws_vpc.prodemovpc.id
  cidr_block        = element(var.Public_Subnets_cidr, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-Public-Subnet-${count.index + 1}"
  }
}

resource "aws_subnet" "Private_Subnets" {
  count             = length(var.Private_Subnets_cidr)
  vpc_id            = aws_vpc.prodemovpc.id
  cidr_block        = element(var.Private_Subnets_cidr, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-Private-Subnet-${count.index + 1}"
  }
}