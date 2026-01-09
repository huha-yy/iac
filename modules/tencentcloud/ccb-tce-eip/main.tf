resource "tencentcloud_eip" "this" {
  name                       = var.name
  internet_charge_type       = var.internet_charge_type
  internet_max_bandwidth_out = var.internet_max_bandwidth_out
  tags                       = local.tags
}

resource "tencentcloud_eip_association" "this" {
  eip_id                 = tencentcloud_eip.this.id
  instance_id             = var.instance_id
}

