data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "express_route_circuit" {
  source   = "Azure/avm-res-network-expressroutecircuit/azurerm"
  version  = "0.3.3"
  for_each = var.express_route_circuits

  name                                 = local.express_route_circuits_names[each.key]
  location                             = var.location
  resource_group_name                  = var.resource_group_name
  tags                                 = local.express_route_circuits_tags[each.key]
  enable_telemetry                     = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  sku                                  = each.value.sku
  authorization_key                    = each.value.authorization_key
  vnet_gw_connections                  = each.value.vnet_gw_connections
  bandwidth_in_mbps                    = each.value.bandwidth_in_mbps
  circuit_connections                  = each.value.circuit_connections
  exr_circuit_tags                     = each.value.exr_circuit_tags
  lock                                 = each.value.lock
  peering_location                     = each.value.peering_location
  allow_classic_operations             = each.value.allow_classic_operations
  bandwidth_in_gbps                    = each.value.bandwidth_in_gbps
  diagnostic_settings                  = each.value.diagnostic_settings
  role_assignments                     = each.value.role_assignments
  service_provider_name                = each.value.service_provider_name
  er_gw_connections                    = each.value.er_gw_connections
  express_route_circuit_authorizations = each.value.express_route_circuit_authorizations
  express_route_port_resource_id       = each.value.express_route_port_resource_id
  peerings                             = each.value.peerings
}
