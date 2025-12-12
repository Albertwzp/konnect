resource "konnect_gateway_service" "key_auth" {
  host     = "httpbin.konghq.com"
  name     = "key-auth-service"
  protocol = "http"
  port     = 80
  path     = "/anything"

  control_plane_id = konnect_gateway_control_plane.my_cp.id
}

resource "konnect_gateway_route" "key_auth" {
  name  = "key-auth-route"
  paths = ["/anything"]

  control_plane_id = konnect_gateway_control_plane.my_cp.id
}

resource "konnect_gateway_plugin_key_auth" "my_key_auth" {
  enabled = true

  config = {
    key_names    = ["apikey"]
    key_in_query = false
  }
  tags = []

  control_plane_id = konnect_gateway_control_plane.my_cp.id
  service = {
    id = konnect_gateway_service.key_auth.id
  }
}
resource "konnect_gateway_consumer" "alex" {
  username         = "alex"
  custom_id        = "alex"
  control_plane_id = konnect_gateway_control_plane.my_cp.id

}
resource "konnect_gateway_key_auth" "my_gatewaykeyauth" {
  consumer_id      = konnect_gateway_consumer.alex.id
  control_plane_id = konnect_gateway_control_plane.my_cp.id
  # created_at       = 5
  # id               = "my_id"
  key = "hello_world"
  tags = [

  ]
  # ttl = 5
}