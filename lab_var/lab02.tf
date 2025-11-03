locals {
  lab02 = {
    ec2 = {
      public = {
        instance_name = "lab02-public-instance"
        subnet_type   = "public"
        instance_type = "public"
        user_data     = <<-EOF
                        #!/usr/bin/env bash
                        apt update
                        apt install -y nginx
                        systemctl start nginx
                        systemctl enable nginx
                        EOF
      },
      bastion = {
        instance_name = "lab02-bastion-host"
        subnet_type   = "public"
        instance_type = "bastion"
      },
      private = {
        instance_name = "lab02-private-instance"
        subnet_type   = "private"
        instance_type = "private"
      }
    },
    ebs = {
      volume_name = "lab02-ebs"
    },
    network = {
      vpc_name   = "lab02-vpc"
      cidr_block = "10.0.0.0/16"
    },
    security_group = {
      public = {
        name        = "lab02-public-sg"
        description = "Allow HTTP/S and SSH"
        ingress_rules = [
          { from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
          { from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
          { from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
        ]
      },
      bastion = {
        name        = "lab02-bastion-sg"
        description = "Allow SSH"
        ingress_rules = [
          { from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
        ]
      },
      private = {
        name        = "lab02-private-sg"
        description = "Allow SSH from bastion host"
        ingress_rules = [
          { from_port = 22, to_port = 22, protocol = "tcp" }
        ]
      }
    }
  }
}
