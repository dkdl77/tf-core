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

  user_data_base64 = base64encode(templatefile("templates/user_data.sh.tpl", {
    service_port = var.service_port
    git_branch   = "next"
    app_version  = var.app_version
  }))
}
