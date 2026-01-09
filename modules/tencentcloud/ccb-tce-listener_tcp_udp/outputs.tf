# Outputs
# 输出值

output "clb_id" {
  description = "The ID of the CLB instance (for backend attachment)"
  value       = var.clb_id
}

output "listener_id" {
  description = "The ID of the CLB listener"
  value       = tencentcloud_clb_listener.this.listener_id
}

output "listener_name" {
  description = "The name of the CLB listener"
  value       = tencentcloud_clb_listener.this.listener_name
}

output "protocol" {
  description = "The protocol of the listener (TCP, UDP, or TCP_SSL)"
  value       = tencentcloud_clb_listener.this.protocol
}

output "port" {
  description = "The port of the listener"
  value       = tencentcloud_clb_listener.this.port
}

output "scheduler" {
  description = "The scheduling method"
  value       = tencentcloud_clb_listener.this.scheduler
}

output "health_check_switch" {
  description = "Health check status"
  value       = tencentcloud_clb_listener.this.health_check_switch
}

output "health_check_type" {
  description = "Health check protocol type"
  value       = tencentcloud_clb_listener.this.health_check_type
}

output "target_type" {
  description = "Backend target type (NODE or TARGETGROUP)"
  value       = tencentcloud_clb_listener.this.target_type
}

output "attachment_created" {
  description = "Whether backend attachment was created (true if backend_instance_ids provided)"
  value       = length(var.backend_instance_ids) > 0
}

output "backend_count" {
  description = "Number of backend instances attached"
  value       = length(var.backend_instance_ids)
}

