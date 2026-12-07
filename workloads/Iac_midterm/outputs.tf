output "endpoint" {
  value = {
    url = "http://${module.platform.lb["main"].dns_name}"
    asg = module.workload.asg["app"].name
  }
}
