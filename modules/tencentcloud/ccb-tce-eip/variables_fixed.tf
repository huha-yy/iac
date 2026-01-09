variable "internet_charge_type" {
  description = "[Fixed] 计费模式 (按流量/带宽包)"
  type        = string
  default     = "TRAFFIC_POSTPAID_BY_HOUR"
}

variable "internet_max_bandwidth_out" {
  description = "[Fixed] 公网带宽上限 (Mbps)。银行防误操作：强制限流 5Mbps。"
  type        = number
  default     = 5  # 极低默认值，防止误操作

  validation {
    condition     = var.internet_max_bandwidth_out >= 1 && var.internet_max_bandwidth_out <= 5
    error_message = "Err: [Fixed] internet_max_bandwidth_out 为银行防误操作红线，必须在 1-5 Mbps 之间。"
  }
}

locals {
  # L3 固定标签：强制合并到资源 tags 中（优先级高于 var.tags）
  module_tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-eip"
  }

  tags = merge(var.tags, local.module_tags)
}
