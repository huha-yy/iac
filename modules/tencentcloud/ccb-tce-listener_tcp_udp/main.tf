# CCB Tencent Cloud CLB Listener Module (TCP/UDP)
# 腾讯云负载均衡监听器模块（四层协议）

resource "tencentcloud_clb_listener" "this" {
  # L1 Parameters - Required
  clb_id        = var.clb_id
  listener_name = var.listener_name
  protocol      = var.protocol
  port          = var.port

  # L2 Parameters - Certificate (TCP_SSL only, must be set when protocol is TCP_SSL)
  certificate_id       = var.protocol == "TCP_SSL" ? var.certificate_id : null
  certificate_ssl_mode = var.protocol == "TCP_SSL" ? var.certificate_ssl_mode : null
  certificate_ca_id    = var.protocol == "TCP_SSL" && var.certificate_ssl_mode == "MUTUAL" ? var.certificate_ca_id : null

  # L2 Parameters - Scheduling
  scheduler           = var.protocol == "TCP_SSL" ? var.scheduler : var.scheduler
  session_expire_time = var.protocol != "TCP_SSL" ? var.session_expire_time : null
  target_type         = var.target_type

  # L3 Parameters - Health Check
  health_check_switch        = var.health_check_switch
  health_check_type          = var.health_check_type
  health_check_interval_time = var.health_check_interval_time
  health_check_time_out      = var.health_check_time_out
  health_check_health_num    = var.health_check_health_num
  health_check_unhealth_num  = var.health_check_unhealth_num
  health_check_port          = var.health_check_port

  # Health Check - TCP/HTTP specific
  health_check_http_code    = var.health_check_http_code
  health_check_http_domain  = var.health_check_http_domain
  health_check_http_method  = var.health_check_http_method
  health_check_http_path    = var.health_check_http_path
  health_check_http_version = var.health_check_http_version

  # Health Check - CUSTOM specific
  health_check_context_type = var.health_check_context_type
  health_check_send_context = var.health_check_send_context
  health_check_recv_context = var.health_check_recv_context
}

# =============================================================================
# OPTIONAL: Backend Attachment (可选的后端绑定)
# =============================================================================
# This is an OPTIONAL convenience feature. If backend_instance_ids is empty,
# no attachment will be created. Users can still manually create 
# tencentcloud_clb_attachment resources if they prefer more control.
#
# 这是一个可选的便利功能。如果 backend_instance_ids 为空，则不会创建绑定。
# 用户仍然可以手动创建 tencentcloud_clb_attachment 资源以获得更多控制。
#
# Design Notes:
# - count = 1 if backend_instance_ids is not empty, 0 otherwise
# - dynamic "targets" block iterates over backend_instance_ids
# - NO rule_id needed for L4 listeners (TCP/UDP/TCP_SSL)
# - All targets use the same backend_port and weight=10
# =============================================================================

resource "tencentcloud_clb_attachment" "this" {
  count = length(var.backend_instance_ids) > 0 ? 1 : 0

  clb_id      = var.clb_id
  listener_id = tencentcloud_clb_listener.this.listener_id
  # NO rule_id for L4 listeners ✅

  dynamic "targets" {
    for_each = var.backend_instance_ids
    content {
      instance_id = targets.value
      port        = var.backend_port
      weight      = 10 # Default weight
    }
  }
}

