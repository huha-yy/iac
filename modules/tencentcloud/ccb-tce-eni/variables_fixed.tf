variable "description" {
  description = "[Fixed] 描述（固定）"
  type        = string
  default     = "Created by Terraform for HA/Multi-homing"

  validation {
    condition     = var.description == "Created by Terraform for HA/Multi-homing"
    error_message = "Err: [Fixed] description 为合规固定值，必须为 \"Created by Terraform for HA/Multi-homing\"。"
  }
}

locals {
  # L3 固定标签：强制合并到资源 tags 中（优先级高于 var.tags）
  module_tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-vpc-eni"
  }

  tags = merge(var.tags, local.module_tags)
}

