locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = true
  key_name                    = var.key_name

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y nginx
              systemctl enable nginx
              systemctl start nginx

              cat <<HTML > /usr/share/nginx/html/index.html
              <!DOCTYPE html>
              <html>
              <head>
                <title>Terraform na AWS</title>
              </head>
              <body style="font-family: Arial; text-align: center; margin-top: 50px;">
                <h1>Deploy with Terraform working</h1>
                <p>Instance provisioned on AWS with Terraform</p>
                <p>Projeto: ${var.project_name}</p>
                <p>Ambiente: ${var.environment}</p>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name = "${local.name_prefix}-ec2"
  }
}
