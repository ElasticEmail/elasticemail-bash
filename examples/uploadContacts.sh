#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=contactsImportPost

# The CSV is sent as the raw request body. The lib passes every argument
# placed before the method name straight to curl, so --data-binary does the upload.
file="contacts.csv"

encodingName="utf-8"

listName="a2"

listNameEncoded=$(jq -rn --arg v "$listName" '$v|@uri')

./ElasticEmail --host "$host" --data-binary "@$file" "$apiMethod" listName="$listNameEncoded" encodingName="$encodingName" "Content-Disposition:attachment; filename=$file" "$apiKeyHeader"
