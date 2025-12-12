# Event Gateway
## [Start](https://developer.konghq.com/event-gateway/get-started/) the Kong Event Gateway.

prerequisite:
1. Set up kafkactl
```
yum install -y https://github.com/deviceinsight/kafkactl/releases/download/v5.16.0/kafkactl_5.16.0_linux_amd64.rpm

cat <<EOF > kafkactl.yaml
contexts:
  direct:
    brokers:
      - localhost:9095
      - localhost:9096
      - localhost:9094
  vc:
    brokers:
      - localhost:19092
EOF
```
2. Start Kafka cluster from [docker-compose](../docker-compose.yaml)
```
docker compose up -d
```
3. Set up the Konnect
```
export KONNECT_TOKEN=<your_konnect_token>
```

Install Kong Event Gateway & add to Konnect
```
curl -Ls https://get.konghq.com/event-gateway/quickstart | bash -s -- -k $KONNECT_TOKEN
#curl -Ls https://get.konghq.com/event-gateway |sed  's/--fail-with-body//g' | bash -s -- -k $KONNECT_TOKEN -N kafka_event_gateway
#export EVENT_GATEWAY_ID=your-gateway-id
```
run `start.sh` in any machine
