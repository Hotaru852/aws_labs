variable "tags" {
  type = any
}

variable "ami" {
  type = string
  default = "ami-0a2fc2446ff3412c3"
}

variable "instance_type" {
  type = string
  default = "t2.micro"
}

variable "instance_name" {
  type = string
}

variable "user_data" {
  type = string
  default = <<-EOF
            #!/usr/bin/env bash
            apt update 
            apt upgrade -y
            EOF
  nullable = false
}

variable "vpc_security_group_ids" {
  type = list(string)
}

variable "subnet_id" {
  type = string
}

variable "key_name" {
  type = string
}
