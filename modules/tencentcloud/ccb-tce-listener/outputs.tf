# CCB Tencent Cloud CLB Listener Module Outputs
# 腾讯云负载均衡监听器模块输出值

# Common Outputs (for both L4 and L7)
output "clb_id" {
  description = "The ID of the CLB instance"
  value       = var.clb_id
}

output "listener_id" {
  description = "The ID of the CLB listener"
  value       = local.is_l4_protocol ? tencentcloud_clb_listener.l4_listener[0].listener_id : tencentcloud_clb_listener.l7_listener[0].listener_id
}

output "listener_name" {
  description = "The name of the CLB listener"
  value       = local.is_l4_protocol ? tencentcloud_clb_listener.l4_listener[0].listener_name : tencentcloud_clb_listener.l7_listener[0].listener_name
}

output "protocol" {
  description = "The protocol of the listener (TCP, UDP, TCP_SSL, HTTP, or HTTPS)"
  value       = var.protocol
}

output "port" {
  description = "The port of the listener"
  value       = local.is_l4_protocol ? tencentcloud_clb_listener.l4_listener[0].port : tencentcloud_clb_listener.l7_listener[0].port
}

output "scheduler" {
  description = "The scheduling method"
  value       = var.scheduler
}

output "health_check_switch" {
  description = "Health check status"
  value       = var.health_check_switch
}

# L4 Specific Outputs
output "target_type" {
  description = "Backend target type (NODE or TARGETGROUP)"
  value       = var.target_type
}

output "l4_attachment_created" {
  description = "Whether L4 backend attachment was created (true if backend_instance_ids provided)"
  value       = local.is_l4_protocol ? length(var.backend_instance_ids) > 0 : false
}

output "l4_backend_count" {
  description = "Number of L4 backend instances attached"
  value       = local.is_l4_protocol ? length(var.backend_instance_ids) : 0
}

# L7 Specific Outputs
output "rule_ids" {
  description = "List of all listener rule IDs (L7 only)"
  value       = local.is_l7_protocol ? [for rule in tencentcloud_clb_listener_rule.l7_rules : rule.rule_id] : []
}

output "rules_info" {
  description = "Detailed information about all forwarding rules (L7 only)"
  value = local.is_l7_protocol ? [
    for idx, rule in tencentcloud_clb_listener_rule.l7_rules : {
      rule_id       = rule.rule_id
      domain        = rule.domain
      url           = rule.url
      scheduler     = rule.scheduler
      backend_count = length(var.rules[idx].backend_ids)
    }
  ] : []
}

output "l7_attachment_created" {
  description = "Whether L7 backend attachment was created (true if any rule has backend_ids)"
  value       = local.is_l7_protocol ? anytrue([for rule in var.rules : length(rule.backend_ids) > 0]) : false
}

output "l7_total_backend_count" {
  description = "Total number of L7 backend instances attached across all rules"
  value       = local.is_l7_protocol ? sum([for rule in var.rules : length(rule.backend_ids)]) : 0
}

# Combined Outputs
output "attachment_created" {
  description = "Whether any backend attachment was created (L4 or L7)"
  value       = local.has_backends
}

output "total_backend_count" {
  description = "Total number of backend instances attached (L4 or L7)"
  value       = local.is_l4_protocol ? length(var.backend_instance_ids) : sum([for rule in var.rules : length(rule.backend_ids)])
}
