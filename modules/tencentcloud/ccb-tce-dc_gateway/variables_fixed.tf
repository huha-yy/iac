variable "network_type" {
  description = "[Fixed] 关联网络类型。建行环境聚焦 VPC 关联，固定为 VPC。"
  type        = string
  default     = "VPC"

  validation {
    condition     = var.network_type == "VPC"
    error_message = "Err: [Fixed] network_type 为合规固定值，必须为 VPC。"
  }
}

variable "gateway_type" {
  description = "[Fixed] 网关类型: NORMAL (标准型) 或 NAT (NAT型)"
  type        = string
  # 银行通常用标准型做三层互联
  default     = "NORMAL"

  validation {
    condition     = can(regex("^(NORMAL|NAT)$", var.gateway_type))
    error_message = "Err: gateway_type 仅支持 NORMAL 或 NAT。"
  }
}
