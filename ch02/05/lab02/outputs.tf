output "instance" {
  value = {
    (local.instance.name) = {
      id        = aws_instance.app.id
      public_ip = aws_instance.app.public_ip
    }
  }
}

output "sg" {
  value = {
    id   = aws_security_group.instance.id
    name = aws_security_group.instance.name
  }
}

output "subents" {
  value = data.aws_subnets.default
}