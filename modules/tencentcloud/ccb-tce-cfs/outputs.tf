# modules/ccb-tce-cfs/outputs.tf

output "id" {
  description = "文件系统 ID (用于权限组规则、挂载点管理等)"
  value       = tencentcloud_cfs_file_system.this.id
}

output "fs_ip" {
  description = "文件系统挂载 IP (用于客户端挂载)"
  value       = tencentcloud_cfs_file_system.this.mount_ip
}
