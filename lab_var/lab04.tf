locals {
  lab04 = {
    application_load_balancer = {
      target_group_name = "lab04-target-group"
      name = "lab04-alb"
    },
    launch_template = {
      name_prefix = "lab04-launch-template"
      image_id = "ami-0360661f54c5c8a77"
      instance_type = "t2.micro"
    },
    autoscaling_group = {
      name_prefix = "lab04-asg"
      min_size = 1
      max_size = 3
      desired_capacity = 2
    },
    network = {
      vpc_name   = "lab04-vpc"
      cidr_block = "10.0.0.0/16"
    },
    security_group = {
      name        = "lab04-sg"
      description = "Allow HTTP/S and SSH"
      ingress_rules = [
        { from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
        { from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
        { from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
      ]
    }
  }
}
