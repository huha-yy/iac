variable "name" {
  description = "安全组名称 (e.g., sg-web-prod)"
  type        = string
  
  validation {
    condition     = length(var.name) <= 60
    error_message = "Err: 名称长度不能超过 60 字符。"
  }
}

variable "description" {
  description = "用途描述 (银行合规强制要求，必须说明用途)"
  type        = string
  
  validation {
    condition     = length(var.description) > 5
    error_message = "Err: 必须填写详细的用途描述 (>5 chars)。"
  }
}

# AI 只需要填这个列表，不需要写 resource块
variable "ingress_rules" {
  description = "入站规则列表"
  type = list(object({
    protocol   = string # TCP, UDP, ICMP, ALL
    port       = string # e.g., "80", "80,443", "1-65535"
    cidr_ip    = string # e.g., "10.0.0.0/16"
    action     = string # ACCEPT, DROP
    desc       = string # 规则备注
  }))
  default = []
}

variable "egress_rules" {
  description = "出站规则列表 (通常默认放通，但建行可能要求限制)"
  type = list(object({
    protocol   = string
    port       = string
    cidr_ip    = string
    action     = string
    desc       = string
  }))
  # 给一个默认的出站放通，AI 可以覆盖
  default = [
    {
      protocol = "ALL", port = "ALL", cidr_ip = "0.0.0.0/0", action = "ACCEPT", desc = "Default Allow All Egress"
    }
  ]
}

variable "lite_rules" {
  description = "简化规则集，格式为 [action]#[source]#[port]#[protocol]"
  type = list(object({
    ingress = list(string)
    egress  = list(string)
  }))
  default = []
}