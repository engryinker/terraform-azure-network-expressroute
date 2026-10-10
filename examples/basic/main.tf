terraform {
  required_version = ">= 1.7.0"
}

module "network-expressroute" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"
  tags = {
    environment = "dev"
  }

  express_route_circuits = {} # see README Inputs table / upstream module docs for the per-entry schema
}
