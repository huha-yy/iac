resource "tencentcloud_subnet" "this" {
  # --- L1 (AI Controlled) ---
  vpc_id            = var.vpc_id
  name              = var.subnet_name
  cidr_block        = var.cidr_block
  availability_zone = var.availability_zone
  
  # --- L2 (AI Controlled with Default) ---
  route_table_id = var.route_table_id != "" ? var.route_table_id : null

  # --- L3 (Fixed Compliance) ---
  is_multicast = var.is_multicast

  # --- Hardcoded Tags (强制标签) ---
  tags = {
    "CreatedBy" = "CloudJi-Agentic-Infra"
    "Module"    = "ccb-tce-subnet"
  }
}