module "network" {
  source = "./modules/network"

  namespace      = local.namespace
  vpc_cidr_block = local.infra.vpc.cidr_block
}

module "platform" {
  source = "./modules/platform"

  namespace = local.namespace
  vpc_id    = module.network.vpc["main"].id

  lb_subnets           = [module.network.subnet["public-a"].id, module.network.subnet["public-c"].id]
  lb_listener_port     = local.infra.lb.listener_port
  lb_target_group_port = local.infra.lt.service_port
  lb_health_check_path = local.infra.lb.health_check_path
}

module "workload" {
  source = "./modules/workload"

  namespace = local.namespace
  vpc_id    = module.network.vpc["main"].id

  subnets               = [module.network.subnet["private-a"].id, module.network.subnet["private-c"].id]
  lb_security_group_id  = module.platform.security_group["lb"].id
  target_group_arns     = [module.platform.target_group["app"].arn]
  instance_profile_name = module.platform.instance_profile["ec2"].name

  service_port     = local.infra.lt.service_port
  instance_type    = local.infra.lt.instance_type
  min_size         = local.infra.asg.min_size
  max_size         = local.infra.asg.max_size
  desired_capacity = local.infra.asg.desired_capacity
  deploy_version   = local.infra.asg.deploy_version
  git_branch       = "next"
}
