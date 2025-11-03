variable "tags" {
  type = any
}

variable "vpc_id" {
  type = string
}

variable "subnets" {
  type = list(string)
}

variable "alb_tg_name" {
  type = string
}

variable "alb_name" {
  type = string
}

variable "template_name_prefix" {
  type = string
}

variable "template_image_id" {
  type = string
}

variable "template_instance_type" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "asg_name_prefix" {
  type = string
}

variable "asg_min_size" {
  type = number
}

variable "asg_max_size" {
  type = number
}

variable "asg_desired_capacity" {
  type = number
}
