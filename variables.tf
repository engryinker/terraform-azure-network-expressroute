variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call."
  type        = string
}

variable "tags" {
  description = "Default tags applied to every resource created by this module call (e.g. the output of terraform-azure-tags). Overridden per-resource by that resource's own `tags` attribute, if set."
  type        = map(string)
  default     = {}
}

variable "enable_telemetry" {
  description = "Default AVM telemetry opt-in/out applied to every resource created by this module call. See https://aka.ms/avm/telemetry. Overridden per-resource by that resource's own `enable_telemetry` attribute, if set."
  type        = bool
  default     = true
}

variable "express_route_circuits" {
  description = "Map of ExpressRoute circuits to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-network-expressroutecircuit/azurerm v0.3.3 (https://registry.terraform.io/modules/Azure/avm-res-network-expressroutecircuit/azurerm/0.3.3) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    name                                 = string
    tags                                 = optional(map(string))
    enable_telemetry                     = optional(bool)
    sku                                  = any
    authorization_key                    = optional(string, null)
    vnet_gw_connections                  = optional(any, null)
    bandwidth_in_mbps                    = optional(number, null)
    circuit_connections                  = optional(any, null)
    exr_circuit_tags                     = optional(map(string), null)
    lock                                 = optional(any, null)
    peering_location                     = optional(string, null)
    allow_classic_operations             = optional(bool, false)
    bandwidth_in_gbps                    = optional(number, null)
    diagnostic_settings                  = optional(any, null)
    role_assignments                     = optional(any, null)
    service_provider_name                = optional(string, null)
    er_gw_connections                    = optional(any, null)
    express_route_circuit_authorizations = optional(any, null)
    express_route_port_resource_id       = optional(string, null)
    peerings                             = optional(any, null)
  }))
  default = {}
}
