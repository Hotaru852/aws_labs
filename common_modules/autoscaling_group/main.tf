resource "aws_lb_target_group" "this" {
  name        = var.alb_tg_name
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200" # Expect a 200 OK status code
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = merge(var.tags, {
    Name = var.alb_tg_name
  })
}

resource "aws_lb" "this" {
  name               = var.alb_name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_id]
  subnets            = var.subnets

  tags = merge(var.tags, {
    Name = var.alb_name
  })
}

resource "aws_launch_template" "this" {
  name_prefix = var.template_name_prefix
  image_id = var.template_image_id
  instance_type = var.template_instance_type
  vpc_security_group_ids = [var.security_group_id]
  
  tags = merge(var.tags, {
    Name = var.template_name_prefix
  })
}

resource "aws_lb_listener" "this" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }

  tags = merge(var.tags, {
    Name = "${var.alb_name}-listener"
  })
}

resource "aws_autoscaling_group" "this" {
  name_prefix = var.asg_name_prefix
  min_size = var.asg_min_size
  max_size = var.asg_max_size
  desired_capacity = var.asg_desired_capacity
  health_check_type = "ELB"
  health_check_grace_period = 300
  vpc_zone_identifier = var.subnets
  target_group_arns = [aws_lb_target_group.this.arn]
  
  launch_template {
    id = aws_launch_template.this.id
    version = "$Latest"
  }
  
  lifecycle {
    create_before_destroy = true
  }
}
