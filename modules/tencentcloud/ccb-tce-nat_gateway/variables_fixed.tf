variable "max_concurrent" {
  description = "[Fixed] 最大并发连接数。v1.59.18 支持值：1000000/3000000/10000000；合规固定为最大值 10000000。"
  type        = number
  default     = 10000000

  validation {
    condition     = var.max_concurrent == 10000000
    error_message = "Err: [Fixed] max_concurrent 为合规固定值，必须为 10000000。"
  }
}

locals {
  # L3 固定标签：强制合并到资源 tags 中（优先级高于 var.tags）
  module_tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-nat-gateway"
  }

  tags = merge(var.tags, local.module_tags)
}
