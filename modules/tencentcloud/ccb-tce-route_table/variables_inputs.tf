# ====================================================================
# L1: AI 必须根据用户意图和拓扑关系生成的参数
# ====================================================================

variable "vpc_id" {
  description = "所属 VPC ID (需引用 ccb-tce-vpc 模块输出)"
  type        = string
}

variable "route_table_name" {
  description = "路由表名称"
  type        = string

  validation {
    condition     = length(var.route_table_name) > 0 && length(var.route_table_name) <= 60
    error_message = "Err: 路由表名称长度必须在 1-60 字符之间。"
  }
}

variable "tags" {
  description = "附加标签"
  type        = map(string)
  default     = {}
}

variable "legacy_route_entries" {
  description = "老式路由条目（tencentcloud_route_entry）"
  type = list(object({
    cidr_block = string
    next_hub   = string
    next_type  = string
  }))
  default = []
}

variable "route_table_entries" {
  description = "现代路由条目（tencentcloud_route_table_entry）"
  type = list(object({
    destination_cidr_block = string
    next_hub               = string
    next_type              = string
    description            = string
  }))
  default = []
}