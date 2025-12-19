locals {
  resource_group_name = "rg-${var.product}-${var.environment}"

  tags = {
    "Owner" = var.owner
  }
}