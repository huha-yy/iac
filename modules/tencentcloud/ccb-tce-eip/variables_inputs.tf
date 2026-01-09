
# ====================================================================
# L1: AI 必须根据用户意图和拓扑关系生成的参数
# ====================================================================

variable "name" {
  description = "EIP 名称"
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0 && length(trimspace(var.name)) <= 60
    error_message = "Err: name 不能为空，且长度需在 1-60 字符之间。"
  }
}

variable "instance_id" {
  description = "需要绑定的 CVM 或 CLB 实例 ID"
  type        = string

  validation {
    condition     = length(trimspace(var.instance_id)) > 0
    error_message = "Err: instance_id 不能为空。"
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
      can(var.tags["Environment"]) && length(trimspace(var.tags["Environment"]) > 0
    )
    error_message = "Err: tags 必须包含非空的 Project、Owner、Environment。"
  }
}
