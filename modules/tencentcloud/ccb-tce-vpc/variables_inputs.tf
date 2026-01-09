# ====================================================================
# L1: AI 必须根据用户意图和拓扑关系生成的参数
# ====================================================================

variable "vpc_name" {
  description = "VPC 名称 (建议格式: vpc-{org}-{env})"
  type        = string
  
  validation {
    condition     = length(var.vpc_name) > 0 && length(var.vpc_name) <= 60
    error_message = "Err: VPC 名称长度必须在 1-60 字符之间。"
  }
}

variable "cidr_block" {
  description = "VPC 网段 (e.g., 10.0.0.0/16, 172.16.0.0/12)"
  type        = string

  validation {
    # CIDR 格式校验
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}(\\/([0-9]|[1-2][0-9]|3[0-2]))?$", var.cidr_block))
    error_message = "Err: 请输入有效的 CIDR 格式 (例如: 10.0.0.0/16)。"
  }
}

# ====================================================================
# L2: 有默认值，但允许 AI 根据业务需求微调的参数
# ====================================================================

variable "tags" {
  description = "业务标签 (CostCenter, AppName 等)"
  type        = map(string)
  default     = {}
}