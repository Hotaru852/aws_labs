resource aws_ebs_volume this {
  availability_zone = var.availability_zone
  size = var.size

  tags = merge(var.tags, {
    Name = var.volume_name
  })
}
