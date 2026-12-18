#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

# README:BEGIN quickstart
apiMethod=emailsTransactionalPost

json='{
        "Recipients": {
            "To": ["johnsmith@domain.com"]
        },
        "Content": {
            "Body": [
                {
                    "ContentType": "Html",
                    "Charset": "utf-8",
                    "Content": "<strong>Mail content.<strong>"
                },
                {
                    "ContentType": "PlainText",
                    "Charset": "utf-8",
                    "Content": "Mail content."
                }
            ],
            "From": "myemail@domain.com",
            "Subject": "Example transactional email"
        }
    }'

# One new key per send; reuse it only to retry this same send with the same body.
idempotencyKey=$(uuidgen | tr '[:upper:]' '[:lower:]')

if ! response=$(echo "$json" | ./ElasticEmail -sS --fail-with-body --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader" "Idempotency-Key:$idempotencyKey"); then
    echo "Send failed: $(jq -r '"\(.status) \(.code)"' <<<"$response" 2>/dev/null || echo "$response")" >&2
    exit 1
fi

echo "Email sent. TransactionID: $(jq -r .data.TransactionId <<<"$response")"
echo "Idempotency-Key: $idempotencyKey"
# README:END quickstart
