# terraform-azure-network-expressroute

Org-standard Terraform wrapper for: **ExpressRoute circuits**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "network-expressroute" {
  source = "git::https://github.com/engryinker/terraform-azure-network-expressroute.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  express_route_circuits = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `express_route_circuits` (ExpressRoute circuits)

Wraps [Azure/avm-res-network-expressroutecircuit/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-expressroutecircuit/azurerm/0.3.3) v0.3.3.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `sku` | `any` | yes |  |
| `authorization_key` | `string` | no |  |
| `vnet_gw_connections` | `any` | no |  |
| `bandwidth_in_mbps` | `number` | no |  |
| `circuit_connections` | `any` | no |  |
| `exr_circuit_tags` | `map(string)` | no |  |
| `lock` | `any` | no |  |
| `peering_location` | `string` | no |  |
| `allow_classic_operations` | `bool` | no |  |
| `bandwidth_in_gbps` | `number` | no |  |
| `diagnostic_settings` | `any` | no |  |
| `role_assignments` | `any` | no |  |
| `service_provider_name` | `string` | no |  |
| `er_gw_connections` | `any` | no |  |
| `express_route_circuit_authorizations` | `any` | no |  |
| `express_route_port_resource_id` | `string` | no |  |
| `peerings` | `any` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `express_route_circuits` -- map (same keys as the input) of every output from each created ExpressRoute circuits.
