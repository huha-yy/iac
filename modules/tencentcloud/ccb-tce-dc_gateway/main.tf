resource "tencentcloud_dc_gateway" "this" {
  # v1.59.18: required = name, network_type, network_instance_id
  name                = var.name
  network_type        = var.network_type
  network_instance_id = var.vpc_id

  # 可选参数（合规固定）
  gateway_type = var.gateway_type
}

