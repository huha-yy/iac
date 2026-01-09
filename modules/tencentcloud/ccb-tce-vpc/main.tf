resource "tencentcloud_vpc" "this" {
  # --- L1 (AI Controlled) ---
  name       = var.vpc_name
  cidr_block = var.cidr_block

  # --- L2 (AI Controlled with Default) ---
  tags = merge(
    var.tags,
    {
      "CreatedBy" = "CloudJi-Agentic-Infra"
      "Module"    = "ccb-tce-vpc"
    }
  )

  # --- L3 (Fixed Compliance) ---
  dns_servers  = var.dns_servers
  is_multicast = var.is_multicast
}