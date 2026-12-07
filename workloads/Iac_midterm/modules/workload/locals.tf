locals {
  names = {
    sg  = "${var.namespace}-sg-app"
    lt  = "${var.namespace}-lt-app"
    asg = "${var.namespace}-asg-app"
    ec2 = "${var.namespace}-ec2-app"
  }

  user_data_base64 = base64encode(templatefile("${path.module}/templates/user_data.sh.tpl", {
    service_port = var.service_port
    git_branch   = var.git_branch
    app_version  = var.deploy_version
  }))
}
