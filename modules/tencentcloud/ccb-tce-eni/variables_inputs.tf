variable "vpc_id" {
  description = "VPC ID (网卡所属 VPC)"
  type        = string

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0 && can(regex("^vpc-[a-z0-9]+$", var.vpc_id))
    error_message = "Err: vpc_id 不能为空，且格式需类似 vpc-xxxxxxxx。"
  }
}

variable "subnet_id" {
  description = "子网 ID (网卡所属子网)"
  type        = string

  validation {
    condition     = length(trimspace(var.subnet_id)) > 0 && can(regex("^subnet-[a-z0-9]+$", var.subnet_id))
    error_message = "Err: subnet_id 不能为空，且格式需类似 subnet-xxxxxxxx。"
  }
}

variable "name" {
  description = "网卡名称"
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0 && length(trimspace(var.name)) <= 60
    error_message = "Err: name 不能为空，且长度需在 1-60 字符之间。"
  }
}

variable "security_groups" {
  description = "网卡绑定的安全组 ID 列表"
  type        = list(string)

  validation {
    condition     = length(var.security_groups) > 0
    error_message = "Err: security_groups 必须至少包含 1 个安全组 ID。"
  }
}

# v1.59.18: tencentcloud_eni 的参数名是 ipv4_count（总数），不支持 secondary_private_ip_count。
# 本模块对外仍暴露 secondary_private_ip_count（辅助 IP 数量），内部会映射：ipv4_count = 1 + secondary_private_ip_count。
variable "secondary_private_ip_count" {
  description = "自动分配的辅助内网 IP 数量（不指定具体 IP，避免冲突）"
  type        = number
  default     = 0

  validation {
    condition     = var.secondary_private_ip_count >= 0
    error_message = "Err: secondary_private_ip_count 不能小于 0。"
  }
}

# ====================================================================
# 标准化 Tags (输入)
# ====================================================================

variable "instance_id" {
  description = "需要绑定的 CVM 实例 ID"
  type        = string

  validation {
    condition     = length(trimspace(var.instance_id)) > 0 && can(regex("^ins-[a-z0-9]+$", var.instance_id))
    error_message = "Err: instance_id 不能为空，且格式需类似 ins-xxxxxxxx。"
  }
}

variable "tags" {
  description = "资源标签（基础 tags），必须包含 Project / Owner / Environment；模块会自动合并固定标签"
  type        = map(string)

  validation {
    condition = (
      can(var.tags["Project"]) && length(trimspace(var.tags["Project"])) > 0 &&
      can(var.tags["Owner"]) && length(trimspace(var.tags["Owner"])) > 0 &&
      can(var.tags["Environment"]) && length(trimspace(var.tags["Environment"])) > 0
    )
    error_message = "Err: tags 必须包含非空的 Project、Owner、Environment。"
  }
}
