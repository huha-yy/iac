# L1 Parameters (AI Visible)
# L1 参数（AI 可见）- 基础必填参数

variable "clb_name" {
  description = "负载均衡实例名称 (e.g., clb-crm-prod)"
  type        = string

  validation {
    condition     = length(var.clb_name) <= 60
    error_message = "Err: 名称长度不能超过 60 字符。"
  }
}

variable "network_type" {
  description = "网络类型: INTERNAL (内网) 或 OPEN (公网)"
  type        = string
  
  # 银行默认几乎都是内网，防止 AI 误开公网
  default     = "INTERNAL"

  validation {
    condition     = contains(["OPEN", "INTERNAL"], var.network_type)
    error_message = "Err: 仅支持 OPEN 或 INTERNAL。"
  }
}

variable "vpc_id" {
  description = "所属 VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "所属子网 ID (内网 CLB 必须指定子网以分配 VIP)"
  type        = string
}

variable "security_groups" {
  description = "绑定的安全组 ID 列表"
  type        = list(string)
  default     = []
}

# ====================================================================
# L2: 性能与日志参数 (AI 可选)
# ====================================================================


variable "master_zone_id" {
  description = "主可用区 ID (仅性能型需要指定，如 ap-beijing-1)"
  type        = string
  default     = null
}

