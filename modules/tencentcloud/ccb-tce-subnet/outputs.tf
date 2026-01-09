output "id" {
  description = "子网 ID"
  value       = tencentcloud_subnet.this.id
}

output "name" {
  description = "子网名称"
  value       = tencentcloud_subnet.this.name
}

output "cidr_block" {
  description = "子网网段"
  value       = tencentcloud_subnet.this.cidr_block
}

output "availability_zone" {
  description = "子网所在可用区"
  value       = tencentcloud_subnet.this.availability_zone
}

output "vpc_id" {
  description = "所属 VPC ID"
  value       = tencentcloud_subnet.this.vpc_id
}

output "route_table_id" {
  description = "关联的路由表 ID"
  value       = tencentcloud_subnet.this.route_table_id
}

output "available_ip_count" {
  description = "可用 IP 数量"
  value       = tencentcloud_subnet.this.available_ip_count
}