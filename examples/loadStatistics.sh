#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-ElasticEmail-ApiKey
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=statisticsGet

fromDate="2026-11-01T00:00:00"
toDate="2026-11-30T00:00:00" # optional

if ! response=$(./ElasticEmail -sS --fail-with-body --host "$host" "$apiMethod" from="$fromDate" to="$toDate" "$apiKeyHeader"); then
    echo "Loading statistics failed: $response" >&2
    exit 1
fi

echo "Statistics from 2026-11-01 to 2026-11-30"
jq -r '"Recipients: \(.Recipients)", "Delivered: \(.Delivered)", "Opened: \(.Opened)", "Clicked: \(.Clicked)", "Bounced: \(.Bounced)", "Unsubscribed: \(.Unsubscribed)"' <<<"$response"
