output "eip_id" {
  description = "EIP ID"
  value       = tencentcloud_eip.this.id
}

output "public_ip" {
  description = "公网 IP 地址"
  value       = tencentcloud_eip.this.public_ip
}

output "eip_association_id" {
  description = "EIP 绑定 ID"
  value       = tencentcloud_eip_association.this.id
}

