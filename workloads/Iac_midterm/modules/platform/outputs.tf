output "lb" {
  value = {
    main = {
      arn      = aws_lb.main.arn
      dns_name = aws_lb.main.dns_name
    }
  }
}

output "security_group" {
  value = {
    lb = { id = aws_security_group.lb.id }
  }
}

output "target_group" {
  value = {
    app = { arn = aws_lb_target_group.app.arn, name = aws_lb_target_group.app.name }
  }
}

output "instance_profile" {
  value = {
    ec2 = { name = aws_iam_instance_profile.ec2.name, arn = aws_iam_instance_profile.ec2.arn }
  }
}
