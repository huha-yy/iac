# L3 Parameters (Compliance / Fixed Values)
# L3 参数（合规固定值）- 健康检查默认配置

variable "health_check_switch" {
  description = "Indicates whether health check is enabled. Recommended to keep enabled."
  type        = bool
  default     = true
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

variable "health_check_http_code" {
  description = "HTTP status code for health check. 1=1xx, 2=2xx, 4=3xx, 8=4xx, 16=5xx. Add values for multiple codes (e.g., 31=all)."
  type        = number
  default     = 31 # 1+2+4+8+16 = all codes considered healthy

  validation {
    condition     = var.health_check_http_code >= 1 && var.health_check_http_code <= 31
    error_message = "The health_check_http_code must be between 1 and 31."
  }
}

variable "health_check_http_path" {
  description = "Path for HTTP health check. Must start with '/'."
  type        = string
  default     = "/"

  validation {
    condition     = can(regex("^/", var.health_check_http_path))
    error_message = "The health_check_http_path must start with '/'."
  }
}

variable "health_check_http_domain" {
  description = "Domain name for HTTP health check. Leave empty to use the forwarding domain."
  type        = string
  default     = ""
}

variable "health_check_http_method" {
  description = "HTTP method for health check. Valid values: HEAD, GET."
  type        = string
  default     = "HEAD"

  validation {
    condition     = contains(["HEAD", "GET"], var.health_check_http_method)
    error_message = "The health_check_http_method must be either 'HEAD' or 'GET'."
  }
}

