###########################
# EC2 Instance
###########################
resource "aws_instance" "main" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.security_group_ids
  associate_public_ip_address = true
  key_name                    = var.key_name

  user_data = templatefile("${path.module}/user_data.sh", {
    hostname = "app-server"
  })

  tags = merge(var.common_tags, {
    Name        = "app-ec2"
    Type        = "web-server"
    Environment = var.env
  })

  lifecycle {
    create_before_destroy = true
  }
}

