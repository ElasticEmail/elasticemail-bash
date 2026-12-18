#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=templatesByTemplatenameDelete

templateName="test name 3[]??[]Special_characters!@#$%^&*()222"

templateNameEncoded=$(jq -rn --arg v "$templateName" '$v|@uri')

./ElasticEmail --host "$host" "$apiMethod" templateName="$templateNameEncoded" "$apiKeyHeader"
