variable "tags" {
  type = any
}

variable "device_name" {
  type = string
  default = "/dev/sdh"
}

variable "volume_id" {
  type = string
}

variable "instance_id" {
  type = string
}
