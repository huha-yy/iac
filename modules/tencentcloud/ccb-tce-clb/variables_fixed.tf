variable "project_id" {
  description = "[Fixed] 默认项目 ID"
  type        = number
  default     = 0
}

variable "internet_charge_type" {
  description = "[Fixed] 公网计费模式 (仅当 network_type=OPEN 时生效)"
  type        = string
  # 私有云公网出口通常统一结算，这里通常填按带宽包年包月或按流量计费
  # 根据 TCE 版本，通常是 TRAFFIC_POSTPAID_BY_HOUR
  default     = "TRAFFIC_POSTPAID_BY_HOUR"
}

variable "internet_bandwidth_max_out" {
  description = "[Fixed] 公网最大带宽 (Mbps)。内网 CLB 此参数无效。"
  type        = number
  # 限制最大带宽，防止攻击
  default     = 10 
}

