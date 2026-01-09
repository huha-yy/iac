resource "tencentcloud_instance" "this" {
  availability_zone  = var.availability_zone
  subnet_id          = var.subnet_id
  image_id           = var.image_id
  security_groups    = var.security_groups
  instance_name      = var.instance_name
  instance_type      = var.instance_type
  system_disk_type   = var.system_disk_type
  system_disk_size   = var.system_disk_size
  vpc_id             = var.vpc_id != "" ? var.vpc_id : null

  # --- L3 固定合规项 ---
  internet_max_bandwidth_out = var.internet_max_bandwidth_out
  instance_charge_type       = var.instance_charge_type
  stopped_mode               = var.stopped_mode

  tags = merge(
    {
      "CreatedBy" = "CloudJi-Agentic-Infra"
      "Module"    = "ccb-tce-cvm"
    },
    var.tags
  )
}