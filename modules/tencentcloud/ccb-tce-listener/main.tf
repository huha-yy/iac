# CCB Tencent Cloud CLB Listener Module
# 腾讯云负载均衡监听器模块
# 支持四层协议 (TCP/UDP/TCP_SSL) 和七层协议 (HTTP/HTTPS)

locals {
  # Determine if the protocol is Layer 4 (TCP/UDP/TCP_SSL) or Layer 7 (HTTP/HTTPS)
  is_l4_protocol = contains(["TCP", "UDP", "TCP_SSL"], var.protocol)
  is_l7_protocol = contains(["HTTP", "HTTPS"], var.protocol)
  
  # For L4 protocols, use backend_instance_ids; for L7, use rules
  has_backends = local.is_l4_protocol ? length(var.backend_instance_ids) > 0 : anytrue([for rule in var.rules : length(rule.backend_ids) > 0])
}

# =============================================================================
# LAYER 4 LISTENER (TCP/UDP/TCP_SSL)
# =============================================================================
resource "tencentcloud_clb_listener" "l4_listener" {
  count = local.is_l4_protocol ? 1 : 0

  # L1 Parameters - Required
  clb_id        = var.clb_id
  listener_name = var.listener_name
  protocol      = var.protocol
  port          = var.port

  # L2 Parameters - Certificate (TCP_SSL only)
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

  # Health Check - HTTP specific (when health_check_type=HTTP)
  health_check_http_code    = var.health_check_http_code
  health_check_http_domain  = var.health_check_http_domain
  health_check_http_method  = var.health_check_http_method
  health_check_http_path    = var.health_check_http_path
  health_check_http_version = var.health_check_http_version

  # Health Check - CUSTOM specific (when health_check_type=CUSTOM)
  health_check_context_type = var.health_check_context_type
  health_check_send_context = var.health_check_send_context
  health_check_recv_context = var.health_check_recv_context
}

# L4 Backend Attachment
resource "tencentcloud_clb_attachment" "l4_attachment" {
  count = local.is_l4_protocol && length(var.backend_instance_ids) > 0 ? 1 : 0

  clb_id      = var.clb_id
  listener_id = tencentcloud_clb_listener.l4_listener[0].listener_id
  # NO rule_id for L4 listeners

  dynamic "targets" {
    for_each = var.backend_instance_ids
    content {
      instance_id = targets.value
      port        = var.backend_port
      weight      = 10 # Default weight
    }
  }
}

# =============================================================================
# LAYER 7 LISTENER (HTTP/HTTPS)
# =============================================================================
resource "tencentcloud_clb_listener" "l7_listener" {
  count = local.is_l7_protocol ? 1 : 0

  # L1 Parameters - Required
  clb_id        = var.clb_id
  listener_name = var.listener_name
  protocol      = var.protocol
  port          = var.port

  # L2 Parameters - Certificate (HTTPS only)
  certificate_id       = var.protocol == "HTTPS" ? var.certificate_id : null
  certificate_ssl_mode = var.protocol == "HTTPS" ? var.certificate_ssl_mode : null
  certificate_ca_id    = var.protocol == "HTTPS" && var.certificate_ssl_mode == "MUTUAL" ? var.certificate_ca_id : null
  sni_switch           = var.protocol == "HTTPS" ? var.sni_switch : null

  # L2 Parameters - Scheduling
  scheduler           = var.scheduler
  session_expire_time = var.session_expire_time
  target_type         = var.target_type

  # L3 Parameters - Health Check (configured in listener_rule for HTTP/HTTPS)
  # Health check is configured per rule, not on listener level
}

# L7 Listener Rules
resource "tencentcloud_clb_listener_rule" "l7_rules" {
  count = local.is_l7_protocol ? length(var.rules) : 0

  # L1 Parameters - Required
  clb_id      = var.clb_id
  listener_id = tencentcloud_clb_listener.l7_listener[0].listener_id
  domain      = var.rules[count.index].domain
  url         = var.rules[count.index].url

  # L2 Parameters - Certificate (inherit from listener)
  certificate_id       = var.certificate_id
  certificate_ssl_mode = var.certificate_ssl_mode
  certificate_ca_id    = var.certificate_ca_id

  # L2 Parameters - Scheduling (inherit from listener)
  scheduler           = var.scheduler
  session_expire_time = var.session_expire_time
  target_type         = var.target_type

  # L2 Parameters - Advanced
  forward_type = var.forward_type
  http2_switch = var.http2_switch

  # L3 Parameters - Health Check
  health_check_switch        = var.health_check_switch
  health_check_interval_time = var.health_check_interval_time
  health_check_health_num    = var.health_check_health_num
  health_check_unhealth_num  = var.health_check_unhealth_num
  health_check_http_code     = var.health_check_http_code
  health_check_http_path     = var.health_check_http_path
  health_check_http_domain   = var.health_check_http_domain
  health_check_http_method   = var.health_check_http_method
}

# L7 Backend Attachments
resource "tencentcloud_clb_attachment" "l7_attachments" {
  count = local.is_l7_protocol ? length([for idx, rule in var.rules : idx if length(rule.backend_ids) > 0]) : 0

  clb_id      = var.clb_id
  listener_id = tencentcloud_clb_listener.l7_listener[0].listener_id
  rule_id     = tencentcloud_clb_listener_rule.l7_rules[[for idx, rule in var.rules : idx if length(rule.backend_ids) > 0][count.index]].rule_id

  dynamic "targets" {
    for_each = var.rules[[for idx, rule in var.rules : idx if length(rule.backend_ids) > 0][count.index]].backend_ids
    content {
      instance_id = targets.value
      port        = var.rules[[for idx, rule in var.rules : idx if length(rule.backend_ids) > 0][count.index]].backend_port
      weight      = 10 # Default weight
    }
  }
}
