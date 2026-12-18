# Load Statistics

This guide will walk you through steps of loading basic delivery statistics from your account using the Bash library. 

*Required Access Level: ViewReports*

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/statistics/load-account-statistics

## What statistics are returned?
When using Elastic Email you send emails to your contacts from that we create some statistics reports for you eg. number of emails sent, number of delivered messages, number of bounced messages, number of unsubscribed messages etc.

## Preparation
It's a Bash script so it's a program to be run by Unix shell. On linux (eg. Ubuntu) there's no need to install anything additional except `jq`, which this example uses to read the response.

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
apiMethod=statisticsGet
```

First you need to specify a date range:
- from date
- to date – optional

```bash
fromDate="2026-11-01T00:00:00"
toDate="2026-11-30T00:00:00" # optional
```

Single date format: `YYYY-MM-DDThh:mm:ss`

And finally, you can use the lib to make an api call. `jq` reads the counters from the response's `data`. `-sS` hides cURL's progress meter but keeps its error messages, and `--fail-with-body` makes cURL exit with an error when the API answers with an HTTP error, so the script prints the HTTP status and the error `code` from the API's problem response and stops:

```bash
if ! response=$(./ElasticEmail -sS --fail-with-body --host "$host" "$apiMethod" from="$fromDate" to="$toDate" "$apiKeyHeader"); then
    echo "Loading statistics failed: $(jq -r '"\(.status) \(.code)"' <<<"$response" 2>/dev/null || echo "$response")" >&2
    exit 1
fi

echo "Statistics from 2026-11-01 to 2026-11-30"
jq -r '.data | "Recipients: \(.Recipients)", "Delivered: \(.Delivered)", "Opened: \(.Opened)", "Clicked: \(.Clicked)", "Bounced: \(.Bounced)", "Unsubscribed: \(.Unsubscribed)"' <<<"$response"
```

## The whole code to copy and paste:

```bash
#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=statisticsGet

fromDate="2026-11-01T00:00:00"
toDate="2026-11-30T00:00:00" # optional

if ! response=$(./ElasticEmail -sS --fail-with-body --host "$host" "$apiMethod" from="$fromDate" to="$toDate" "$apiKeyHeader"); then
    echo "Loading statistics failed: $(jq -r '"\(.status) \(.code)"' <<<"$response" 2>/dev/null || echo "$response")" >&2
    exit 1
fi

echo "Statistics from 2026-11-01 to 2026-11-30"
jq -r '.data | "Recipients: \(.Recipients)", "Delivered: \(.Delivered)", "Opened: \(.Opened)", "Clicked: \(.Clicked)", "Bounced: \(.Bounced)", "Unsubscribed: \(.Unsubscribed)"' <<<"$response"
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
bash script.sh
```
