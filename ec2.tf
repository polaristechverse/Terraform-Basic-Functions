resource "aws_instance" "Public_Instance" {
  count                       = var.env == "Dev" ? 1 : 3
  ami                         = lookup(var.ami, var.region)
  key_name                    = lookup(var.key, var.region)
  instance_type               = var.instance_type
  subnet_id                   = element(aws_subnet.Public_Subnets.*.id, count.index)
  vpc_security_group_ids      = [aws_security_group.sg_webserver.id]
  associate_public_ip_address = true
  tags = {
    "Name" = "${var.vpc_name}-Web-Server-${count.index + 1}"
    "Env"  = var.env
  }
  user_data = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
PVTIP=`curl -sL http://169.254.169.254/latest/meta-data/local-ipv4`
echo "*************************************************************" 
echo "<h1>$PVTIP</h1>" >> /var/www/html/index.nginx-debian.html
echo "*************************************************************"
echo "<h1>${var.vpc_name}-WebServer-${count.index + 1}" >> /var/www/html/index.nginx-debian.html
echo "*************************************************************"
EOF


}
