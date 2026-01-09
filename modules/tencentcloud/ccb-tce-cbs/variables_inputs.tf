variable "availability_zone" {
  description = "可用区 (必须与待挂载的 CVM 在同一可用区)"
  type        = string
}

variable "storage_name" {
  description = "云盘名称"
  type        = string
}

variable "storage_size" {
  description = "云盘大小 (GB)。TCE通常要求 >= 10GB 且为 10 的倍数。"
  type        = number

  validation {
    condition     = var.storage_size >= 10 && var.storage_size % 10 == 0
    error_message = "Err: 大小必须大于等于 10GB 且为 10 的倍数。"
  }
}

variable "attached_instance_id" {
  description = "待挂载的 CVM 实例 ID (可选)。若为空，则仅创建磁盘不挂载。"
  type        = string
  default     = ""
}

# ====================================================================
# L2: 快照相关配置（可选，默认关闭）
# ====================================================================

variable "create_snapshot" {
  description = "是否在创建磁盘后立即生成一个快照"
  type        = bool
  default     = false
}

variable "snapshot_name" {
  description = "预置快照名称（仅在 create_snapshot 为 true 时生效）"
  type        = string
  default     = "ccb-cbs-snapshot"

  validation {
    condition     = length(var.snapshot_name) > 0
    error_message = "Err: create_snapshot 为 true 时必须提供非空 snapshot_name。"
  }
}

variable "create_snapshot_policy" {
  description = "是否为该磁盘创建快照策略"
  type        = bool
  default     = false
}

variable "snapshot_policy_name" {
  description = "快照策略名称"
  type        = string
  default     = "ccb-cbs-snapshot-policy"

  validation {
    condition     = length(var.snapshot_policy_name) > 0
    error_message = "Err: create_snapshot_policy 为 true 时必须提供非空 snapshot_policy_name。"
  }
}

variable "snapshot_policy_repeat_hours" {
  description = "快照策略触发小时 (0~23，可设置多个)"
  type        = list(number)
  default     = [0]

  validation {
    condition     = length(var.snapshot_policy_repeat_hours) > 0 && alltrue([for hour in var.snapshot_policy_repeat_hours : hour >= 0 && hour <= 23])
    error_message = "Err: repeat_hours 需为非空列表，且每个值在 0~23。"
  }
}

variable "snapshot_policy_repeat_weekdays" {
  description = "快照策略触发的工作日 (0=周日,6=周六)"
  type        = list(number)
  default     = [0]

  validation {
    condition     = length(var.snapshot_policy_repeat_weekdays) > 0 && alltrue([for weekday in var.snapshot_policy_repeat_weekdays : weekday >= 0 && weekday <= 6])
    error_message = "Err: repeat_weekdays 需为非空列表，且每个值在 0~6。"
  }
}

variable "snapshot_policy_retention_days" {
  description = "快照策略的保留天数"
  type        = number
  default     = 7

  validation {
    condition     = var.snapshot_policy_retention_days >= 1
    error_message = "Err: retention_days 必须至少为 1。"
  }
}