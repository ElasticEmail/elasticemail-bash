#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=contactsPost

listname="New list"

json=$(jq -n --arg listname "$listname" '{
        Contacts: [{
            Email: "johnsmith@domain.com",
            FirstName: "John",
            LastName: "Smith"
        }],
        ListNames: [$listname]
    }')

echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader"
