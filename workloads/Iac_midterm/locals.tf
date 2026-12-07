locals {
  org         = "tf-core"
  project     = "ticket"
  environment = var.env

  namespace = "${local.project}-${local.environment}"

  infra = {
    vpc = {
      cidr_block = "10.0.0.0/16"
    }
    lb = {
      listener_port = var.infra_lb_listener_port
    }
    lt = {
      service_port  = var.infra_lt_service_port
      instance_type = var.infra_lt_instance_type
    }
    asg = {
      min_size         = var.infra_asg_min_size
      max_size         = var.infra_asg_max_size
      desired_capacity = var.infra_asg_desired_capacity
      deploy_version   = var.infra_asg_deploy_version
    }
  }
}
