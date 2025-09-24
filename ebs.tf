resource "aws_ebs_volume" "WebData" {
  count             = var.env == "Dev" ? 1 : 3
  availability_zone = element(var.az, count.index)
  size              = 2
  tags = {
    "Name" = "${var.vpc_name}-Web-Volume-${count.index + 1}"
  }
}
