output "storage_id" {
  description = "云盘 ID"
  value       = tencentcloud_cbs_storage.this.id
}

output "snapshot_id" {
  description = "自动创建的快照 ID（如果启用 create_snapshot）"
  value       = length(tencentcloud_cbs_snapshot.this) > 0 ? tencentcloud_cbs_snapshot.this[0].id : ""
}

output "snapshot_policy_id" {
  description = "快照策略 ID（如果启用了 create_snapshot_policy）"
  value       = var.create_snapshot_policy ? tencentcloud_cbs_snapshot_policy.this[0].id : ""
}