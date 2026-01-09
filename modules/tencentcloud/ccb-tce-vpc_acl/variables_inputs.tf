# modules/ccb-tce-vpc-acl/variables_inputs.tf

# ====================================================================
# L1: 核心参数 (AI 必填，决定拓扑关系)
# ====================================================================

variable "vpc_id" {
  description = "所属 VPC ID (AI 需引用 ccb-tce-vpc 模块输出)"
  type        = string
}

variable "ingress_entries" {
  description = "入站规则列表"
  type = list(object({
    protocol = string # TCP, UDP, ICMP, ALL
    port     = string # 端口范围，如 "80", "80,90", "80-90", "ALL"
    cidr_ip  = string # CIDR 地址，如 "0.0.0.0/0"
    action   = string # ACCEPT 或 DROP
    desc     = string # 规则描述（用于文档，不参与格式转换）
  }))
  default = []
}

variable "egress_entries" {
  description = "出站规则列表"
  type = list(object({
    protocol = string # TCP, UDP, ICMP, ALL
    port     = string # 端口范围，如 "80", "80,90", "80-90", "ALL"
    cidr_ip  = string # CIDR 地址，如 "0.0.0.0/0"
    action   = string # ACCEPT 或 DROP
    desc     = string # 规则描述（用于文档，不参与格式转换）
  }))
  default = []
}

# ====================================================================
# L2: 约束参数 (有默认值，强校验)
# ====================================================================

variable "name" {
  description = "ACL 名称"
  type        = string
  default     = "ccb-acl-default"

  validation {
    condition     = length(var.name) <= 60
    error_message = "Err: ACL 名称长度不能超过 60 字符。"
  }
}

