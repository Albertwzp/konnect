resource "konnect_gateway_plugin_file_log" "my_file_log" {
  enabled = true

  config = {
    path = "/tmp/file.log"
  }
  tags = []

  control_plane_id = konnect_gateway_control_plane.my_cp.id
  route = {
    id = konnect_gateway_route.hello.id
  }
}
