# modules/ccb-tce-vpc-acl/main.tf

# =========================================================
# 辅助函数：将规则对象转换为 ACL 格式字符串
# 格式: [action]#[cidr_ip]#[port]#[protocol]
# =========================================================
locals {
  # 将入站规则对象列表转换为 ACL 格式字符串列表
  ingress_rules = [
    for rule in var.ingress_entries : "${rule.action}#${rule.cidr_ip}#${rule.port}#${rule.protocol}"
  ]

  # 将出站规则对象列表转换为 ACL 格式字符串列表
  egress_rules = [
    for rule in var.egress_entries : "${rule.action}#${rule.cidr_ip}#${rule.port}#${rule.protocol}"
  ]
}

# =========================================================
# 资源: 网络 ACL (Network ACL)
# =========================================================
resource "tencentcloud_vpc_acl" "this" {
  vpc_id = var.vpc_id
  name   = var.name

  # 入站规则：格式为 [action]#[cidr_ip]#[port]#[protocol]
  ingress = local.ingress_rules

  # 出站规则：格式为 [action]#[cidr_ip]#[port]#[protocol]
  egress = local.egress_rules

  # =========================================================
  # Meta: 资产标签 (用于成本核算与溯源)
  # =========================================================
  # 注意：tencentcloud_vpc_acl 可能不支持 tags 字段
  # 根据 schema 验证，tags 字段为 null，因此不设置
}

# =========================================================
# 架构说明：Inline 模式
# =========================================================
# 本模块采用 Inline 模式，将规则直接内嵌在 ACL 资源中。
# ACL 规则格式：${action}#${cidr_ip}#${port}#${protocol}
# 例如：ACCEPT#0.0.0.0/0#80#TCP
#
# 注意：
# - 当 protocol 为 ICMP 或 ALL 时，port 必须为 ALL
# - ACL 是无状态的，规则顺序很重要
# - 规则格式严格遵循腾讯云 API 规范

