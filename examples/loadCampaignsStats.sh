#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=statisticsCampaignsGet

limit=20
offset=0

./ElasticEmail --host "$host" "$apiMethod" limit="${limit}"  offset="${offset}" "$apiKeyHeader"
