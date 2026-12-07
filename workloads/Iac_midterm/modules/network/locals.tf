locals {
  subnets = {
    public_a  = { cidr_block = cidrsubnet(var.vpc_cidr_block, 8, 0), az = "ap-northeast-2a" }
    public_c  = { cidr_block = cidrsubnet(var.vpc_cidr_block, 8, 1), az = "ap-northeast-2c" }
    private_a = { cidr_block = cidrsubnet(var.vpc_cidr_block, 8, 10), az = "ap-northeast-2a" }
    private_c = { cidr_block = cidrsubnet(var.vpc_cidr_block, 8, 11), az = "ap-northeast-2c" }
  }
}
