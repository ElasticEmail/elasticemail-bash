#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=campaignsByCampaignnameDelete

campaignName="test name 3[]??[]Special_characters!@#$%^&*()222"

campaignNameEncoded=$(jq -rn --arg v "$campaignName" '$v|@uri')

./ElasticEmail --host "$host" "$apiMethod" campaignName="$campaignNameEncoded" "$apiKeyHeader"
