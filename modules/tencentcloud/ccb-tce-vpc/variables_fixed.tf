# ====================================================================
# L3: AI 不可见的固定参数 (建行合规红线)
# ====================================================================

variable "dns_servers" {
  description = "[Fixed] 建行内部统一 DNS 服务器地址"
  type        = set(string)
  # 假设建行内网 DNS 为 10.10.10.10
  default     = ["10.10.10.10", "10.10.10.11"]
}

variable "is_multicast" {
  description = "[Fixed] 是否开启组播 (金融云通常禁用)"
  type        = bool
  default     = false
}