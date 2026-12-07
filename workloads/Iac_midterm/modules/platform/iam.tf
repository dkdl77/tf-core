resource "aws_iam_role" "ec2" {
  name               = local.names.role
  assume_role_policy = data.aws_iam_policy_document.ec2_assume.json

  tags = { Name = local.names.role }
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2" {
  name = local.names.profile
  role = aws_iam_role.ec2.name

  tags = { Name = local.names.profile }
}
