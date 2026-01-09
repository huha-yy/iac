resource "tencentcloud_nat_gateway" "this" {
  vpc_id         = var.vpc_id
  name           = var.name
  max_concurrent = var.max_concurrent
  
  # 绑定 EIP
  # v1.59.18：字段名为 assigned_eip_set（类型：set(string)），且为必填；元素为 EIP ID（eip-xxxx）。
  assigned_eip_set = toset([var.eip_id])

  tags = local.tags
}

