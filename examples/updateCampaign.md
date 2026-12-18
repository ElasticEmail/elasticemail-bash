# Update Campaign

This guide will walk you through steps to update an existing campaign on your account.

*Required Access Level: ModifyCampaigns*

## What's a campaign?
When using Elastic Email, when you send an email to any group of contacts we call that a "campaign".

https://docs.elasticemail.com/docs/api-reference/v5/campaigns/update-campaign

## Preparation
It's a Bash script so it's a program to be run by Unix shell. On linux (eg. Ubuntu) there's no need to install anything additional except `jq`, which this example uses to URL-encode the name.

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
apiMethod=campaignsByCampaignnamePut
```

Define what campaign to update:

```bash
campaignName="my new campaign"
```

Create an example campaign object. It replaces the whole campaign definition. A campaign can't be renamed, so leave `Name` out (or give the same name as in the path):
- Recipients: define your audience
- Conent: define your message details
- Status: define status in which campaign should be created

Send will be triggered immediately or postponed, depending on given options. 
Because we define `Status` as `Draft`, so in this case it will be postponed and campaign will be added to drafts.


```bash
json='{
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
```


And finally, you can use the lib to make an api call:

```bash
echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" campaignName="$campaignNameEncoded" - "$apiKeyHeader"
```

## The whole code to copy and paste:

```bash
#!/bin/bash

host=https://api.elasticemail.com

apiKey="${ELASTICEMAIL_API_KEY:?set ELASTICEMAIL_API_KEY}"

apiKeyHeaderName=X-Auth-Token
apiKeyHeader=$apiKeyHeaderName:$apiKey

apiMethod=campaignsByCampaignnamePut

campaignName="my new campaign"

campaignNameEncoded=$(jq -rn --arg v "$campaignName" '$v|@uri')

json='{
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

echo "$json" | ./ElasticEmail --host "$host" --content-type json "$apiMethod" campaignName="$campaignNameEncoded" - "$apiKeyHeader"
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
bash script.sh
```
