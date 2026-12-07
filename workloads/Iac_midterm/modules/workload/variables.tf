variable "namespace" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "subnets" {
  type = list(string)
}

variable "lb_security_group_id" {
  type = string
}

variable "target_group_arns" {
  type = list(string)
}

variable "instance_profile_name" {
  type = string
}

variable "service_port" {
  type = number
}

variable "instance_type" {
  type = string
}

variable "min_size" {
  type = number
}

variable "max_size" {
  type = number
}

variable "desired_capacity" {
  type = number
}

variable "deploy_version" {
  type = string
}

variable "git_branch" {
  type = string
}
