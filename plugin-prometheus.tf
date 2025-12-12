resource "konnect_gateway_plugin_prometheus" "my_prometheus" {
  enabled = true

  config = {
    ai_metrics              = true
    bandwidth_metrics       = true
    latency_metrics         = true
    per_consumer            = true
    status_code_metrics     = true
    upstream_health_metrics = true
    wasm_metrics            = true
  }
  tags = []

  control_plane_id = konnect_gateway_control_plane.my_cp.id
  service = {
    id = konnect_gateway_service.httpbin.id
  }
  route = {
    id = konnect_gateway_route.hello.id
  }
  consumer = {
    id = konnect_gateway_consumer.alice.id
  }
}

