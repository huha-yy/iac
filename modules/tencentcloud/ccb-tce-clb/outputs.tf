output "id" {
  description = "CLB 实例 ID"
  value       = tencentcloud_clb_instance.this.id
}

output "vip" {
  description = "CLB 虚拟 IP (VIP)"
  # tencentcloud_clb_instance 的输出字段通常叫 clb_vips (list) 或 vip (string)
  # Cursor 需根据 Schema 确认具体字段名，通常是 clb_vips[0]
  value       = tencentcloud_clb_instance.this.clb_vips[0]
}

output "network_type" {
  description = "网络类型"
  value       = tencentcloud_clb_instance.this.network_type
}

