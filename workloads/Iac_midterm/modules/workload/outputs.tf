output "asg" {
  value = {
    app = { name = aws_autoscaling_group.app.name, arn = aws_autoscaling_group.app.arn }
  }
}

output "security_group" {
  value = {
    app = { id = aws_security_group.app.id }
  }
}

output "launch_template" {
  value = {
    app = { id = aws_launch_template.app.id, latest_version = aws_launch_template.app.latest_version }
  }
}
