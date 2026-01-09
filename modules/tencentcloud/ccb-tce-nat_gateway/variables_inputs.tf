variable "vpc_id" {
  description = "VPC ID (用于关联 VPC；来自 ccb-tce-vpc 模块输出)"
  type        = string

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0 && can(regex("^vpc-[a-z0-9]+$", var.vpc_id))
    error_message = "Err: vpc_id 不能为空，且格式需类似 vpc-xxxxxxxx。"
  }
}

variable "name" {
  description = "NAT 网关名称"
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0 && length(trimspace(var.name)) <= 60
    error_message = "Err: name 不能为空，且长度需在 1-60 字符之间。"
  }
}

variable "eip_id" {
  description = "绑定的 EIP 实例 ID (eip-xxxx)"
  type        = string

  validation {
    condition     = length(trimspace(var.eip_id)) > 0 && can(regex("^eip-[a-z0-9]+$", var.eip_id))
    error_message = "Err: eip_id 不能为空，且格式需类似 eip-xxxxxxxx。"
  }
}

# ====================================================================
# 标准化 Tags (输入)
# ====================================================================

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
