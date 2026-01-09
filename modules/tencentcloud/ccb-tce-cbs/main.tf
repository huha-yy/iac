# 1. 创建云硬盘
resource "tencentcloud_cbs_storage" "this" {
  storage_name      = var.storage_name
  storage_type      = var.storage_type
  storage_size      = var.storage_size
  availability_zone = var.availability_zone
  charge_type       = var.charge_type
  encrypt           = var.encrypt

  tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-cbs"
  }
}

# 2. 可选的快照策略
resource "tencentcloud_cbs_snapshot_policy" "this" {
  count = var.create_snapshot_policy ? 1 : 0

  snapshot_policy_name = var.snapshot_policy_name
  repeat_hours         = var.snapshot_policy_repeat_hours
  repeat_weekdays      = var.snapshot_policy_repeat_weekdays
  retention_days       = var.snapshot_policy_retention_days
}

resource "tencentcloud_cbs_snapshot_policy_attachment" "this" {
  count = var.create_snapshot_policy ? 1 : 0

  snapshot_policy_id = tencentcloud_cbs_snapshot_policy.this[0].id
  storage_id         = tencentcloud_cbs_storage.this.id
}

# 3. 可选的快照（与云盘同域）
resource "tencentcloud_cbs_snapshot" "this" {
  count = var.create_snapshot ? 1 : 0

  snapshot_name = var.snapshot_name
  storage_id    = tencentcloud_cbs_storage.this.id
}

# 4. （可选）挂载到 CVM
resource "tencentcloud_cbs_storage_attachment" "this" {
  # 只有当传入了 instance_id 时才执行挂载
  count = var.attached_instance_id != "" ? 1 : 0

  storage_id  = tencentcloud_cbs_storage.this.id
  instance_id = var.attached_instance_id
}