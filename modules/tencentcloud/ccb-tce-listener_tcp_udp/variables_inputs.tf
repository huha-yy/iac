# L1 Parameters (AI Visible)
# L1 参数（AI 可见）- 基础必填参数

variable "clb_id" {
  description = "ID of the CLB instance"
  type        = string
}

variable "listener_name" {
  description = "Name of the CLB listener. Can only contain Chinese characters, English letters, numbers, underscore and hyphen '-'."
  type        = string

  validation {
    condition     = length(var.listener_name) >= 1 && length(var.listener_name) <= 60
    error_message = "The listener_name length must be between 1 and 60 characters."
  }
}

variable "protocol" {
  description = "Protocol type of the listener. Valid values: TCP, UDP, TCP_SSL."
  type        = string

  validation {
    condition     = contains(["TCP", "UDP", "TCP_SSL"], var.protocol)
    error_message = "The protocol must be one of: TCP, UDP, TCP_SSL."
  }
}

variable "port" {
  description = "Port of the CLB listener. Valid range: 1-65535."
  type        = number

  validation {
    condition     = var.port >= 1 && var.port <= 65535
    error_message = "The port must be between 1 and 65535."
  }
}

# L2 Parameters (AI Visible with Validation)
# L2 参数（AI 可见，带验证）- 可选参数

# Certificate Parameters (TCP_SSL only)
variable "certificate_id" {
  description = "ID of the server certificate. Required for TCP_SSL protocol."
  type        = string
  default     = null
}

variable "certificate_ssl_mode" {
  description = "Type of certificate. Valid values: UNIDIRECTIONAL (one-way), MUTUAL (two-way). Required for TCP_SSL."
  type        = string
  default     = null

  validation {
    condition     = var.certificate_ssl_mode == null ? true : contains(["UNIDIRECTIONAL", "MUTUAL"], var.certificate_ssl_mode)
    error_message = "The certificate_ssl_mode must be either 'UNIDIRECTIONAL' or 'MUTUAL'."
  }
}

variable "certificate_ca_id" {
  description = "ID of the client certificate. Required when certificate_ssl_mode is MUTUAL."
  type        = string
  default     = null
}

# Scheduling Parameters
variable "scheduler" {
  description = "Scheduling method of the CLB listener. Valid values: WRR (weighted round-robin), LEAST_CONN. Note: Layer 4 does NOT support IP HASH."
  type        = string
  default     = "WRR"

  validation {
    condition     = contains(["WRR", "LEAST_CONN"], var.scheduler)
    error_message = "The scheduler must be either 'WRR' or 'LEAST_CONN'. Layer 4 listeners do NOT support 'IP HASH'."
  }
}

variable "session_expire_time" {
  description = "Session persistence time in seconds. Valid range: 30-3600. Only available when scheduler is WRR. Not available for TCP_SSL."
  type        = number
  default     = null

  validation {
    condition     = var.session_expire_time == null ? true : (var.session_expire_time >= 30 && var.session_expire_time <= 3600)
    error_message = "The session_expire_time must be between 30 and 3600 seconds."
  }
}

variable "target_type" {
  description = "Backend target type. Valid values: NODE (bind ordinary nodes), TARGETGROUP (bind target group)."
  type        = string
  default     = "NODE"

  validation {
    condition     = contains(["NODE", "TARGETGROUP"], var.target_type)
    error_message = "The target_type must be either 'NODE' or 'TARGETGROUP'."
  }
}

# Health Check - Advanced Parameters
variable "health_check_port" {
  description = "Health check port. Default uses the backend service port. Only applicable to TCP/UDP/TCP_SSL listeners."
  type        = number
  default     = null

  validation {
    condition     = var.health_check_port == null ? true : (var.health_check_port >= 1 && var.health_check_port <= 65535)
    error_message = "The health_check_port must be between 1 and 65535."
  }
}

# Health Check - HTTP Type Parameters (when health_check_type=HTTP)
variable "health_check_http_code" {
  description = "HTTP health check status code. When health_check_type is HTTP, this is required. 1=1xx, 2=2xx, 4=3xx, 8=4xx, 16=5xx."
  type        = number
  default     = null

  validation {
    condition     = var.health_check_http_code == null ? true : (var.health_check_http_code >= 1 && var.health_check_http_code <= 31)
    error_message = "The health_check_http_code must be between 1 and 31."
  }
}

variable "health_check_http_domain" {
  description = "HTTP health check domain of TCP listener. Used when health_check_type is HTTP."
  type        = string
  default     = null
}

variable "health_check_http_method" {
  description = "HTTP health check method. Valid values: HEAD, GET. Used when health_check_type is HTTP."
  type        = string
  default     = "HEAD"

  validation {
    condition     = contains(["HEAD", "GET"], var.health_check_http_method)
    error_message = "The health_check_http_method must be either 'HEAD' or 'GET'."
  }
}

variable "health_check_http_path" {
  description = "HTTP health check path. Must start with '/'. Used when health_check_type is HTTP."
  type        = string
  default     = null

  validation {
    condition     = var.health_check_http_path == null ? true : can(regex("^/", var.health_check_http_path))
    error_message = "The health_check_http_path must start with '/'."
  }
}

variable "health_check_http_version" {
  description = "HTTP version of backend service. Valid values: HTTP/1.0, HTTP/1.1. Used when health_check_type is HTTP."
  type        = string
  default     = null

  validation {
    condition     = var.health_check_http_version == null ? true : contains(["HTTP/1.0", "HTTP/1.1"], var.health_check_http_version)
    error_message = "The health_check_http_version must be either 'HTTP/1.0' or 'HTTP/1.1'."
  }
}

# Health Check - CUSTOM Type Parameters (when health_check_type=CUSTOM)
variable "health_check_context_type" {
  description = "Health check input format. Valid values: HEX, TEXT. Required when health_check_type is CUSTOM."
  type        = string
  default     = null

  validation {
    condition     = var.health_check_context_type == null ? true : contains(["HEX", "TEXT"], var.health_check_context_type)
    error_message = "The health_check_context_type must be either 'HEX' or 'TEXT'."
  }
}

variable "health_check_send_context" {
  description = "Health check send content. Required when health_check_type is CUSTOM. Max length: 500 chars."
  type        = string
  default     = null
}

variable "health_check_recv_context" {
  description = "Health check receive content (expected response). Required when health_check_type is CUSTOM. Max length: 500 chars."
  type        = string
  default     = null
}

# Backend Binding (Optional Built-in Attachment)
# 后端绑定（可选的内置绑定功能）
variable "backend_instance_ids" {
  description = "List of backend CVM instance IDs. If empty, no backend attachment will be created. This is an OPTIONAL feature - users can still manually create tencentcloud_clb_attachment if preferred."
  type        = list(string)
  default     = []
}

variable "backend_port" {
  description = "Backend service port for all targets. Required when backend_instance_ids is not empty."
  type        = number
  default     = null

  validation {
    condition     = var.backend_port == null ? true : (var.backend_port >= 1 && var.backend_port <= 65535)
    error_message = "The backend_port must be between 1 and 65535."
  }
}

