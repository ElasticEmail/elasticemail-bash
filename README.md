<!-- BEGIN GENERATED:logo -->
<div align="center">

<img src=".github/ee-logo.png" alt="Elastic Email" width="96" />
<!-- END GENERATED:logo -->

# Elastic Email Bash SDK

<!-- BEGIN GENERATED:header -->
The official Bash command-line client for the [Elastic Email](https://elasticemail.com) REST API v5.

[![Bash](https://img.shields.io/badge/Bash-4.3%2B-4EAA25?logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![cURL](https://img.shields.io/badge/requires-cURL-073551?logo=curl&logoColor=white)](https://curl.se)
[![API](https://img.shields.io/badge/API-v5-0A7BBB)](https://docs.elasticemail.com/docs/api-reference/v5)
[![OpenAPI Generator](https://img.shields.io/badge/generated%20by-OpenAPI%20Generator-6BA539?logo=openapiinitiative&logoColor=white)](https://openapi-generator.tech)
[![MCP](https://img.shields.io/badge/MCP-compatible-5A45FF)](#use-with-ai-agents)
[![License: MIT](https://img.shields.io/github/license/ElasticEmail/elasticemail-bash?color=yellow)](LICENSE)

[![Latest release](https://img.shields.io/github/v/release/ElasticEmail/elasticemail-bash?logo=github&label=release)](https://github.com/ElasticEmail/elasticemail-bash/releases)
[![Last commit](https://img.shields.io/github/last-commit/ElasticEmail/elasticemail-bash?logo=github)](https://github.com/ElasticEmail/elasticemail-bash/commits/master)
[![Open issues](https://img.shields.io/github/issues/ElasticEmail/elasticemail-bash?logo=github)](https://github.com/ElasticEmail/elasticemail-bash/issues)
[![GitHub stars](https://img.shields.io/github/stars/ElasticEmail/elasticemail-bash?style=flat&logo=github)](https://github.com/ElasticEmail/elasticemail-bash/stargazers)

[What it does](#what-it-does) •
[Installation](#installation) •
[Quick start](#quick-start) •
[Examples](#more-examples) •
[API reference](#api-reference) •
[Models](#models) •
[Contributing](#contributing)

</div>

---
<!-- END GENERATED:header -->

<p align="center">
  <img src=".github/quickstart.gif" alt="Sending a transactional email and loading delivery statistics with the Elastic Email Bash SDK" width="820" />
</p>

## What it does

Elastic Email sends email for businesses: the receipts, password resets and other messages an app sends one at a time, and the newsletters and campaigns that go out to a whole contact list.

This library lets your own software use Elastic Email without anyone opening the Elastic Email app. It could send an order confirmation the moment someone buys, add every new sign-up to a mailing list, pause a campaign when a product sells out, or put last week's open and click numbers on your company dashboard.

You'll need an Elastic Email account with an API key, and someone comfortable writing Bash. If you'd rather have an AI assistant such as Claude do this work, see [Use with AI agents](#use-with-ai-agents). That route needs no programming.

## What you can do

You can send one email or thousands, with your own content or a saved template, and attach files. Every send gets a transaction ID that you can use later to see what happened to it.

Contacts can be added, updated, imported from a CSV file and exported. You can group them into lists, or into segments that follow a rule, such as everyone who opened an email in the last 30 days. Campaigns go out to those lists and segments, and you can schedule them, pause them or split-test versions against each other.

Statistics show how many emails were delivered, opened, clicked or bounced, for the whole account or for one campaign, and the event log has the same detail for each message. Addresses that bounced or unsubscribed go on a suppression list, so you don't email them again by mistake. You can also check that addresses are valid before you send to them.

Elastic Email can tell your software when something happens to a message, such as a delivery, an open or a bounce, by posting it to a web address you choose (a webhook). Email that arrives at your domain can be forwarded or passed to your server too.

Setup is covered as well: verifying your sending domains, managing API keys, and running sub-accounts for clients or teams.

### For Bash developers

- **Transactional and bulk email.** Send single messages, bulk campaigns or CSV merge-file sends.
- **Contacts, lists and segments.** Add, update, import, export and bulk-delete contacts.
- **Campaigns and automations.** Create, update, pause and trigger automations for a contact.
- **Templates, files and attachments.** Manage templates and uploaded files.
- **Domains.** Verify sending domains and check SPF, DKIM, tracking and certificate status.
- **Safe retries.** Pass an `Idempotency-Key` header on email sends so a retried request is never sent or charged twice.
- **Webhooks and inbound routes.** Receive delivery events, optionally signed with HMAC-SHA256 and sent as JSON, and route incoming mail.
- **Statistics, events and suppressions.** Track delivery, bounces, complaints and unsubscribes.
- **Subaccounts and security.** Manage subaccounts and API keys.
- **One script, no build step.** A single `ElasticEmail` script built on cURL, with built-in help for every operation, a `--dry-run` mode and Bash/Zsh completion.

## How it works

<p align="center">
  <img src=".github/how-it-works.svg" alt="Your app calls the Elastic Email REST API through this SDK, AI agents use the hosted MCP server, and Elastic Email posts message events to your webhook endpoint" width="900" />
</p>

Your program talks to Elastic Email through this library, using an API key. AI assistants such as Claude can do many of the same things through the Elastic Email MCP server. When something happens to a message you sent, Elastic Email can post the news straight to your server as a webhook, or your program can read it from the event log later. Webhooks can be signed, so your server can check they really came from Elastic Email.

## Requirements

| Tool | Version |
| --- | --- |
| Bash | 4.3 or later |
| cURL | Any recent version |
| `column` | From `util-linux` or `bsdmainutils` (preinstalled on macOS and most Linux distributions) |
| OS | Linux, macOS (with a newer Bash, see below), WSL, or the bundled Docker image |

You'll also need an Elastic Email **API key**. You can create one in your [API settings](https://app.elasticemail.com/marketing/settings/new/manage-api). Each endpoint's documentation lists the access level it needs.

> [!NOTE]
> macOS ships with Bash 3.2, which is too old. Install a current Bash with `brew install bash` and run the script with it (`/opt/homebrew/bin/bash ElasticEmail …`, or put Homebrew's `bin` first in your `PATH`).

## Installation

Download the script from the latest [GitHub release](https://github.com/ElasticEmail/elasticemail-bash/releases) and make it executable:

<!-- BEGIN GENERATED:install -->
```bash
curl -fsSLO https://raw.githubusercontent.com/ElasticEmail/elasticemail-bash/master/ElasticEmail
chmod u+x ElasticEmail
./ElasticEmail --version
```
<!-- END GENERATED:install -->

Or clone the repository:

```bash
git clone https://github.com/ElasticEmail/elasticemail-bash.git
cd elasticemail-bash
chmod u+x ElasticEmail
```

To run it from anywhere, copy it onto your `PATH`, e.g. `sudo cp ElasticEmail /usr/local/bin/`.

### Docker image

The repository includes a `Dockerfile` with a preconfigured environment (Bash, Zsh and working completion):

```bash
docker build -t elasticemail-cli .
docker run -it elasticemail-cli
```

You start in Zsh, which has richer completion. You can switch to Bash, where basic completion is also available.

### Shell completion

<details>
<summary><strong>Bash</strong></summary>

Load the completion script into the current session:

```bash
source ElasticEmail.bash-completion
```

Or install it system-wide (on macOS with Homebrew, use `$(brew --prefix)/etc/bash_completion.d`):

```bash
sudo cp ElasticEmail.bash-completion /etc/bash_completion.d/ElasticEmail
```

On macOS you might need to install bash-completion first:

```bash
brew install bash-completion
```

and add this to `~/.bashrc`:

```bash
if [ -f "$(brew --prefix)/etc/bash_completion" ]; then
  . "$(brew --prefix)/etc/bash_completion"
fi
```

</details>

<details>
<summary><strong>Zsh</strong></summary>

Copy the `_ElasticEmail` completion file to one of the directories in your `$fpath`, e.g.:

```bash
sudo cp _ElasticEmail /usr/local/share/zsh/site-functions/
```

</details>

## Quick start

> [!IMPORTANT]
> Elastic Email only sends from verified domains. Before your first send, [verify your sending domain](https://docs.elasticemail.com/docs/verify-domain) and use an address on that domain as the sender.

### Configure the client

Pass the API host with `--host` (without the `/v5` base path) and the API key as an `X-Auth-Token` header after the operation name:

```bash
export ELASTICEMAIL_API_KEY="your-api-key"
EE_HOST="https://api.elasticemail.com"

# List available operations, then show help for one
./ElasticEmail -h
./ElasticEmail emailsTransactionalPost -h

# Load the first 10 contacts
./ElasticEmail --host "$EE_HOST" contactsGet limit=10 \
  "X-Auth-Token:$ELASTICEMAIL_API_KEY"
```

> [!TIP]
> Keep your API key out of scripts and shell history. Load it from an environment variable, a `.env` file that isn't committed, or a secrets manager.

### Send a transactional email

Pipe a JSON body to the operation and pass `-` to read it from stdin:

```bash
cat <<'JSON' | ./ElasticEmail --host "$EE_HOST" --content-type json \
  emailsTransactionalPost - "X-Auth-Token:$ELASTICEMAIL_API_KEY"
{
  "Recipients": { "To": ["john.doe@example.com"] },
  "Content": {
    "From": "My App <no-reply@yourdomain.com>",
    "Subject": "Welcome aboard!",
    "Body": [
      { "ContentType": "Html", "Content": "<h1>Hello!</h1><p>Thanks for signing up.</p>" },
      { "ContentType": "PlainText", "Content": "Hello! Thanks for signing up." }
    ]
  }
}
JSON
```

The `From` address must use a domain you've [verified in your Elastic Email account](https://docs.elasticemail.com/docs/verify-domain).

Every response is a JSON envelope with the result in `data`: here `202` with `data.TransactionId` and `data.MessageId`. A failed call answers with an HTTP error status and an `application/problem+json` body whose `code` says why, such as `unauthenticated` or `validation_failed`. Add `--fail-with-body` before the operation name to make the script exit with an error on it, and read the code with `jq -r .code`.

### Retry a send safely (Idempotency-Key)

Add an `Idempotency-Key` header to make a send safe to retry after a timeout or a network error. If the first request already went through, the retry gets the stored response (same `TransactionId` and `MessageId`), and nothing is sent or charged twice.

```bash
# One new key per logical send; reuse it only to retry this send.
IDEMPOTENCY_KEY=$(uuidgen | tr '[:upper:]' '[:lower:]')

# Keep the body in a file so a retry sends exactly the same bytes.
./ElasticEmail --host "$EE_HOST" --content-type json \
  emailsTransactionalPost - "X-Auth-Token:$ELASTICEMAIL_API_KEY" \
  "Idempotency-Key:$IDEMPOTENCY_KEY" < welcome.json
```

To retry, run the same command with the same key and the same `welcome.json` within 24 hours; `emailsPost`, `emailsMergeFilePost` and the `…WithAttachmentsPost` sends accept the header too. The same key with a different body returns `422` (`idempotency_key_reused`), a retry while the first request is still running returns `409` (`idempotency_key_in_progress`), and `503` (`idempotency_key_unconfirmed`) means the key couldn't be checked, so wait as the problem's `poll` says and retry with the same key.

### Send from a template with merge fields

```bash
cat <<'JSON' | ./ElasticEmail --host "$EE_HOST" --content-type json \
  emailsTransactionalPost - "X-Auth-Token:$ELASTICEMAIL_API_KEY"
{
  "Recipients": { "To": ["john.doe@example.com"] },
  "Content": {
    "From": "My App <no-reply@yourdomain.com>",
    "TemplateName": "welcome-template",
    "Merge": [{ "Name": "firstname", "Value": "John" }]
  }
}
JSON
```

### Preview, proxies and other cURL options

Any cURL option placed **before** the operation name is passed straight to cURL. Add `--dry-run` to print the cURL command instead of running it:

```bash
# Print the request without sending it
./ElasticEmail --host "$EE_HOST" --dry-run contactsGet limit=10 \
  "X-Auth-Token:$ELASTICEMAIL_API_KEY"

# Go through a proxy, with a 30-second timeout
./ElasticEmail -x http://myProxyUrl:80 --max-time 30 --host "$EE_HOST" \
  contactsGet "X-Auth-Token:$ELASTICEMAIL_API_KEY"
```

Add `-sS` before the operation name to hide cURL's progress meter but keep error messages.

<details>
<summary><strong>Argument syntax</strong></summary>

After the operation name:

| Form | Meaning |
| --- | --- |
| `KEY=VALUE` | Path or query parameter, e.g. `limit=10`, `email=john.doe@example.com` |
| `HEADER:VALUE` | HTTP header, e.g. `X-Auth-Token:…` |
| `KEY==VALUE` | Top-level JSON body field (string) |
| `KEY:=VALUE` | Top-level JSON body field (number or boolean) |
| `-` | Read the request body from stdin |

Before the operation name: `--host <url>`, `-ct|--content-type <mime>`, `-ac|--accept <mime>`, `--dry-run`, `--force`, `-nc|--no-colors`, and any cURL option.

</details>

### Create a signed webhook

Webhooks can sign every request with HMAC-SHA256 and send events as a `POST` with a JSON body. Both options are set when you create the webhook and can't be changed later. Webhooks created without them send unsigned `GET` requests.

```bash
cat <<'JSON' | ./ElasticEmail --host "$EE_HOST" --content-type json \
  webhooksPost - "X-Auth-Token:$ELASTICEMAIL_API_KEY"
{
  "Name": "my-webhook",
  "Url": "https://your-app.example.com/webhook",
  "Events": { "Sent": true, "Opened": true, "Clicked": true },
  "SigningEnabled": true,
  "DeliveryMethod": "PostJson"
}
JSON
# The response's data.SigningSecret is returned only now: store it, e.g. as ELASTICEMAIL_WEBHOOK_SECRET.
```

`SigningSecret` is returned only when the webhook is created and when you rotate it with `webhooksByWebhookidSecretRotatePost`, so store it right away. Each signed request carries `X-ElasticEmail-Timestamp`, `X-ElasticEmail-Webhook-Id` and `X-ElasticEmail-Signature`, a comma-separated list of `v1=<hex>` entries, where the signature is `hex(HMAC-SHA256(secret, "{timestamp}\n{METHOD}\n{path and query}\n{raw body}"))`. Verify it against the raw body before you parse the JSON, reject timestamps more than 5 minutes old, and accept the request when any `v1=` entry matches in a constant-time comparison. The [webhooks guide](https://github.com/ElasticEmail/elasticemail-examples/blob/main/docs/webhooks.md) and the [examples repository](https://github.com/ElasticEmail/elasticemail-examples) have ready-made handlers.

## More examples

Step-by-step scripts for common tasks are in the [`examples/`](examples) folder. Each one has a runnable `.sh` file and a walkthrough.

<details>
<summary><strong>Show all 20 examples</strong></summary>

Script | Walkthrough
--- | ---
[addCampaign](examples/addCampaign.sh) | [readme](examples/addCampaign.md)
[addContacts](examples/addContacts.sh) | [readme](examples/addContacts.md)
[addList](examples/addList.sh) | [readme](examples/addList.md)
[addTemplate](examples/addTemplate.sh) | [readme](examples/addTemplate.md)
[deleteCampaign](examples/deleteCampaign.sh) | [readme](examples/deleteCampaign.md)
[deleteContact](examples/deleteContact.sh) | [readme](examples/deleteContact.md)
[deleteContacts](examples/deleteContacts.sh) | [readme](examples/deleteContacts.md)
[deleteList](examples/deleteList.sh) | [readme](examples/deleteList.md)
[deleteTemplate](examples/deleteTemplate.sh) | [readme](examples/deleteTemplate.md)
[exportContacts](examples/exportContacts.sh) | [readme](examples/exportContacts.md)
[loadCampaign](examples/loadCampaign.sh) | [readme](examples/loadCampaign.md)
[loadCampaignsStats](examples/loadCampaignsStats.sh) | [readme](examples/loadCampaignsStats.md)
[loadChannelsStats](examples/loadChannelsStats.sh) | [readme](examples/loadChannelsStats.md)
[loadList](examples/loadList.sh) | [readme](examples/loadList.md)
[loadStatistics](examples/loadStatistics.sh) | [readme](examples/loadStatistics.md)
[loadTemplate](examples/loadTemplate.sh) | [readme](examples/loadTemplate.md)
[sendBulkEmails](examples/sendBulkEmails.sh) | [readme](examples/sendBulkEmails.md)
[sendTransactionalEmails](examples/sendTransactionalEmails.sh) | [readme](examples/sendTransactionalEmails.md)
[updateCampaign](examples/updateCampaign.sh) | [readme](examples/updateCampaign.md)
[uploadContacts](examples/uploadContacts.sh) | [readme](examples/uploadContacts.md)

</details>

More complete samples in other languages are in the **[Elastic Email examples repository](https://github.com/ElasticEmail/elasticemail-examples)**. It covers transactional email, SMTP, webhooks, inbound email, contacts and serverless platforms across 20+ languages and frameworks.

- ✉️ [SMTP quickstart with `curl`](https://github.com/ElasticEmail/elasticemail-examples/blob/main/smtp-elasticemail-examples/QUICKSTART.md)
- 📂 [All examples](https://github.com/ElasticEmail/elasticemail-examples)

## Authentication

| Scheme | Header | Used for |
| --- | --- | --- |
| `apikey` | `X-Auth-Token` | All API calls |

Pass the header after the operation name, e.g. `"X-Auth-Token:$ELASTICEMAIL_API_KEY"`. A missing, unknown or expired key fails with `401` and the code `unauthenticated`.

## Use with AI agents

Elastic Email hosts an MCP server at `https://mcp.elasticemail.com`. Connect Claude, Cursor, VS Code or another MCP client to it and sign in with your Elastic Email account, or send an API key in the `X-Auth-Token` header. The assistant can then send email, manage contacts, lists, segments and campaigns, and read campaign statistics for you. Setup for each client is in [elasticemail-mcp-server](https://github.com/ElasticEmail/elasticemail-mcp-server).

Things to ask an agent once it's connected:

- "How did my campaigns do this month? Rank them by click rate."
- "Add jane@example.com and tom@example.com to the Newsletter list."
- "Send a test of the Spring Sale template to me at me@example.com."
- "Pause the Black Friday campaign and tell me how many people it has reached so far."

## API limits

<!-- BEGIN GENERATED:api-limits -->
- Up to **20 concurrent connections** per account. Past the rate limit the API returns `429` with the code `rate_limited`: wait the `poll.after_seconds` it gives and retry
- A request with no response for about **50 seconds** fails with a gateway error (`5xx`)
- Up to **50 recipients** per `POST /emails/transactional` and **1000 contacts or suppressions** per upload (`413` above that). For more recipients, send one bulk `POST /emails`
<!-- END GENERATED:api-limits -->

## API reference

<!-- BEGIN GENERATED:api-reference -->
All URIs are relative to `https://api.elasticemail.com/v5`. The client covers **130 operations** across 16 API groups: `CampaignsApi`, `ContactsApi`, `DomainsApi`, `EmailsApi`, `EventsApi`, `FilesApi`, `InboundRoutesApi`, `ListsApi`, `SecurityApi`, `SegmentsApi`, `StatisticsApi`, `SubAccountsApi`, `SuppressionsApi`, `TemplatesApi`, `VerificationsApi` and `WebhooksApi`. Run `./ElasticEmail <operation> -h` for the parameters of any operation.

<details>
<summary><strong>Show all endpoints</strong></summary>


Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*CampaignsApi* | [**campaignsAutomationByAutomationnameTriggerPost**](docs/CampaignsApi.md#campaignsautomationbyautomationnametriggerpost) | **POST** /campaigns/automation/{automationName}/trigger | Trigger Automation for Contact
*CampaignsApi* | [**campaignsByCampaignnameDelete**](docs/CampaignsApi.md#campaignsbycampaignnamedelete) | **DELETE** /campaigns/{campaignName} | Delete Campaign
*CampaignsApi* | [**campaignsByCampaignnameGet**](docs/CampaignsApi.md#campaignsbycampaignnameget) | **GET** /campaigns/{campaignName} | Load Campaign
*CampaignsApi* | [**campaignsByCampaignnamePausePut**](docs/CampaignsApi.md#campaignsbycampaignnamepauseput) | **PUT** /campaigns/{campaignName}/pause | Pause Campaign
*CampaignsApi* | [**campaignsByCampaignnamePut**](docs/CampaignsApi.md#campaignsbycampaignnameput) | **PUT** /campaigns/{campaignName} | Update Campaign
*CampaignsApi* | [**campaignsGet**](docs/CampaignsApi.md#campaignsget) | **GET** /campaigns | List Campaigns
*CampaignsApi* | [**campaignsPost**](docs/CampaignsApi.md#campaignspost) | **POST** /campaigns | Add Campaign
*ContactsApi* | [**contactsByEmailDelete**](docs/ContactsApi.md#contactsbyemaildelete) | **DELETE** /contacts/{email} | Delete Contact
*ContactsApi* | [**contactsByEmailGet**](docs/ContactsApi.md#contactsbyemailget) | **GET** /contacts/{email} | Get Contact
*ContactsApi* | [**contactsByEmailHistoryGet**](docs/ContactsApi.md#contactsbyemailhistoryget) | **GET** /contacts/{email}/history | Load Contact History
*ContactsApi* | [**contactsByEmailPatch**](docs/ContactsApi.md#contactsbyemailpatch) | **PATCH** /contacts/{email} | Update Contact
*ContactsApi* | [**contactsDeleteBy-rulePost**](docs/ContactsApi.md#contactsdeleteby-rulepost) | **POST** /contacts/delete/by-rule | Delete Contacts by Rule
*ContactsApi* | [**contactsDeletePost**](docs/ContactsApi.md#contactsdeletepost) | **POST** /contacts/delete | Delete Contacts
*ContactsApi* | [**contactsExportAllPost**](docs/ContactsApi.md#contactsexportallpost) | **POST** /contacts/export/all | Export All Contacts
*ContactsApi* | [**contactsExportBy-rulePost**](docs/ContactsApi.md#contactsexportby-rulepost) | **POST** /contacts/export/by-rule | Export Contacts by Rule
*ContactsApi* | [**contactsExportByIdStatusGet**](docs/ContactsApi.md#contactsexportbyidstatusget) | **GET** /contacts/export/{id}/status | Get Contact Export Status
*ContactsApi* | [**contactsExportPost**](docs/ContactsApi.md#contactsexportpost) | **POST** /contacts/export | Export Contacts
*ContactsApi* | [**contactsGet**](docs/ContactsApi.md#contactsget) | **GET** /contacts | List Contacts
*ContactsApi* | [**contactsImportFrom-urlPost**](docs/ContactsApi.md#contactsimportfrom-urlpost) | **POST** /contacts/import/from-url | Import Contacts from URL
*ContactsApi* | [**contactsImportPost**](docs/ContactsApi.md#contactsimportpost) | **POST** /contacts/import | Import Contacts
*ContactsApi* | [**contactsPost**](docs/ContactsApi.md#contactspost) | **POST** /contacts | Add Contacts
*DomainsApi* | [**domainsByDomainDelete**](docs/DomainsApi.md#domainsbydomaindelete) | **DELETE** /domains/{domain} | Delete Domain
*DomainsApi* | [**domainsByDomainDkimPost**](docs/DomainsApi.md#domainsbydomaindkimpost) | **POST** /domains/{domain}/dkim | Generate DKIM Keys
*DomainsApi* | [**domainsByDomainGet**](docs/DomainsApi.md#domainsbydomainget) | **GET** /domains/{domain} | Load Domain
*DomainsApi* | [**domainsByDomainPut**](docs/DomainsApi.md#domainsbydomainput) | **PUT** /domains/{domain} | Update Domain
*DomainsApi* | [**domainsByDomainRestrictedGet**](docs/DomainsApi.md#domainsbydomainrestrictedget) | **GET** /domains/{domain}/restricted | Check Domain Restriction
*DomainsApi* | [**domainsByDomainVerificationPut**](docs/DomainsApi.md#domainsbydomainverificationput) | **PUT** /domains/{domain}/verification | Verify Domain
*DomainsApi* | [**domainsByEmailDefaultPatch**](docs/DomainsApi.md#domainsbyemaildefaultpatch) | **PATCH** /domains/{email}/default | Set Default Sender
*DomainsApi* | [**domainsGet**](docs/DomainsApi.md#domainsget) | **GET** /domains | List Domains
*DomainsApi* | [**domainsPost**](docs/DomainsApi.md#domainspost) | **POST** /domains | Add Domain
*EmailsApi* | [**emailsByMessageidViewGet**](docs/EmailsApi.md#emailsbymessageidviewget) | **GET** /emails/{messageId}/view | View Email
*EmailsApi* | [**emailsByTransactionidStatusGet**](docs/EmailsApi.md#emailsbytransactionidstatusget) | **GET** /emails/{transactionId}/status | Get Send Status
*EmailsApi* | [**emailsMerge-filePost**](docs/EmailsApi.md#emailsmerge-filepost) | **POST** /emails/merge-file | Send Email To A CSV File
*EmailsApi* | [**emailsPost**](docs/EmailsApi.md#emailspost) | **POST** /emails | Send Bulk Email
*EmailsApi* | [**emailsTransactionalPost**](docs/EmailsApi.md#emailstransactionalpost) | **POST** /emails/transactional | Send Transactional Email
*EmailsApi* | [**emailsTransactionalWith-attachmentsPost**](docs/EmailsApi.md#emailstransactionalwith-attachmentspost) | **POST** /emails/transactional/with-attachments | Send Transactional Email With Attachments
*EmailsApi* | [**emailsWith-attachmentsPost**](docs/EmailsApi.md#emailswith-attachmentspost) | **POST** /emails/with-attachments | Send Bulk Email With Attachments
*EventsApi* | [**eventsByTransactionidGet**](docs/EventsApi.md#eventsbytransactionidget) | **GET** /events/{transactionId} | List Transaction Events
*EventsApi* | [**eventsChannelsByNameExportPost**](docs/EventsApi.md#eventschannelsbynameexportpost) | **POST** /events/channels/{name}/export | Export Channel Events
*EventsApi* | [**eventsChannelsByNameGet**](docs/EventsApi.md#eventschannelsbynameget) | **GET** /events/channels/{name} | List Channel Events
*EventsApi* | [**eventsChannelsExportByIdStatusGet**](docs/EventsApi.md#eventschannelsexportbyidstatusget) | **GET** /events/channels/export/{id}/status | Get Channel Event Export Status
*EventsApi* | [**eventsExportByIdStatusGet**](docs/EventsApi.md#eventsexportbyidstatusget) | **GET** /events/export/{id}/status | Get Event Export Status
*EventsApi* | [**eventsExportPost**](docs/EventsApi.md#eventsexportpost) | **POST** /events/export | Export Events
*EventsApi* | [**eventsGet**](docs/EventsApi.md#eventsget) | **GET** /events | List Events
*EventsApi* | [**eventsMessagesByMsgidGet**](docs/EventsApi.md#eventsmessagesbymsgidget) | **GET** /events/messages/{msgid} | Load Message Event History
*FilesApi* | [**filesByNameDelete**](docs/FilesApi.md#filesbynamedelete) | **DELETE** /files/{name} | Delete File
*FilesApi* | [**filesByNameGet**](docs/FilesApi.md#filesbynameget) | **GET** /files/{name} | Download File
*FilesApi* | [**filesByNameInfoGet**](docs/FilesApi.md#filesbynameinfoget) | **GET** /files/{name}/info | Load File Details
*FilesApi* | [**filesGet**](docs/FilesApi.md#filesget) | **GET** /files | List Files
*FilesApi* | [**filesPost**](docs/FilesApi.md#filespost) | **POST** /files | Upload File
*InboundRoutesApi* | [**inboundroutesByRouteidDelete**](docs/InboundRoutesApi.md#inboundroutesbyrouteiddelete) | **DELETE** /inbound-routes/{routeId} | Delete Inbound Route
*InboundRoutesApi* | [**inboundroutesByRouteidGet**](docs/InboundRoutesApi.md#inboundroutesbyrouteidget) | **GET** /inbound-routes/{routeId} | Load Inbound Route
*InboundRoutesApi* | [**inboundroutesByRouteidPatch**](docs/InboundRoutesApi.md#inboundroutesbyrouteidpatch) | **PATCH** /inbound-routes/{routeId} | Update Inbound Route
*InboundRoutesApi* | [**inboundroutesGet**](docs/InboundRoutesApi.md#inboundroutesget) | **GET** /inbound-routes | List Inbound Routes
*InboundRoutesApi* | [**inboundroutesOrderPut**](docs/InboundRoutesApi.md#inboundroutesorderput) | **PUT** /inbound-routes/order | Change Inbound Route Order
*InboundRoutesApi* | [**inboundroutesPost**](docs/InboundRoutesApi.md#inboundroutespost) | **POST** /inbound-routes | Add Inbound Route
*ListsApi* | [**listsByListnameContactsAllPost**](docs/ListsApi.md#listsbylistnamecontactsallpost) | **POST** /lists/{listName}/contacts/all | Add All Contacts to List
*ListsApi* | [**listsByListnameContactsBy-rulePost**](docs/ListsApi.md#listsbylistnamecontactsby-rulepost) | **POST** /lists/{listName}/contacts/by-rule | Add Contacts to List by Rule
*ListsApi* | [**listsByListnameContactsGet**](docs/ListsApi.md#listsbylistnamecontactsget) | **GET** /lists/{listName}/contacts | List Contacts in List
*ListsApi* | [**listsByListnameContactsPost**](docs/ListsApi.md#listsbylistnamecontactspost) | **POST** /lists/{listName}/contacts | Add Contacts to List
*ListsApi* | [**listsByListnameContactsRemoveAllPost**](docs/ListsApi.md#listsbylistnamecontactsremoveallpost) | **POST** /lists/{listName}/contacts/remove/all | Remove All Contacts from List
*ListsApi* | [**listsByListnameContactsRemoveBy-rulePost**](docs/ListsApi.md#listsbylistnamecontactsremoveby-rulepost) | **POST** /lists/{listName}/contacts/remove/by-rule | Remove Contacts from List by Rule
*ListsApi* | [**listsByListnameContactsRemovePost**](docs/ListsApi.md#listsbylistnamecontactsremovepost) | **POST** /lists/{listName}/contacts/remove | Remove Contacts from List
*ListsApi* | [**listsByListnameDelete**](docs/ListsApi.md#listsbylistnamedelete) | **DELETE** /lists/{listName} | Delete List
*ListsApi* | [**listsByListnameGet**](docs/ListsApi.md#listsbylistnameget) | **GET** /lists/{listName} | Get List
*ListsApi* | [**listsByListnamePatch**](docs/ListsApi.md#listsbylistnamepatch) | **PATCH** /lists/{listName} | Update List
*ListsApi* | [**listsGet**](docs/ListsApi.md#listsget) | **GET** /lists | List Lists
*ListsApi* | [**listsPost**](docs/ListsApi.md#listspost) | **POST** /lists | Add List
*SecurityApi* | [**securityApikeysByNameDelete**](docs/SecurityApi.md#securityapikeysbynamedelete) | **DELETE** /security/apikeys/{name} | Delete API Key
*SecurityApi* | [**securityApikeysByNameGet**](docs/SecurityApi.md#securityapikeysbynameget) | **GET** /security/apikeys/{name} | Load API Key
*SecurityApi* | [**securityApikeysByNamePatch**](docs/SecurityApi.md#securityapikeysbynamepatch) | **PATCH** /security/apikeys/{name} | Update API Key
*SecurityApi* | [**securityApikeysGet**](docs/SecurityApi.md#securityapikeysget) | **GET** /security/apikeys | List API Keys
*SecurityApi* | [**securityApikeysPost**](docs/SecurityApi.md#securityapikeyspost) | **POST** /security/apikeys | Add API Key
*SecurityApi* | [**securitySmtpByNameDelete**](docs/SecurityApi.md#securitysmtpbynamedelete) | **DELETE** /security/smtp/{name} | Delete SMTP Credential
*SecurityApi* | [**securitySmtpByNameGet**](docs/SecurityApi.md#securitysmtpbynameget) | **GET** /security/smtp/{name} | Load SMTP Credential
*SecurityApi* | [**securitySmtpByNamePatch**](docs/SecurityApi.md#securitysmtpbynamepatch) | **PATCH** /security/smtp/{name} | Update SMTP Credential
*SecurityApi* | [**securitySmtpGet**](docs/SecurityApi.md#securitysmtpget) | **GET** /security/smtp | List SMTP Credentials
*SecurityApi* | [**securitySmtpPost**](docs/SecurityApi.md#securitysmtppost) | **POST** /security/smtp | Add SMTP Credential
*SegmentsApi* | [**segmentsBySegmentnameDelete**](docs/SegmentsApi.md#segmentsbysegmentnamedelete) | **DELETE** /segments/{segmentName} | Delete Segment
*SegmentsApi* | [**segmentsBySegmentnameGet**](docs/SegmentsApi.md#segmentsbysegmentnameget) | **GET** /segments/{segmentName} | Get Segment
*SegmentsApi* | [**segmentsBySegmentnamePatch**](docs/SegmentsApi.md#segmentsbysegmentnamepatch) | **PATCH** /segments/{segmentName} | Update Segment
*SegmentsApi* | [**segmentsGet**](docs/SegmentsApi.md#segmentsget) | **GET** /segments | List Segments
*SegmentsApi* | [**segmentsPost**](docs/SegmentsApi.md#segmentspost) | **POST** /segments | Add Segment
*StatisticsApi* | [**statisticsCampaignsByNameGet**](docs/StatisticsApi.md#statisticscampaignsbynameget) | **GET** /statistics/campaigns/{name} | Load Campaign Statistics
*StatisticsApi* | [**statisticsCampaignsGet**](docs/StatisticsApi.md#statisticscampaignsget) | **GET** /statistics/campaigns | List Campaign Statistics
*StatisticsApi* | [**statisticsChannelsByNameGet**](docs/StatisticsApi.md#statisticschannelsbynameget) | **GET** /statistics/channels/{name} | Load Channel Statistics
*StatisticsApi* | [**statisticsChannelsGet**](docs/StatisticsApi.md#statisticschannelsget) | **GET** /statistics/channels | List Channel Statistics
*StatisticsApi* | [**statisticsGet**](docs/StatisticsApi.md#statisticsget) | **GET** /statistics | Load Account Statistics
*SubAccountsApi* | [**subaccountsByEmailCreditsPatch**](docs/SubAccountsApi.md#subaccountsbyemailcreditspatch) | **PATCH** /subaccounts/{email}/credits | Change Subaccount Credits
*SubAccountsApi* | [**subaccountsByEmailDelete**](docs/SubAccountsApi.md#subaccountsbyemaildelete) | **DELETE** /subaccounts/{email} | Request Subaccount Deletion
*SubAccountsApi* | [**subaccountsByEmailGet**](docs/SubAccountsApi.md#subaccountsbyemailget) | **GET** /subaccounts/{email} | Load Subaccount
*SubAccountsApi* | [**subaccountsByEmailSettingsEmailPatch**](docs/SubAccountsApi.md#subaccountsbyemailsettingsemailpatch) | **PATCH** /subaccounts/{email}/settings/email | Update Subaccount Email Settings
*SubAccountsApi* | [**subaccountsGet**](docs/SubAccountsApi.md#subaccountsget) | **GET** /subaccounts | List Subaccounts
*SubAccountsApi* | [**subaccountsPost**](docs/SubAccountsApi.md#subaccountspost) | **POST** /subaccounts | Add Subaccount
*SuppressionsApi* | [**suppressionsBouncesGet**](docs/SuppressionsApi.md#suppressionsbouncesget) | **GET** /suppressions/bounces | List Bounced Suppressions
*SuppressionsApi* | [**suppressionsBouncesImportPost**](docs/SuppressionsApi.md#suppressionsbouncesimportpost) | **POST** /suppressions/bounces/import | Import Bounced Suppressions
*SuppressionsApi* | [**suppressionsBouncesPost**](docs/SuppressionsApi.md#suppressionsbouncespost) | **POST** /suppressions/bounces | Add Bounced Suppressions
*SuppressionsApi* | [**suppressionsByEmailDelete**](docs/SuppressionsApi.md#suppressionsbyemaildelete) | **DELETE** /suppressions/{email} | Delete Suppression
*SuppressionsApi* | [**suppressionsByEmailGet**](docs/SuppressionsApi.md#suppressionsbyemailget) | **GET** /suppressions/{email} | Get Suppression
*SuppressionsApi* | [**suppressionsComplaintsGet**](docs/SuppressionsApi.md#suppressionscomplaintsget) | **GET** /suppressions/complaints | List Complaint Suppressions
*SuppressionsApi* | [**suppressionsComplaintsImportPost**](docs/SuppressionsApi.md#suppressionscomplaintsimportpost) | **POST** /suppressions/complaints/import | Import Complaint Suppressions
*SuppressionsApi* | [**suppressionsComplaintsPost**](docs/SuppressionsApi.md#suppressionscomplaintspost) | **POST** /suppressions/complaints | Add Complaint Suppressions
*SuppressionsApi* | [**suppressionsGet**](docs/SuppressionsApi.md#suppressionsget) | **GET** /suppressions | List Suppressions
*SuppressionsApi* | [**suppressionsPost**](docs/SuppressionsApi.md#suppressionspost) | **POST** /suppressions | Add Suppressions
*SuppressionsApi* | [**suppressionsUnsubscribesGet**](docs/SuppressionsApi.md#suppressionsunsubscribesget) | **GET** /suppressions/unsubscribes | List Unsubscribed Suppressions
*SuppressionsApi* | [**suppressionsUnsubscribesImportPost**](docs/SuppressionsApi.md#suppressionsunsubscribesimportpost) | **POST** /suppressions/unsubscribes/import | Import Unsubscribed Suppressions
*SuppressionsApi* | [**suppressionsUnsubscribesPost**](docs/SuppressionsApi.md#suppressionsunsubscribespost) | **POST** /suppressions/unsubscribes | Add Unsubscribed Suppressions
*TemplatesApi* | [**templatesByTemplatenameDelete**](docs/TemplatesApi.md#templatesbytemplatenamedelete) | **DELETE** /templates/{templateName} | Delete Template
*TemplatesApi* | [**templatesByTemplatenameGet**](docs/TemplatesApi.md#templatesbytemplatenameget) | **GET** /templates/{templateName} | Get Template
*TemplatesApi* | [**templatesByTemplatenamePut**](docs/TemplatesApi.md#templatesbytemplatenameput) | **PUT** /templates/{templateName} | Update Template
*TemplatesApi* | [**templatesCategoriesListGet**](docs/TemplatesApi.md#templatescategorieslistget) | **GET** /templates/categories/list | List Templates by Category
*TemplatesApi* | [**templatesGet**](docs/TemplatesApi.md#templatesget) | **GET** /templates | List Templates
*TemplatesApi* | [**templatesPost**](docs/TemplatesApi.md#templatespost) | **POST** /templates | Add Template
*VerificationsApi* | [**verificationsByEmailDelete**](docs/VerificationsApi.md#verificationsbyemaildelete) | **DELETE** /verifications/{email} | Delete Email Verification
*VerificationsApi* | [**verificationsByEmailGet**](docs/VerificationsApi.md#verificationsbyemailget) | **GET** /verifications/{email} | Get Email Verification
*VerificationsApi* | [**verificationsByEmailPost**](docs/VerificationsApi.md#verificationsbyemailpost) | **POST** /verifications/{email} | Verify Email
*VerificationsApi* | [**verificationsFilesByIdDelete**](docs/VerificationsApi.md#verificationsfilesbyiddelete) | **DELETE** /verifications/files/{id} | Delete Verification File
*VerificationsApi* | [**verificationsFilesByIdDownloadGet**](docs/VerificationsApi.md#verificationsfilesbyiddownloadget) | **GET** /verifications/files/{id}/download | Get Verification File Download
*VerificationsApi* | [**verificationsFilesByIdGet**](docs/VerificationsApi.md#verificationsfilesbyidget) | **GET** /verifications/files/{id} | Get Verification File
*VerificationsApi* | [**verificationsFilesByIdResultsGet**](docs/VerificationsApi.md#verificationsfilesbyidresultsget) | **GET** /verifications/files/{id}/results | List Verification File Results
*VerificationsApi* | [**verificationsFilesByIdStartPost**](docs/VerificationsApi.md#verificationsfilesbyidstartpost) | **POST** /verifications/files/{id}/start | Start Verification File
*VerificationsApi* | [**verificationsFilesGet**](docs/VerificationsApi.md#verificationsfilesget) | **GET** /verifications/files | List Verification Files
*VerificationsApi* | [**verificationsFilesPost**](docs/VerificationsApi.md#verificationsfilespost) | **POST** /verifications/files | Upload Verification File
*VerificationsApi* | [**verificationsGet**](docs/VerificationsApi.md#verificationsget) | **GET** /verifications | List Email Verifications
*WebhooksApi* | [**webhooksByWebhookidDelete**](docs/WebhooksApi.md#webhooksbywebhookiddelete) | **DELETE** /webhooks/{webhookId} | Delete Webhook
*WebhooksApi* | [**webhooksByWebhookidGet**](docs/WebhooksApi.md#webhooksbywebhookidget) | **GET** /webhooks/{webhookId} | Load Webhook
*WebhooksApi* | [**webhooksByWebhookidPatch**](docs/WebhooksApi.md#webhooksbywebhookidpatch) | **PATCH** /webhooks/{webhookId} | Update Webhook
*WebhooksApi* | [**webhooksByWebhookidSecretRotatePost**](docs/WebhooksApi.md#webhooksbywebhookidsecretrotatepost) | **POST** /webhooks/{webhookId}/secret/rotate | Rotate Webhook Signing Secret
*WebhooksApi* | [**webhooksGet**](docs/WebhooksApi.md#webhooksget) | **GET** /webhooks | List Webhooks
*WebhooksApi* | [**webhooksPost**](docs/WebhooksApi.md#webhookspost) | **POST** /webhooks | Add Webhook

</details>
<!-- END GENERATED:api-reference -->

## Models

<!-- BEGIN GENERATED:models -->
<details>
<summary><strong>Show all 221 models</strong></summary>

 - [AccessLevel](docs/AccessLevel.md)
 - [Api5Actor](docs/Api5Actor.md)
 - [Api5AgentNote](docs/Api5AgentNote.md)
 - [Api5Blocker](docs/Api5Blocker.md)
 - [Api5DnsRecord](docs/Api5DnsRecord.md)
 - [Api5Envelope](docs/Api5Envelope.md)
 - [Api5Meta](docs/Api5Meta.md)
 - [Api5NextStep](docs/Api5NextStep.md)
 - [Api5Operation](docs/Api5Operation.md)
 - [Api5Page](docs/Api5Page.md)
 - [Api5Poll](docs/Api5Poll.md)
 - [Api5Problem](docs/Api5Problem.md)
 - [Api5RequestBody](docs/Api5RequestBody.md)
 - [Api5RequestPart](docs/Api5RequestPart.md)
 - [Api5State](docs/Api5State.md)
 - [ApiKeyChanges](docs/ApiKeyChanges.md)
 - [ApiKeyDetails](docs/ApiKeyDetails.md)
 - [ApiKeyDetailsApi5Envelope](docs/ApiKeyDetailsApi5Envelope.md)
 - [ApiKeyDetailsListApi5Envelope](docs/ApiKeyDetailsListApi5Envelope.md)
 - [ApiKeyPreset](docs/ApiKeyPreset.md)
 - [ApiKeyToAdd](docs/ApiKeyToAdd.md)
 - [BulkEmail](docs/BulkEmail.md)
 - [BulkEmailRecipient](docs/BulkEmailRecipient.md)
 - [CampaignContent](docs/CampaignContent.md)
 - [CampaignDeliveryOptimization](docs/CampaignDeliveryOptimization.md)
 - [CampaignDetails](docs/CampaignDetails.md)
 - [CampaignDetailsApi5Envelope](docs/CampaignDetailsApi5Envelope.md)
 - [CampaignDetailsListApi5Envelope](docs/CampaignDetailsListApi5Envelope.md)
 - [CampaignOptions](docs/CampaignOptions.md)
 - [CampaignRecipients](docs/CampaignRecipients.md)
 - [CampaignSplitOptimization](docs/CampaignSplitOptimization.md)
 - [CampaignSplitOptions](docs/CampaignSplitOptions.md)
 - [CampaignStatus](docs/CampaignStatus.md)
 - [CampaignToSave](docs/CampaignToSave.md)
 - [CampaignUtm](docs/CampaignUtm.md)
 - [ChannelStatisticsSummary](docs/ChannelStatisticsSummary.md)
 - [ChannelStatisticsSummaryApi5Envelope](docs/ChannelStatisticsSummaryApi5Envelope.md)
 - [ChannelStatisticsSummaryListApi5Envelope](docs/ChannelStatisticsSummaryListApi5Envelope.md)
 - [ConsentTracking](docs/ConsentTracking.md)
 - [ContactActivity](docs/ContactActivity.md)
 - [ContactAddOutcome](docs/ContactAddOutcome.md)
 - [ContactAddition](docs/ContactAddition.md)
 - [ContactAdditions](docs/ContactAdditions.md)
 - [ContactAdditionsApi5Envelope](docs/ContactAdditionsApi5Envelope.md)
 - [ContactChanges](docs/ContactChanges.md)
 - [ContactConsent](docs/ContactConsent.md)
 - [ContactCustomField](docs/ContactCustomField.md)
 - [ContactDeleteOutcome](docs/ContactDeleteOutcome.md)
 - [ContactDeletion](docs/ContactDeletion.md)
 - [ContactDeletions](docs/ContactDeletions.md)
 - [ContactDeletionsApi5Envelope](docs/ContactDeletionsApi5Envelope.md)
 - [ContactDetails](docs/ContactDetails.md)
 - [ContactDetailsApi5Envelope](docs/ContactDetailsApi5Envelope.md)
 - [ContactDetailsListApi5Envelope](docs/ContactDetailsListApi5Envelope.md)
 - [ContactExport](docs/ContactExport.md)
 - [ContactExportApi5Envelope](docs/ContactExportApi5Envelope.md)
 - [ContactExportCompressionFormat](docs/ContactExportCompressionFormat.md)
 - [ContactExportFileFormat](docs/ContactExportFileFormat.md)
 - [ContactExportStatus](docs/ContactExportStatus.md)
 - [ContactExportStatusApi5Envelope](docs/ContactExportStatusApi5Envelope.md)
 - [ContactHistoryEvent](docs/ContactHistoryEvent.md)
 - [ContactHistoryEventListApi5Envelope](docs/ContactHistoryEventListApi5Envelope.md)
 - [ContactHistoryEventType](docs/ContactHistoryEventType.md)
 - [ContactImport](docs/ContactImport.md)
 - [ContactImportApi5Envelope](docs/ContactImportApi5Envelope.md)
 - [ContactImportFromUrl](docs/ContactImportFromUrl.md)
 - [ContactSelectionByEmails](docs/ContactSelectionByEmails.md)
 - [ContactSelectionByRule](docs/ContactSelectionByRule.md)
 - [ContactSource](docs/ContactSource.md)
 - [ContactStatus](docs/ContactStatus.md)
 - [ContactToAdd](docs/ContactToAdd.md)
 - [ContactsDeleted](docs/ContactsDeleted.md)
 - [ContactsDeletedApi5Envelope](docs/ContactsDeletedApi5Envelope.md)
 - [ContactsToAdd](docs/ContactsToAdd.md)
 - [CreditChange](docs/CreditChange.md)
 - [DomainBounces](docs/DomainBounces.md)
 - [DomainCertificate](docs/DomainCertificate.md)
 - [DomainCertificateStatus](docs/DomainCertificateStatus.md)
 - [DomainDetails](docs/DomainDetails.md)
 - [DomainDetailsApi5Envelope](docs/DomainDetailsApi5Envelope.md)
 - [DomainDetailsListApi5Envelope](docs/DomainDetailsListApi5Envelope.md)
 - [DomainDkimRecord](docs/DomainDkimRecord.md)
 - [DomainDkimRecordApi5Envelope](docs/DomainDkimRecordApi5Envelope.md)
 - [DomainDnsChecks](docs/DomainDnsChecks.md)
 - [DomainRestriction](docs/DomainRestriction.md)
 - [DomainRestrictionApi5Envelope](docs/DomainRestrictionApi5Envelope.md)
 - [DomainToAdd](docs/DomainToAdd.md)
 - [DomainToUpdate](docs/DomainToUpdate.md)
 - [DomainTracking](docs/DomainTracking.md)
 - [DomainTrackingStatus](docs/DomainTrackingStatus.md)
 - [DomainTrackingType](docs/DomainTrackingType.md)
 - [EmailBodyPart](docs/EmailBodyPart.md)
 - [EmailBodyType](docs/EmailBodyType.md)
 - [EmailContent](docs/EmailContent.md)
 - [EmailEncoding](docs/EmailEncoding.md)
 - [EmailFailureReason](docs/EmailFailureReason.md)
 - [EmailHeader](docs/EmailHeader.md)
 - [EmailMergeField](docs/EmailMergeField.md)
 - [EmailMessage](docs/EmailMessage.md)
 - [EmailMessageApi5Envelope](docs/EmailMessageApi5Envelope.md)
 - [EmailMessageAttachment](docs/EmailMessageAttachment.md)
 - [EmailMessageStatus](docs/EmailMessageStatus.md)
 - [EmailOptions](docs/EmailOptions.md)
 - [EmailPredictedVerificationStatus](docs/EmailPredictedVerificationStatus.md)
 - [EmailRecipientFailure](docs/EmailRecipientFailure.md)
 - [EmailSendResult](docs/EmailSendResult.md)
 - [EmailSendResultApi5Envelope](docs/EmailSendResultApi5Envelope.md)
 - [EmailSettings](docs/EmailSettings.md)
 - [EmailSettingsChanges](docs/EmailSettingsChanges.md)
 - [EmailTransactionProgress](docs/EmailTransactionProgress.md)
 - [EmailTransactionRecipients](docs/EmailTransactionRecipients.md)
 - [EmailTransactionStatus](docs/EmailTransactionStatus.md)
 - [EmailTransactionStatusApi5Envelope](docs/EmailTransactionStatusApi5Envelope.md)
 - [EmailUtm](docs/EmailUtm.md)
 - [EmailVerification](docs/EmailVerification.md)
 - [EmailVerificationApi5Envelope](docs/EmailVerificationApi5Envelope.md)
 - [EmailVerificationListApi5Envelope](docs/EmailVerificationListApi5Envelope.md)
 - [EmailVerificationStatus](docs/EmailVerificationStatus.md)
 - [EmailsToSuppress](docs/EmailsToSuppress.md)
 - [EventDetails](docs/EventDetails.md)
 - [EventDetailsListApi5Envelope](docs/EventDetailsListApi5Envelope.md)
 - [EventExport](docs/EventExport.md)
 - [EventExportApi5Envelope](docs/EventExportApi5Envelope.md)
 - [EventExportCompressionFormat](docs/EventExportCompressionFormat.md)
 - [EventExportFileFormat](docs/EventExportFileFormat.md)
 - [EventExportStatus](docs/EventExportStatus.md)
 - [EventExportStatusApi5Envelope](docs/EventExportStatusApi5Envelope.md)
 - [EventHorizon](docs/EventHorizon.md)
 - [EventMessageCategory](docs/EventMessageCategory.md)
 - [EventOrderBy](docs/EventOrderBy.md)
 - [EventType](docs/EventType.md)
 - [InboundAction](docs/InboundAction.md)
 - [InboundFilterType](docs/InboundFilterType.md)
 - [InboundRouteChanges](docs/InboundRouteChanges.md)
 - [InboundRouteDetails](docs/InboundRouteDetails.md)
 - [InboundRouteDetailsApi5Envelope](docs/InboundRouteDetailsApi5Envelope.md)
 - [InboundRouteDetailsListApi5Envelope](docs/InboundRouteDetailsListApi5Envelope.md)
 - [InboundRouteOrder](docs/InboundRouteOrder.md)
 - [InboundRouteToAdd](docs/InboundRouteToAdd.md)
 - [ListChanges](docs/ListChanges.md)
 - [ListContactChange](docs/ListContactChange.md)
 - [ListContactChanges](docs/ListContactChanges.md)
 - [ListContactChangesApi5Envelope](docs/ListContactChangesApi5Envelope.md)
 - [ListContactEmails](docs/ListContactEmails.md)
 - [ListContactOutcome](docs/ListContactOutcome.md)
 - [ListContactRule](docs/ListContactRule.md)
 - [ListDetails](docs/ListDetails.md)
 - [ListDetailsApi5Envelope](docs/ListDetailsApi5Envelope.md)
 - [ListDetailsListApi5Envelope](docs/ListDetailsListApi5Envelope.md)
 - [ListToAdd](docs/ListToAdd.md)
 - [ListedTemplateScope](docs/ListedTemplateScope.md)
 - [MergeFileEmail](docs/MergeFileEmail.md)
 - [MessageEvent](docs/MessageEvent.md)
 - [MessageEventHistory](docs/MessageEventHistory.md)
 - [MessageEventHistoryApi5Envelope](docs/MessageEventHistoryApi5Envelope.md)
 - [NewApiKey](docs/NewApiKey.md)
 - [NewApiKeyApi5Envelope](docs/NewApiKeyApi5Envelope.md)
 - [NewSmtpCredential](docs/NewSmtpCredential.md)
 - [NewSmtpCredentialApi5Envelope](docs/NewSmtpCredentialApi5Envelope.md)
 - [SegmentChanges](docs/SegmentChanges.md)
 - [SegmentDetails](docs/SegmentDetails.md)
 - [SegmentDetailsApi5Envelope](docs/SegmentDetailsApi5Envelope.md)
 - [SegmentDetailsListApi5Envelope](docs/SegmentDetailsListApi5Envelope.md)
 - [SegmentToAdd](docs/SegmentToAdd.md)
 - [SmtpCredentialChanges](docs/SmtpCredentialChanges.md)
 - [SmtpCredentialDetails](docs/SmtpCredentialDetails.md)
 - [SmtpCredentialDetailsApi5Envelope](docs/SmtpCredentialDetailsApi5Envelope.md)
 - [SmtpCredentialDetailsListApi5Envelope](docs/SmtpCredentialDetailsListApi5Envelope.md)
 - [SmtpCredentialToAdd](docs/SmtpCredentialToAdd.md)
 - [StatisticsSummary](docs/StatisticsSummary.md)
 - [StatisticsSummaryApi5Envelope](docs/StatisticsSummaryApi5Envelope.md)
 - [StoredFile](docs/StoredFile.md)
 - [StoredFileApi5Envelope](docs/StoredFileApi5Envelope.md)
 - [StoredFileListApi5Envelope](docs/StoredFileListApi5Envelope.md)
 - [SubaccountCreated](docs/SubaccountCreated.md)
 - [SubaccountCreatedApi5Envelope](docs/SubaccountCreatedApi5Envelope.md)
 - [SubaccountDetails](docs/SubaccountDetails.md)
 - [SubaccountDetailsApi5Envelope](docs/SubaccountDetailsApi5Envelope.md)
 - [SubaccountDetailsListApi5Envelope](docs/SubaccountDetailsListApi5Envelope.md)
 - [SubaccountStatus](docs/SubaccountStatus.md)
 - [SubaccountToAdd](docs/SubaccountToAdd.md)
 - [Suppression](docs/Suppression.md)
 - [SuppressionApi5Envelope](docs/SuppressionApi5Envelope.md)
 - [SuppressionImport](docs/SuppressionImport.md)
 - [SuppressionImportApi5Envelope](docs/SuppressionImportApi5Envelope.md)
 - [SuppressionListApi5Envelope](docs/SuppressionListApi5Envelope.md)
 - [SuppressionType](docs/SuppressionType.md)
 - [SuppressionsAdded](docs/SuppressionsAdded.md)
 - [SuppressionsAddedApi5Envelope](docs/SuppressionsAddedApi5Envelope.md)
 - [SuppressionsToAdd](docs/SuppressionsToAdd.md)
 - [TemplateBodyPart](docs/TemplateBodyPart.md)
 - [TemplateBodyType](docs/TemplateBodyType.md)
 - [TemplateCategoryItem](docs/TemplateCategoryItem.md)
 - [TemplateCategoryItemListApi5Envelope](docs/TemplateCategoryItemListApi5Envelope.md)
 - [TemplateDetails](docs/TemplateDetails.md)
 - [TemplateDetailsApi5Envelope](docs/TemplateDetailsApi5Envelope.md)
 - [TemplateDetailsListApi5Envelope](docs/TemplateDetailsListApi5Envelope.md)
 - [TemplateListCategory](docs/TemplateListCategory.md)
 - [TemplateScope](docs/TemplateScope.md)
 - [TemplateToSave](docs/TemplateToSave.md)
 - [TemplateType](docs/TemplateType.md)
 - [TransactionalEmail](docs/TransactionalEmail.md)
 - [TransactionalEmailRecipients](docs/TransactionalEmailRecipients.md)
 - [VerificationFile](docs/VerificationFile.md)
 - [VerificationFileApi5Envelope](docs/VerificationFileApi5Envelope.md)
 - [VerificationFileDownload](docs/VerificationFileDownload.md)
 - [VerificationFileDownloadApi5Envelope](docs/VerificationFileDownloadApi5Envelope.md)
 - [VerificationFileListApi5Envelope](docs/VerificationFileListApi5Envelope.md)
 - [VerificationFileStart](docs/VerificationFileStart.md)
 - [VerificationFileStartApi5Envelope](docs/VerificationFileStartApi5Envelope.md)
 - [VerificationFileState](docs/VerificationFileState.md)
 - [VerificationFileUpload](docs/VerificationFileUpload.md)
 - [WebhookChanges](docs/WebhookChanges.md)
 - [WebhookDelivery](docs/WebhookDelivery.md)
 - [WebhookDetails](docs/WebhookDetails.md)
 - [WebhookDetailsApi5Envelope](docs/WebhookDetailsApi5Envelope.md)
 - [WebhookDetailsListApi5Envelope](docs/WebhookDetailsListApi5Envelope.md)
 - [WebhookEventChanges](docs/WebhookEventChanges.md)
 - [WebhookEvents](docs/WebhookEvents.md)
 - [WebhookEventsToAdd](docs/WebhookEventsToAdd.md)
 - [WebhookToAdd](docs/WebhookToAdd.md)

</details>
<!-- END GENERATED:models -->

## Versioning

<!-- BEGIN GENERATED:versioning -->
The client follows the Elastic Email API v5. Versions and release notes are listed in [GitHub Releases](https://github.com/ElasticEmail/elasticemail-bash/releases). The current version is in the [`VERSION`](VERSION) file.

<details>
<summary>Build details</summary>

- API version: 5.0.0
- SDK version: 5.0.0
- Generator version: 7.27.0
- Build package: `org.openapitools.codegen.languages.BashClientCodegen`

</details>
<!-- END GENERATED:versioning -->

## Contributing

<!-- BEGIN GENERATED:contributing -->
Contributions are welcome! Most of this client is generated from the Elastic Email OpenAPI specification, so please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

- 🐛 [Report a bug](https://github.com/ElasticEmail/elasticemail-bash/issues/new?template=bug_report.md)
- 💡 [Request a feature](https://github.com/ElasticEmail/elasticemail-bash/issues/new?template=feature_request.md)
- 🔒 [Report a security issue](SECURITY.md)

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).
<!-- END GENERATED:contributing -->

## Support

<!-- BEGIN GENERATED:support -->
> [!IMPORTANT]
> The fastest way to get help is the **chat widget on [elasticemail.com](https://elasticemail.com)**. Our support team can help with your account, sending, deliverability and API questions.

- 💬 [Chat with support on elasticemail.com](https://elasticemail.com) (preferred)
- 📚 [API documentation](https://docs.elasticemail.com/docs/api-reference/v5)
- 🧪 [Examples repository](https://github.com/ElasticEmail/elasticemail-examples)
- 🐛 [GitHub issues](https://github.com/ElasticEmail/elasticemail-bash/issues), for bugs in this SDK only
<!-- END GENERATED:support -->

## License

<!-- BEGIN GENERATED:license -->
Released under the [MIT License](LICENSE). Copyright © 2021–2026 Elastic Email.
<!-- END GENERATED:license -->
