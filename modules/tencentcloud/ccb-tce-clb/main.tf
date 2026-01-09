resource "tencentcloud_clb_instance" "this" {
  # --- L1 & L2 ---
  vpc_id           = var.vpc_id
  subnet_id        = var.subnet_id
  clb_name         = var.clb_name
  network_type     = var.network_type
  security_groups  = var.security_groups
  
  
  # 仅当指定了 master_zone_id 时才传参 (使用 dynamic block 或 null 处理)
  master_zone_id   = var.master_zone_id

  # --- L3 (Compliance) ---
  project_id       = var.project_id

  # 仅当 OPEN 时生效，但传入也不影响 INTERNAL (TCE API通常忽略)
  internet_charge_type        = var.internet_charge_type
  internet_bandwidth_max_out  = var.internet_bandwidth_max_out

  tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-clb"
    "Type"      = var.network_type
  }
}

