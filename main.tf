############################################
# Launch Template for EC2 instances in ASG
# Defines HOW instances are launched
############################################
resource "aws_launch_template" "web" {
  name_prefix   = "${var.environment}-lt-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  # Attach IAM role for SSM & AWS access
  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  # Attach EC2 security group
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  # User Data bootstraps the instance automatically
  user_data = base64encode(<<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y nginx
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>Served from ASG</h1>" > /usr/share/nginx/html/index.html
  EOF
  )

  # Tags applied to instances launched by ASG
  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${var.environment}-asg-instance"
    })
  }
}

############################################
# Auto Scaling Group
# Manages EC2 fleet size and health
############################################
resource "aws_autoscaling_group" "web_asg" {
  name                = "${var.environment}-asg"
  desired_capacity    = 2
  min_size            = 2
  max_size            = 4
  vpc_zone_identifier = data.aws_subnets.public.ids

  # ALB-based health checks
  health_check_type         = "ELB"
  health_check_grace_period = 300

  # Attach ALB target group
  target_group_arns = [aws_lb_target_group.web_tg.arn]

  # Reference launch template
  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }

  # Ensure instances are tagged
  tag {
    key                 = "Name"
    value               = "${var.environment}-asg-instance"
    propagate_at_launch = true
  }
}
