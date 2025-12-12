#! /bin/bash

# echo '

# ' | deck gateway apply -

echo '
_format_version: "3.0"
plugins:
  - name: rate-limiting
    config:
      minute: 5
      policy: local
' | deck gateway apply -

echo '
_format_version: "3.0"
plugins:
  - name: key-auth
    config:
      key_names:
      - apikey
' | deck gateway apply -

echo '
_format_version: "3.0"
plugins:
  - name: proxy-cache
    config:
      request_method:
      - GET
      response_code:
      - 200
      content_type:
      - application/json
      cache_ttl: 30
      strategy: memory
' | deck gateway apply -

echo '
_format_version: "3.0"
plugins:
  - name: file-log
    config:
      path: "/tmp/file.log"
' | deck gateway apply -

echo '
_format_version: "3.0"
plugins:
  - name: correlation-id
    config:
      header_name: Kong-Request-ID
      generator: uuid#counter
      echo_downstream: false
' | deck gateway apply -

echo '
_format_version: "3.0"
plugins:
  - name: prometheus
    config:
      per_consumer: true
      ai_metrics: true
      bandwidth_metrics: true
      latency_metrics: true
      per_consumer: true
      status_code_metrics: true
      upstream_health_metrics: true
      wasm_metrics: true
' | deck gateway apply -

# echo '
# _format_version: "3.0"
# plugins:
#   - name: openid-connect
#     config:
#       issuer: ${{ env "DECK_ISSUER" }}
#       client_id:
#       - ${{ env "DECK_CLIENT_ID" }}
#       client_secret:
#       - ${{ env "DECK_CLIENT_SECRET" }}
#       client_auth:
#       - client_secret_post
#       auth_methods:
#       - authorization_code
#       - session
#       response_mode: form_post
#       preserve_query_args: true
#       login_action: redirect
#       login_tokens:

# ' | deck gateway apply -

# echo '
# _format_version: "3.0"
# plugins:
#   - name: mocking
#     route: routeName|Id
#     config:
#       api_specification: |
#         openapi: 3.0.2
#         servers:
#           - url: /v3
#         info:
#           description: |-
#             This is a sample Pet Store Server based on the OpenAPI 3.0 specification.  You can find out more about
#             Swagger at [http://swagger.io](http://swagger.io). In the third iteration of the pet store, we've switched to the design first approach!
#             You can now help us improve the API whether it's by making changes to the definition itself or to the code.
#             That way, with time, we can improve the API in general, and expose some of the new features in OAS3.
#             Some useful links:
#             - [The Pet Store repository](https://github.com/swagger-api/swagger-petstore)
#             - [The source API definition for the Pet Store](https://github.com/swagger-api/swagger-petstore/blob/master/src/main/resources/openapi.yaml)
#           version: 1.0.20-SNAPSHOT
#           title: Swagger Petstore - OpenAPI 3.0
#           termsOfService: 'http://swagger.io/terms/'
#           contact:
#             email: apiteam@swagger.io
#           license:
#             name: Apache 2.0
#             url: 'http://www.apache.org/licenses/LICENSE-2.0.html'
#         tags:
#           - name: pet
#             description: Everything about your Pets
#             externalDocs:
#               description: Find out more
#               url: 'http://swagger.io'
#           - name: store
#             description: Access to Petstore orders
#             externalDocs:
#               description: Find out more about our store
#               url: 'http://swagger.io'
#           - name: user
#             description: Operations about user
#         paths:
#           /pet:
#             post:
#               tags:
#                 - pet
#               summary: Add a new pet to the store
#               description: Add a new pet to the store
#               operationId: addPet
#               responses:
#                 '200':
#                   description: Successful operation
#                   content:
#                     application/xml:
#                       schema:
#                         $ref: '#/components/schemas/Pet'
#                     application/json:
#                       schema:
#                         $ref: '#/components/schemas/Pet'
#                 '405':
#                   description: Invalid input
#               security:
#                 - petstore_auth:
#                     - 'write:pets'
#                     - 'read:pets'
#               requestBody:
#                 description: Create a new pet in the store
#                 required: true
#                 content:
#                   application/json:
#                     schema:
#                       $ref: '#/components/schemas/Pet'
#                   application/xml:
#                     schema:
#                       $ref: '#/components/schemas/Pet'
#                   application/x-www-form-urlencoded:
#                     schema:
#                       $ref: '#/components/schemas/Pet'
#             put:
#               tags:
#                 - pet
#               summary: Update an existing pet
#               description: Update an existing pet by Id
#               operationId: updatePet
#               responses:
#                 '200':
#                   description: Successful operation
#                   content:
#                     application/xml:
#                       schema:
#                         $ref: '#/components/schemas/Pet'
#                     application/json:
#                       schema:
#                         $ref: '#/components/schemas/Pet'
#                 '400':
#                   description: Invalid ID supplied
#                 '404':
#                   description: Pet not found
#                 '405':
#                   description: Validation exception
#               security:
#                 - petstore_auth:
#                     - 'write:pets'
#                     - 'read:pets'
#               requestBody:
#                 description: Update an existent pet in the store
#                 required: true
#                 content:
#                   application/json:
#                     schema:
#                       $ref: '#/components/schemas/Pet'
#                   application/xml:
#                     schema:
#                       $ref: '#/components/schemas/Pet'
#                   application/x-www-form-urlencoded:
#                     schema:
#                       $ref: '#/components/schemas/Pet'

# ' | deck gateway apply -
