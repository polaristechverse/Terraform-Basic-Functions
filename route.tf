resource "aws_route_table" "proddemopublicroute" {
  vpc_id = aws_vpc.prodemovpc.id
  tags = {
    "Name" = "${var.vpc_name}-Public-Route"
  }
  route {
    gateway_id = aws_internet_gateway.proddemoigw.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table" "proddemoPrivateroute" {
  vpc_id = aws_vpc.prodemovpc.id
  tags = {
    "Name" = "${var.vpc_name}-Private-Route"
  }
}
resource "aws_route_table_association" "Prod_Demo_Associcate" {
  count          = length(var.Public_Subnets_cidr)
  route_table_id = aws_route_table.proddemopublicroute.id
  subnet_id      = element(aws_subnet.Public_Subnets.*.id, count.index)
}
resource "aws_route_table_association" "Prod_Demo_Private_Associcate" {
  count          = length(var.Private_Subnets_cidr)
  route_table_id = aws_route_table.proddemoPrivateroute.id
  subnet_id      = element(aws_subnet.Private_Subnets.*.id, count.index)
}