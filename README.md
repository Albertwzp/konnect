# Konnect

## Applications
### [Advanced Analytics]
### [Dev Portal](https://developer.konghq.com/guides/konnect/dev-portal/get-started/)

### [Catalog](https://developer.konghq.com/catalog/apis/)
#### [Catalog integrations](https://developer.konghq.com/catalog/integrations/)

## Connectivity
### API Gateway
[start](https://developer.konghq.com/gateway/get-started/) the API Gateway with Kong Gateway.
> Install Kong Gateway & add to Konnect
```
curl -Ls https://get.konghq.com/quickstart | bash -s -- -k $KONNECT_TOKEN   #konnect
curl -Ls https://get.konghq.com/quickstart | bash -s -- -e $KONG_LICENSE_DATA   #on-prem
```

#### Kong Plugins
you should search for more [plugins][3], here examples like:
##### [key-auth](https://developer.konghq.com/how-to/enable-key-authentication-on-a-service-with-kong-gateway/)
##### [rate-limiting](https://developer.konghq.com/how-to/configure-rate-limiting-on-a-service-with-kong-gateway/)



### AI Gateway

### Service Mesh

## [Konnect and Dev Portal audit logs](https://developer.konghq.com/konnect-platform/audit-logs/)

### [Collect Konnect audit logs](https://developer.konghq.com/how-to/collect-audit-logs/)
prerequisite:
1. Konnect token & Gateway setup
2. SIEM provider eg. Sumologic
run shell script `log.sh` to configure the audit log destination and enable audit log webhook.
navigate to [log search](https://service.sumologic.com/log-search) to verfiy.

[1]: https://developer.konghq.com/gateway/entities/
[2]: abc
[3]: https://developer.konghq.com/plugins/