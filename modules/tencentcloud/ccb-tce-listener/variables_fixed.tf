# L3 Parameters (Compliance / Fixed Values)
# L3 参数（合规固定值）- 健康检查默认配置

variable "health_check_switch" {
  description = "Indicates whether health check is enabled. Recommended to keep enabled."
  type        = bool
  default     = true
}

variable "health_check_type" {
  description = "Protocol used for health check. Valid values: TCP (default), HTTP, CUSTOM. Only applicable to L4 listeners (TCP/UDP/TCP_SSL)."
  type        = string
  default     = "TCP"

  validation {
    condition     = contains(["TCP", "HTTP", "CUSTOM"], var.health_check_type)
    error_message = "The health_check_type must be one of: TCP, HTTP, CUSTOM."
  }
}

variable "health_check_interval_time" {
  description = "Interval time of health check in seconds. Valid range: 5-300."
  type        = number
  default     = 5

  validation {
    condition     = var.health_check_interval_time >= 5 && var.health_check_interval_time <= 300
    error_message = "The health_check_interval_time must be between 5 and 300 seconds."
  }
}

variable "health_check_time_out" {
  description = "Response timeout of health check in seconds. Valid range: 2-60. Must be less than interval_time. Only for TCP/UDP/TCP_SSL."
  type        = number
  default     = 2

  validation {
    condition     = var.health_check_time_out >= 2 && var.health_check_time_out <= 60
    error_message = "The health_check_time_out must be between 2 and 60 seconds."
  }
}

variable "health_check_health_num" {
  description = "Health threshold of health check. Number of consecutive successful checks to be considered healthy. Valid range: 2-10."
  type        = number
  default     = 3

  validation {
    condition     = var.health_check_health_num >= 2 && var.health_check_health_num <= 10
    error_message = "The health_check_health_num must be between 2 and 10."
  }
}

variable "health_check_unhealth_num" {
  description = "Unhealthy threshold of health check. Number of consecutive failed checks to be considered unhealthy. Valid range: 2-10."
  type        = number
  default     = 3

  validation {
    condition     = var.health_check_unhealth_num >= 2 && var.health_check_unhealth_num <= 10
    error_message = "The health_check_unhealth_num must be between 2 and 10."
  }
}
