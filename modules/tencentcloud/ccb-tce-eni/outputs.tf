output "eni_id" {
  description = "ENI ID（用于挂载到 CVM）"
  value       = tencentcloud_eni.this.id
}

output "primary_private_ip_address" {
  description = "主内网 IP"
  value       = try(one([for i in tencentcloud_eni.this.ipv4_info : i.ip if i.primary]), null)
}

output "mac_address" {
  description = "MAC 地址"
  value       = tencentcloud_eni.this.mac
}

output "eni_attachment_id" {
  description = "ENI 绑定 ID"
  value       = tencentcloud_eni_attachment.this.id
}

