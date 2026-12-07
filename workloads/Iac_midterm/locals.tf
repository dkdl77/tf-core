locals {
  org     = "tf-core"
  project = "ticket"

  namespace = local.project

  names = {
    role    = "${local.namespace}-role-ssm"
    profile = "${local.namespace}-profile-ssm"
    sg      = "${local.namespace}-sg-app"
    ec2     = "${local.namespace}-ec2-app"
  }
}
