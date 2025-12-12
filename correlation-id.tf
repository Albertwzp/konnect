resource "konnect_gateway_plugin_correlation_id" "my_correlation_id" {
  enabled = true

  config = {
    header_name     = "Kong-Request-ID"
    generator       = "uuid#counter"
    echo_downstream = false
  }
  tags = []

  control_plane_id = konnect_gateway_control_plane.my_cp.id
  route = {
    id = konnect_gateway_route.hello.id
  }
}
