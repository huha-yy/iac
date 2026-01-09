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
  description = "Protocol type of the listener. Valid values: HTTP, HTTPS."
  type        = string

  validation {
    condition     = contains(["HTTP", "HTTPS"], var.protocol)
    error_message = "The protocol must be either 'HTTP' or 'HTTPS' for this module."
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

variable "rules" {
  description = "List of forwarding rules. Each rule defines a domain/URL path and its backend configuration."
  type = list(object({
    domain       = string       # Domain name (e.g., "www.example.com")
    url          = string       # URL path (must start with "/")
    backend_port = number       # Backend server port
    backend_ids  = list(string) # List of backend CVM instance IDs (empty list = no auto-binding)
  }))

  validation {
    condition     = length(var.rules) >= 1
    error_message = "At least one rule must be defined."
  }

  validation {
    condition     = alltrue([for rule in var.rules : length(rule.domain) >= 1 && length(rule.domain) <= 80])
    error_message = "Each rule's domain length must be between 1 and 80 characters."
  }

  validation {
    condition     = alltrue([for rule in var.rules : can(regex("^/", rule.url))])
    error_message = "Each rule's url must start with '/' (e.g., '/', '/api', '/images')."
  }

  validation {
    condition     = alltrue([for rule in var.rules : rule.backend_port >= 1 && rule.backend_port <= 65535])
    error_message = "Each rule's backend_port must be between 1 and 65535."
  }
}

# L2 Parameters (AI Visible with Validation)
# L2 参数（AI 可见，带验证）- 可选参数

# Certificate Parameters (HTTPS only)
variable "certificate_id" {
  description = "ID of the server certificate. Required for HTTPS protocol."
  type        = string
  default     = null
}

variable "certificate_ssl_mode" {
  description = "Type of certificate. Valid values: UNIDIRECTIONAL (one-way), MUTUAL (two-way). Required for HTTPS."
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

variable "sni_switch" {
  description = "Indicates whether SNI is enabled. Only supported with HTTPS protocol. If enabled, each rule can have its own certificate."
  type        = bool
  default     = false
}

# Scheduling Parameters
variable "scheduler" {
  description = "Scheduling method of the CLB listener. Valid values: WRR (weighted round-robin), IP HASH, LEAST_CONN."
  type        = string
  default     = "WRR"

  validation {
    condition     = contains(["WRR", "IP HASH", "LEAST_CONN"], var.scheduler)
    error_message = "The scheduler must be one of: WRR, IP HASH, LEAST_CONN."
  }
}

variable "session_expire_time" {
  description = "Session persistence time in seconds. Valid range: 30-3600. Only available when scheduler is WRR."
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

# Advanced Parameters
variable "forward_type" {
  description = "Forwarding protocol between CLB and backend. Valid values: HTTP, HTTPS, TRPC."
  type        = string
  default     = "HTTP"

  validation {
    condition     = contains(["HTTP", "HTTPS", "TRPC"], var.forward_type)
    error_message = "The forward_type must be one of: HTTP, HTTPS, TRPC."
  }
}

variable "http2_switch" {
  description = "Indicates whether to enable HTTP/2 protocol."
  type        = bool
  default     = false
}

