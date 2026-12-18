# Load Channels Statistics

This guide will walk you through steps of loading statistics for each channel from your account using the Bash library. 

*Required Access Level: ViewChannels*

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/statistics/list-channel-statistics

## What statistics are returned?
When sending emails using Elastic Email with SMTP or API, Elastic Email organizes your email flow by channels. Statistics reports for each channel are being created eg. number of emails sent, number of delivered messages,Number of opened messages, number of unsubscribed messages, number of clicked messages etc.


## Preparation
It's a Bash script so it's a program to be run by Unix shell. On linux (eg. Ubuntu) there's no need to install anything additional. 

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
apiMethod=statisticsChannelsGet
```

Campaigns statistics reponse is paginated you need to specfiy pagination options:
- limit – maximum returned items, from 1 to 1000 (50 when left out)
- offset – how many items should be skipped from begging

Eg. to return first 20 elements specify pagination options as follows
```
{
    limit: 20,
    offset: 0,
};
```

Let's fetch the first 20:

```bash
limit=20
offset=0
```

And finally, you can use the lib to make an api call:

```bash
./ElasticEmail --host "$host" "$apiMethod" limit="${limit}"  offset="${offset}" "$apiKeyHeader"
```

## The whole code to copy and paste:

```bash
#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=statisticsChannelsGet

limit=20
offset=0

./ElasticEmail --host "$host" "$apiMethod" limit="${limit}"  offset="${offset}" "$apiKeyHeader"
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
bash script.sh
```
