locals {
  global_variables = {
    environment = "lab"
    owner       = "quynd27"
    project     = "aws"
  }

  tags = {
    environment    = "lab"
    owner          = "quynd27"
    project        = "aws"
    provisioned_by = "terraform"
  }
}

