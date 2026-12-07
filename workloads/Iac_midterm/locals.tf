locals {
  org     = "tf-core"
  project = "ticket"

  namespace = local.project

  infra = {
    vpc = {
      cidr_block = "10.0.0.0/16"
    }
    lb = {
      listener_port     = 80
      health_check_path = "/healthz"
    }
    lt = {
      service_port  = var.service_port
      instance_type = var.instance_type
    }
    asg = {
      min_size         = 2
      max_size         = 3
      desired_capacity = 2
      deploy_version   = var.app_version
    }
  }
}
