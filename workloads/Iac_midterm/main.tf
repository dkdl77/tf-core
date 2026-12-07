resource "aws_iam_role" "ssm" {
  name               = local.names.role
  assume_role_policy = data.aws_iam_policy_document.ec2_assume.json

  tags = { Name = local.names.role }
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ssm" {
  name = local.names.profile
  role = aws_iam_role.ssm.name

  tags = { Name = local.names.profile }
}

resource "aws_security_group" "app" {
  name        = local.names.sg
  description = "ticket app service port only"
  vpc_id      = data.aws_vpc.default.id

  tags = { Name = local.names.sg }
}

resource "aws_vpc_security_group_ingress_rule" "app" {
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = var.service_port
  to_port           = var.service_port
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "app" {
  ami                         = data.aws_ami.al2023.id
  instance_type               = var.instance_type
  subnet_id                   = sort(data.aws_subnets.default.ids)[0]
  vpc_security_group_ids      = [aws_security_group.app.id]
  iam_instance_profile        = aws_iam_instance_profile.ssm.name
  associate_public_ip_address = true
  user_data_base64            = local.user_data_base64
  user_data_replace_on_change = true

  tags = { Name = local.names.ec2 }
}
