locals {
  names = {
    sg_lb   = "${var.namespace}-sg-lb"
    alb     = "${var.namespace}-alb-main"
    tg      = "${var.namespace}-tg-app"
    role    = "${var.namespace}-role-ec2"
    profile = "${var.namespace}-profile-ec2"
  }
}
