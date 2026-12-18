#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=templatesPost

json='{
    "Name": "My new template",
    "Subject": "Default subject",
    "Body": [{
        "ContentType": "HTML",
        "Charset": "utf-8",
        "Content": "My template"
    }],
    "TemplateScope": "Personal"
}'

echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader"
