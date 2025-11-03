locals {
  lab01 = {
    ec2 = {
      instance_name = "lab01-instance"
      user_data = <<-EOF
                 #!/usr/bin/env bash
                 apt update
                 apt upgrade -y
                 apt install unzip
                 curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
                 unzip awscliv2.zip
                 sudo ./aws/install
                  EOF
    }
  }
}
