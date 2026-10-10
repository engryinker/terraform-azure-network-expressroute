output "express_route_circuits" {
  description = "Map (same keys as var.express_route_circuits) of every output from each ExpressRoute circuits created -- see upstream module docs for the full shape."
  value       = module.express_route_circuit
}
