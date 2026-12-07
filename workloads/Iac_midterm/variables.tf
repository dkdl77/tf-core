variable "service_port" {
  description = "애플리케이션 서비스 포트"
  type        = number
  default     = 8080

  validation {
    condition     = var.service_port >= 1024 && var.service_port <= 65535
    error_message = "service_port는 1024~65535 사이여야 합니다."
  }
}

variable "instance_type" {
  description = "EC2 인스턴스 유형"
  type        = string
  default     = "t3.medium"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "instance_type은 t3.micro, t3.small, t3.medium 중 하나여야 합니다."
  }
}

variable "app_version" {
  description = "배포 버전 (바꾸면 user_data가 바뀌어 인스턴스가 교체된다)"
  type        = string
  default     = "1.0.0"

  validation {
    condition     = can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.app_version))
    error_message = "app_version은 1.0.0 형식이어야 합니다."
  }
}
