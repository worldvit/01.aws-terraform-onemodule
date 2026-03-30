# Create an instance using amazon ami
resource "aws_instance" "web" {
  count                  = 4
  ami                    = data.aws_ami.amazon-linux.id
  instance_type          = var.inst-type
  key_name               = aws_key_pair.mykey.key_name
  vpc_security_group_ids = [
                            aws_security_group.admin_management["admin_web"].id,
                            aws_security_group.admin_management["admin_icmp"].id]
  subnet_id = [
    aws_subnet.prod_vpc_public_subnet_0.id,  # index 0
    aws_subnet.prod_vpc_public_subnet_16.id, # index 1
    aws_subnet.prod_vpc_public_subnet_32.id, # index 2
    aws_subnet.prod_vpc_public_subnet_48.id  # index 3
  ][count.index]

  root_block_device {
    volume_size = "20"
    volume_type = "gp3"

    tags = {
      Name = "root-device"
    }
  }

  user_data = <<-EOF
    #!/bin/bash
    sudo yum update -y
    sudo amazon-linux-extras install nginx1 -y
    sudo systemctl enable --now nginx
    echo "WEB Pages" | sudo tee /usr/share/nginx/html/index.html
    sudo systemctl restart nginx
  EOF

  tags = {
    Name = "web-${count.index}"
  }
}

# Create an instance using ubuntu ami
resource "aws_instance" "database" {
  count                       = 4
  ami                         = data.aws_ami.ubuntu_2404.id
  instance_type               = var.inst-type
  key_name                    = aws_key_pair.mykey.key_name
  vpc_security_group_ids = [aws_security_group.admin_management["admin_mysql"].id]
  subnet_id = [
    aws_subnet.prod_vpc_private_subnet_64.id,  # index 0
    aws_subnet.prod_vpc_private_subnet_80.id, # index 1
    aws_subnet.prod_vpc_private_subnet_96.id, # index 2
    aws_subnet.prod_vpc_private_subnet_112.id  # index 3
  ][count.index]

  root_block_device {
    volume_size = "20"
    volume_type = "gp3"

    tags = {
      Name = "root-device"
    }
  }

  user_data = <<-EOF
    #!/bin/bash
    sudo apt update
    sudo apt install nginx -y
    sudo systemctl enable --now nginx
    echo "WEB Pages" | sudo tee /usr/share/nginx/html/index.html
  EOF

  tags = {
    Name = "database-${count.index}"
  }
}