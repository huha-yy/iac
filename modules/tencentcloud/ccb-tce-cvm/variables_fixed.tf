# ====================================================================
# L3: AI 不可见的固定参数 (建行合规红线)
# ====================================================================

variable "internet_max_bandwidth_out" {
  description = "[Fixed] 公网出带宽上限 (Mbps)。私有云内网强制为 0。"
  type        = number
  default     = 0
}

variable "system_disk_type" {
  description = "[Fixed] 系统盘介质类型。强制高性能云硬盘。"
  type        = string
  default     = "CLOUD_PREMIUM"
}

variable "instance_charge_type" {
  description = "[Fixed] 计费模式。默认按量计费。"
  type        = string
  default     = "POSTPAID_BY_HOUR"
}

variable "stopped_mode" {
  description = "[Fixed] 关机计费模式。默认关机不收费。"
  type        = string
  default     = "STOP_CHARGING"
}