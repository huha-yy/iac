variable "storage_type" {
  description = "[Fixed] 介质类型。默认高性能云硬盘。"
  type        = string
  default     = "CLOUD_PREMIUM"
  # 备选: CLOUD_SSD (SSD云硬盘) - 视建行资源池情况而定
}

variable "storage_usage" {
  description = "[Fixed] 用途类型 (数据盘)"
  type        = string
  default     = "DATA_DISK"
}

variable "charge_type" {
  description = "[Fixed] 计费模式"
  type        = string
  default     = "POSTPAID_BY_HOUR"
}

variable "encrypt" {
  description = "[Fixed] 是否加密 (银行生产环境可能强制要求 true，测试环境 false)"
  type        = bool
  default     = false 
}