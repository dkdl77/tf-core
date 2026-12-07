variable "env" {
  description = "환경 이름"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env는 dev 또는 prod여야 합니다."
  }
}

variable "infra_lb_listener_port" {
  description = "ALB 리스너 포트 (infra fact)"
  type        = number

  validation {
    condition     = var.infra_lb_listener_port > 0 && var.infra_lb_listener_port <= 65535
    error_message = "포트는 1~65535 사이여야 합니다."
  }
}

variable "infra_lt_service_port" {
  description = "애플리케이션 서비스 포트 (infra fact)"
  type        = number

  validation {
    condition     = var.infra_lt_service_port >= 1024 && var.infra_lt_service_port <= 65535
    error_message = "서비스 포트는 1024~65535 사이여야 합니다."
  }
}

variable "infra_asg_deploy_version" {
  description = "배포 버전 (infra fact)"
  type        = string

  validation {
    condition     = can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.infra_asg_deploy_version))
    error_message = "배포 버전은 1.0.0 형식이어야 합니다."
  }
}

variable "infra_lt_instance_type" {
  description = "인스턴스 유형 (env factor)"
  type        = string

  validation {
    condition     = contains(["t3.medium", "t3.large"], var.infra_lt_instance_type)
    error_message = "인스턴스 유형은 t3.medium 또는 t3.large여야 합니다."
  }
}

variable "infra_asg_min_size" {
  description = "ASG 최소 크기 (env factor)"
  type        = number
}

variable "infra_asg_max_size" {
  description = "ASG 최대 크기 (env factor)"
  type        = number
}

variable "infra_asg_desired_capacity" {
  description = "ASG 희망 크기 (env factor)"
  type        = number
}
