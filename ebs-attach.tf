resource "aws_volume_attachment" "DemoEBSattach" {
  count       = var.env == "Dev" ? 1 : 3
  device_name = "/dev/sdh"
  volume_id   = element(aws_ebs_volume.WebData.*.id, count.index)
  instance_id = element(aws_instance.Public_Instance.*.id, count.index)
}
