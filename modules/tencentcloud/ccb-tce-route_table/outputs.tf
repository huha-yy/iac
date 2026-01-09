output "id" {
  description = "路由表 ID"
  value       = tencentcloud_route_table.this.id
}

output "name" {
  description = "路由表名称"
  value       = tencentcloud_route_table.this.name
}

output "vpc_id" {
  description = "所属 VPC ID"
  value       = tencentcloud_route_table.this.vpc_id
}

output "is_default" {
  description = "是否为默认路由表"
  value       = tencentcloud_route_table.this.is_default
}

output "legacy_route_entry_ids" {
  description = "使用 tencentcloud_route_entry 创建的路由条目 ID"
  value       = [for entry in tencentcloud_route_entry.legacy : entry.id]
}

output "route_table_entry_ids" {
  description = "使用 tencentcloud_route_table_entry 创建的路由条目 ID"
  value       = [for entry in tencentcloud_route_table_entry.modern : entry.id]
}