output "aws_subnets" {
  value = aws_subnet.Public_Subnets.*.id
}

output "aws_vpc_id" {
  value = aws_vpc.prodemovpc.id
}

output "aws_subnet_1" {
  value = aws_subnet.Public_Subnets.0.id
}

output "aws_subnet_2" {
  value = aws_subnet.Public_Subnets.1.id
}

output "aws_subnet_3" {
  value = aws_subnet.Public_Subnets.2.id
}
