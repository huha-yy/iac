# CCB Tencent Cloud CLB Listener Module
# 腾讯云负载均衡监听器模块
# 支持四层协议 (TCP/UDP/TCP_SSL) 和七层协议 (HTTP/HTTPS)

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
  description = "Protocol type of the listener. Valid values: TCP, UDP, TCP_SSL, HTTP, HTTPS."
  type        = string

  validation {
    condition     = contains(["TCP", "UDP", "TCP_SSL", "HTTP", "HTTPS"], var.protocol)
    error_message = "The protocol must be one of: TCP, UDP, TCP_SSL, HTTP, HTTPS."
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

# Forwarding Rules (Required for HTTP/HTTPS)
# 转发规则（HTTP/HTTPS 必需）
variable "rules" {
  description = "List of forwarding rules. Each rule defines a domain/URL path and its backend configuration. Required for HTTP/HTTPS protocols."
  type = list(object({
    domain       = string       # Domain name (e.g., "www.example.com")
    url          = string       # URL path (must start with "/")
    backend_port = number       # Backend server port
    backend_ids  = list(string) # List of backend CVM instance IDs (empty list = no auto-binding)
  }))
  default     = []

  validation {
    condition     = length(var.rules) == 0 || (length(var.rules) >= 1 && alltrue([for rule in var.rules : length(rule.domain) >= 1 && length(rule.domain) <= 80]))
    error_message = "If rules are provided, each rule's domain length must be between 1 and 80 characters."
  }

  validation {
    condition     = length(var.rules) == 0 || (length(var.rules) >= 1 && alltrue([for rule in var.rules : can(regex("^/", rule.url))]))
    error_message = "If rules are provided, each rule's url must start with '/' (e.g., '/', '/api', '/images')."
  }

  validation {
    condition     = length(var.rules) == 0 || (length(var.rules) >= 1 && alltrue([for rule in var.rules : rule.backend_port >= 1 && rule.backend_port <= 65535]))
    error_message = "If rules are provided, each rule's backend_port must be between 1 and 65535."
  }
}

# L2 Parameters (AI Visible with Validation)
# L2 参数（AI 可见，带验证）- 可选参数

# Certificate Parameters (TCP_SSL and HTTPS only)
variable "certificate_id" {
  description = "ID of the server certificate. Required for TCP_SSL and HTTPS protocols."
  type        = string
  default     = null
}

variable "certificate_ssl_mode" {
  description = "Type of certificate. Valid values: UNIDIRECTIONAL (one-way), MUTUAL (two-way). Required for TCP_SSL and HTTPS."
  type        = string
  default     = null

  validation {
    condition     = var.certificate_ssl_mode == null || contains(["UNIDIRECTIONAL", "MUTUAL"], var.certificate_ssl_mode)
    error_message = "The certificate_ssl_mode must be either 'UNIDIRECTIONAL' or 'MUTUAL'."
  }
}

variable "certificate_ca_id" {
  description = "ID of the client certificate. Required when certificate_ssl_mode is MUTUAL."
  type        = string
  default     = null
}

variable "sni_switch" {
  description = "Indicates whether SNI is enabled. Only supported with HTTPS protocol. If enabled, each rule can have its own certificate."
  type        = bool
  default     = false
}

# Scheduling Parameters
variable "scheduler" {
  description = "Scheduling method of the CLB listener. Valid values: WRR (weighted round-robin), IP HASH (L7 only), LEAST_CONN."
  type        = string
  default     = "WRR"

  validation {
    condition     = contains(["WRR", "IP HASH", "LEAST_CONN"], var.scheduler)
    error_message = "The scheduler must be one of: WRR, IP HASH, LEAST_CONN."
  }
}

variable "session_expire_time" {
  description = "Session persistence time in seconds. Valid range: 30-3600. Only available when scheduler is WRR. Not available for TCP_SSL."
  type        = number
  default     = null

  validation {
    condition     = var.session_expire_time == null || (var.session_expire_time >= 30 && var.session_expire_time <= 3600)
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

# Health Check - Advanced Parameters (L4 only)
variable "health_check_port" {
  description = "Health check port. Default uses the backend service port. Only applicable to TCP/UDP/TCP_SSL listeners."
  type        = number
  default     = null

  validation {
    condition     = var.health_check_port == null || (var.health_check_port >= 1 && var.health_check_port <= 65535)
    error_message = "The health_check_port must be between 1 and 65535."
  }
}

# Health Check - HTTP Type Parameters (when health_check_type=HTTP)
variable "health_check_http_code" {
  description = "HTTP health check status code. When health_check_type is HTTP, this is required. 1=1xx, 2=2xx, 4=3xx, 8=4xx, 16=5xx."
  type        = number
  default     = null

  validation {
    condition     = var.health_check_http_code == null || (var.health_check_http_code >= 1 && var.health_check_http_code <= 31)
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
    condition     = var.health_check_http_path == null || can(regex("^/", var.health_check_http_path))
    error_message = "The health_check_http_path must start with '/'."
  }
}

variable "health_check_http_version" {
  description = "HTTP version of backend service. Valid values: HTTP/1.0, HTTP/1.1. Used when health_check_type is HTTP."
  type        = string
  default     = null

  validation {
    condition     = var.health_check_http_version == null || contains(["HTTP/1.0", "HTTP/1.1"], var.health_check_http_version)
    error_message = "The health_check_http_version must be either 'HTTP/1.0' or 'HTTP/1.1'."
  }
}

# Health Check - CUSTOM Type Parameters (when health_check_type=CUSTOM)
variable "health_check_context_type" {
  description = "Health check input format. Valid values: HEX, TEXT. Required when health_check_type is CUSTOM."
  type        = string
  default     = null

  validation {
    condition     = var.health_check_context_type == null || contains(["HEX", "TEXT"], var.health_check_context_type)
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

# Advanced Parameters (L7 only)
variable "forward_type" {
  description = "Forwarding protocol between CLB and backend. Valid values: HTTP, HTTPS, TRPC. Only applicable to HTTP/HTTPS listeners."
  type        = string
  default     = "HTTP"

  validation {
    condition     = contains(["HTTP", "HTTPS", "TRPC"], var.forward_type)
    error_message = "The forward_type must be one of: HTTP, HTTPS, TRPC."
  }
}

variable "http2_switch" {
  description = "Indicates whether to enable HTTP/2 protocol. Only applicable to HTTPS listeners."
  type        = bool
  default     = false
}

# Backend Binding (Optional Built-in Attachment)
# 后端绑定（可选的内置绑定功能）
variable "backend_instance_ids" {
  description = "List of backend CVM instance IDs. If empty, no backend attachment will be created for L4 listeners. This is an OPTIONAL feature - users can still manually create tencentcloud_clb_attachment if preferred."
  type        = list(string)
  default     = []
}

variable "backend_port" {
  description = "Backend service port for all targets. Required when backend_instance_ids is not empty."
  type        = number
  default     = null

  validation {
    condition     = var.backend_port == null || (var.backend_port >= 1 && var.backend_port <= 65535)
    error_message = "The backend_port must be between 1 and 65535."
  }
}
