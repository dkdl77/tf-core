locals {
  names = {
    sg_lb   = "${var.namespace}-sg-lb"
    alb     = "${var.namespace}-alb-main"
    tg      = "${var.namespace}-tg-app"
    role    = "${var.namespace}-role-ec2"
    profile = "${var.namespace}-profile-ec2"
  }

  # infra fact: 환경과 관계없이 같은 헬스 체크 설정은 모듈 안에 둔다
  health_check = {
    path = "/healthz"
  }
}
