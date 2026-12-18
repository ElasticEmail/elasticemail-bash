#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=contactsByEmailDelete

email="johnsmith@domain.com"

./ElasticEmail --host "$host" "$apiMethod" email="$email" "$apiKeyHeader"
