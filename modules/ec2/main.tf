
resource "aws_security_group" "ec2_sg" {
  name        = "guvi-project3-ec2-sg"
  description = "Security group for GUVI Project 3 EC2"
  vpc_id      = var.vpc_id

  tags = {
    Name    = "guvi-project3-ec2-sg"
    Project = "GUVI-Project3"
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.ec2_sg.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  description = "Allow HTTP traffic"
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.ec2_sg.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"

  description = "Allow outbound IPv4 traffic"
}

resource "aws_instance" "web" {
  ami                    = "ami-05647d24cc52d7496"
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  iam_instance_profile   = var.iam_instance_profile


  user_data = replace(replace(<<-EOF
  #!/bin/bash
  set -e

  dnf install -y httpd

  cat > /var/www/html/index.html <<'HTML'
  <!DOCTYPE html>
  <html>
  <head>
      <title>GUVI Project 3</title>
  </head>
  <body>
      <h1>GUVI Project 3 - AWS Infrastructure Automation</h1>
      <h2>Deployment Successful!</h2>
      <p>EC2 deployed using Terraform.</p>
      <p>Infrastructure hosted on AWS.</p>
  </body>
  </html>
  HTML

  systemctl enable --now httpd
EOF
  , "\r\n", "\n"), "\n", "\r\n")

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name    = "guvi-project3-ec2"
    Project = "GUVI-Project3"
  }
}

resource "aws_eip" "web" {
  domain = "vpc"

  tags = {
    Name    = "guvi-project3-eip"
    Project = "GUVI-Project3"
  }
}

resource "aws_eip_association" "web" {
  instance_id   = aws_instance.web.id
  allocation_id = aws_eip.web.id
}
