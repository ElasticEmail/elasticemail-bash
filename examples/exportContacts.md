# Export Contacts

This guide will walk you through the process of exporting selected contacts to downloadable file using the Bash library. 

*Required Access Level: Export*

Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/contacts/export-contacts

## What's a contact?
When using Elastic Email, you send emails to contacts – recipients who receive your emails. Contacts can be grouped by created segments or lists.

## Preparation
It's a Bash script so it's a program to be run by Unix shell. On linux (eg. Ubuntu) there's no need to install anything additional except `jq`, which this example uses to build the JSON body. 

Create a new file eg. `script.sh`

Download the lib from ElasticEmail repository https://github.com/ElasticEmail/elasticemail-bash and make sure the script has executable rights
```
$ chmod u+x ElasticEmail
```

## Let's dig into the code

Put the below code to your file.

In the first line indicate that it's a bash script:

```bash
#!/bin/bash
```

Variable for host value:

```bash
host=https://api.elasticemail.com
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level). The script stops with an error if the variable is not set:

```bash
apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"
```

and create header variables for api key:
```bash
apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey
```

Define a method that will be used:
```
apiMethod=contactsExportPost
```

Specify options:
- fileFormat - specify format in which file should be created, options are: "Csv" "Xml" "Json".
- emails - select contacts to export by providing array of emails (up to 1000), sent in the request body
- fileName - you can specify file name of your choice

Other options:
- compressionFormat - "None" "Zip"

To export contacts by a rule (eg. `Status = Engaged`) instead, use `contactsExportByRulePost`.


```bash
fileName="exported.csv"
fileFormat="Csv"
compressionFormat="Zip"
```

Define emails to be exported:

```bash
emails=("johnsmith@domain.com" "johndoe@domain.com")
```

Let's put them in the JSON body the API expects, `{"Emails": [...]}`. `jq` builds it:

```bash
json=$(jq -n '{Emails: $ARGS.positional}' --args "${emails[@]}")
```

And finally, you can use the lib to make an api call:

```bash
echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader" fileFormat="$fileFormat" fileName="$fileName" compressionFormat="$compressionFormat"
```

## The whole code to copy and paste:

```bash
#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=contactsExportPost

fileName="exported.csv"
fileFormat="Csv"
compressionFormat="Zip"

emails=("johnsmith@domain.com" "johndoe@domain.com")

json=$(jq -n '{Emails: $ARGS.positional}' --args "${emails[@]}")

echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" - "$apiKeyHeader" fileFormat="$fileFormat" fileName="$fileName" compressionFormat="$compressionFormat"
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
bash script.sh
```
