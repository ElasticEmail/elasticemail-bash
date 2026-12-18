#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=campaignsPost

json='{
    "Name": "my new campaign2",
    "Status": "Draft",
    "Recipients": {
        "ListNames": ["my list name"]
    },
    "Content": [{
            "From": "myemail@domain.com",
            "ReplyTo": "myemail@domain.com",
            "TemplateName": "hello_template",
            "Subject": "Hello"
        }]
    }'

echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader"
