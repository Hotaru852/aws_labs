variable "tags" {
  type = any
}

variable "availability_zone" {
  type = string
}

variable "size" {
  type = number
  default = 8
}

variable "volume_name" {
  type = string
}
