resource "tencentcloud_eni" "this" {
  vpc_id            = var.vpc_id
  subnet_id         = var.subnet_id
  name              = var.name
  description       = var.description
  security_groups   = var.security_groups
  
  # v1.59.18: 使用 ipv4_count（总数）实现"按数量自动分配"；本模块对外输入的是辅助 IP 数量。
  ipv4_count        = 1 + var.secondary_private_ip_count

  tags              = local.tags
}

resource "tencentcloud_eni_attachment" "this" {
  instance_id = var.instance_id
  eni_id     = tencentcloud_eni.this.id
}

