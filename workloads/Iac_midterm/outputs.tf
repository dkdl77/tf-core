output "app" {
  value = {
    instance_id = aws_instance.app.id
    public_ip   = aws_instance.app.public_ip
    url         = "http://${aws_instance.app.public_ip}:${var.service_port}"
  }
}
