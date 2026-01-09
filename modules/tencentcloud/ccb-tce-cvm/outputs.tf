output "id" {
  description = "CVM 实例 ID"
  value       = tencentcloud_instance.this.id
}

output "private_ip" {
  description = "内网 IP 地址"
  value       = tencentcloud_instance.this.private_ip
}

output "availability_zone" {
  description = "实例所在可用区"
  value       = tencentcloud_instance.this.availability_zone
}

output "public_ip" {
  description = "公网 IP（如分配）"
  value       = tencentcloud_instance.this.public_ip
}

output "instance_name" {
  description = "实例名称"
  value       = tencentcloud_instance.this.instance_name
}

output "instance_charge_type" {
  description = "计费模式"
  value       = tencentcloud_instance.this.instance_charge_type
}

output "vpc_id" {
  description = "所属 VPC ID"
  value       = tencentcloud_instance.this.vpc_id
}

output "instance_status" {
  description = "实例当前状态"
  value       = tencentcloud_instance.this.instance_status
}

output "tags" {
  description = "实例标签"
  value       = tencentcloud_instance.this.tags
}

