
# ====================================================================
# L1: AI 必须根据用户意图和拓扑关系生成的参数
# ====================================================================

variable "vpc_id" {
  description = "VPC ID（用于关联 VPC；内部会映射到 tencentcloud_dc_gateway.network_instance_id）"
  type        = string

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0 && can(regex("^vpc-[a-z0-9]+$", var.vpc_id))
    error_message = "Err: vpc_id 不能为空，且格式需类似 vpc-xxxxxxxx。"
  }
}

variable "name" {
  description = "专线网关名称"
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0 && length(trimspace(var.name)) <= 60
    error_message = "Err: name 不能为空，且长度需在 1-60 字符之间。"
  }
}

