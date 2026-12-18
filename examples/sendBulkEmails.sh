#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=emailsPost

json='{
        "Recipients": [
            {
                "Email": "johnsmith@domain.com",
                "Fields": [
                    { "Name": "name", "Value": "John" }
                ]
            }
        ],
        "Content": {
            "Body": [
                {
                    "ContentType": "Html",
                    "Charset": "utf-8",
                    "Content": "<strong>Hi {name}!<strong>"
                },
                {
                    "ContentType": "PlainText",
                    "Charset": "utf-8",
                    "Content": "Hi {name}!"
                }
            ],
            "From": "myemail@domain.com",
            "Subject": "Example transactional email"
        }
    }'

# One new key per send; reuse it only to retry this same send with the same body.
idempotencyKey=$(uuidgen | tr '[:upper:]' '[:lower:]')

response=$(echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader" "Idempotency-Key:$idempotencyKey")

echo "$response"
echo "TransactionID: $(jq -r .data.TransactionId <<<"$response")  Idempotency-Key: $idempotencyKey"
