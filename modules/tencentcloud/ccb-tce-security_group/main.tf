# 1. 创建安全组实体
resource "tencentcloud_security_group" "this" {
  name        = var.name
  description = var.description
  project_id  = var.project_id
  
  # 关键：不在这里 inline 定义规则，避免冲突和管理混乱
  
  tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-security-group"
  }
}

# 2. 动态创建入站规则
resource "tencentcloud_security_group_rule" "ingress" {
  count = length(var.ingress_rules)

  security_group_id = tencentcloud_security_group.this.id
  type              = "ingress"
  
  ip_protocol = var.ingress_rules[count.index].protocol
  port_range  = var.ingress_rules[count.index].port
  cidr_ip     = var.ingress_rules[count.index].cidr_ip
  policy      = var.ingress_rules[count.index].action
  description = var.ingress_rules[count.index].desc
}

# 3. 动态创建出站规则
resource "tencentcloud_security_group_rule" "egress" {
  count = length(var.egress_rules)

  security_group_id = tencentcloud_security_group.this.id
  type              = "egress"
  
  ip_protocol = var.egress_rules[count.index].protocol
  port_range  = var.egress_rules[count.index].port
  cidr_ip     = var.egress_rules[count.index].cidr_ip
  policy      = var.egress_rules[count.index].action
  description = var.egress_rules[count.index].desc
}

resource "tencentcloud_security_group_lite_rule" "lite" {
  count = length(var.lite_rules)

  security_group_id = tencentcloud_security_group.this.id
  ingress           = var.lite_rules[count.index].ingress
  egress            = var.lite_rules[count.index].egress
}