output "id" {
  description = "VPC ID"
  value       = tencentcloud_vpc.this.id
}

output "name" {
  description = "VPC 名称"
  value       = tencentcloud_vpc.this.name
}

output "cidr_block" {
  description = "VPC 网段"
  value       = tencentcloud_vpc.this.cidr_block
}

output "default_route_table_id" {
  description = "默认路由表 ID"
  value       = tencentcloud_vpc.this.default_route_table_id
}

output "is_default" {
  description = "是否为默认 VPC"
  value       = tencentcloud_vpc.this.is_default
}