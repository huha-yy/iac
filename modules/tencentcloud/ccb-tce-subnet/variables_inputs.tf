# ====================================================================
# L1: AI 必须根据用户意图和拓扑关系生成的参数
# ====================================================================

variable "vpc_id" {
  description = "所属 VPC ID (需引用 ccb-tce-vpc 模块输出)"
  type        = string
}

variable "subnet_name" {
  description = "子网名称 (e.g., subnet-app-prod)"
  type        = string
  
  validation {
    condition     = length(var.subnet_name) > 0 && length(var.subnet_name) <= 60
    error_message = "Err: 子网名称长度必须在 1-60 字符之间。"
  }
}

variable "cidr_block" {
  description = "子网网段 (e.g., 10.0.1.0/24)"
  type        = string

  validation {
    # CIDR 格式校验
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}(\\/([0-9]|[1-2][0-9]|3[0-2]))?$", var.cidr_block))
    error_message = "Err: 请输入有效的 CIDR 格式 (例如: 10.0.1.0/24)。"
  }
}

variable "availability_zone" {
  description = "可用区 (e.g., ap-beijing-1)"
  type        = string
}

# ====================================================================
# L2: 有默认值，但允许 AI 根据业务需求微调的参数
# ====================================================================

variable "route_table_id" {
  description = "关联的路由表 ID (可选，为空时使用 VPC 默认路由表)"
  type        = string
  default     = ""
}