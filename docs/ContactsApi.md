# ContactsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contactsByEmailDelete**](ContactsApi.md#contactsByEmailDelete) | **DELETE** /contacts/{email} | Delete Contact
[**contactsByEmailGet**](ContactsApi.md#contactsByEmailGet) | **GET** /contacts/{email} | Get Contact
[**contactsByEmailHistoryGet**](ContactsApi.md#contactsByEmailHistoryGet) | **GET** /contacts/{email}/history | Load Contact History
[**contactsByEmailPatch**](ContactsApi.md#contactsByEmailPatch) | **PATCH** /contacts/{email} | Update Contact
[**contactsDeleteByRulePost**](ContactsApi.md#contactsDeleteByRulePost) | **POST** /contacts/delete/by-rule | Delete Contacts by Rule
[**contactsDeletePost**](ContactsApi.md#contactsDeletePost) | **POST** /contacts/delete | Delete Contacts
[**contactsExportAllPost**](ContactsApi.md#contactsExportAllPost) | **POST** /contacts/export/all | Export All Contacts
[**contactsExportByIdStatusGet**](ContactsApi.md#contactsExportByIdStatusGet) | **GET** /contacts/export/{id}/status | Get Contact Export Status
[**contactsExportByRulePost**](ContactsApi.md#contactsExportByRulePost) | **POST** /contacts/export/by-rule | Export Contacts by Rule
[**contactsExportPost**](ContactsApi.md#contactsExportPost) | **POST** /contacts/export | Export Contacts
[**contactsGet**](ContactsApi.md#contactsGet) | **GET** /contacts | List Contacts
[**contactsImportFromUrlPost**](ContactsApi.md#contactsImportFromUrlPost) | **POST** /contacts/import/from-url | Import Contacts from URL
[**contactsImportPost**](ContactsApi.md#contactsImportPost) | **POST** /contacts/import | Import Contacts
[**contactsPost**](ContactsApi.md#contactsPost) | **POST** /contacts | Add Contacts



## contactsByEmailDelete

Delete Contact

Deletes a contact and returns it as it was. The contact leaves its automations, and email still waiting to be sent to it is cancelled. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsByEmailDelete email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The contact's email address. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactDetailsApi5Envelope**](ContactDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsByEmailGet

Get Contact

Returns one contact, with the reasons its status stops marketing or transactional email, if it does. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail contactsByEmailGet email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The contact's email address. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactDetailsApi5Envelope**](ContactDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsByEmailHistoryGet

Load Contact History

Returns a contact's history, newest first: opens, clicks, bounces, unsubscribes, status changes and the like. The account keeps it only while its contact history option is on. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail contactsByEmailHistoryGet email=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The contact's email address. | [default to null]
 **limit** | **integer** | How many events to return. | [optional] [default to 50]
 **offset** | **integer** | How many events to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactHistoryEventListApi5Envelope**](ContactHistoryEventListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsByEmailPatch

Update Contact

Changes a contact's first name, last name or custom field values. Only the fields given change: a field left out keeps its value, and an empty value clears it. Custom fields the account does not have are ignored, and a note names them. The status and consent do not change here. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsByEmailPatch email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The contact's email address. | [default to null]
 **contactChanges** | [**ContactChanges**](ContactChanges.md) | The fields to change. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactDetailsApi5Envelope**](ContactDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsDeleteByRulePost

Delete Contacts by Rule

Deletes the contacts that match a rule, and returns how many it deleted. The rule needs at least one complete condition; no operation deletes every contact. Deleted contacts leave their automations, but email already waiting to be sent to them is still sent; delete contacts by address to cancel it. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsDeleteByRulePost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contactSelectionByRule** | [**ContactSelectionByRule**](ContactSelectionByRule.md) | The rule that selects the contacts to delete. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactsDeletedApi5Envelope**](ContactsDeletedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsDeletePost

Delete Contacts

Deletes contacts by address, up to 1,000. The response says, for each address, whether its contact was deleted or does not exist. Deleted contacts leave their automations. Email still waiting to be sent to every address given is cancelled, whether or not the account has a contact with it. No operation deletes every contact. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsDeletePost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contactSelectionByEmails** | [**ContactSelectionByEmails**](ContactSelectionByEmails.md) | Addresses of the contacts to delete. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactDeletionsApi5Envelope**](ContactDeletionsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsExportAllPost

Export All Contacts

Starts an export of every contact on the account to a file. Poll the export's status until it is Ready, then download the file. Required Access Level: Export

### Example

```bash
ElasticEmail contactsExportAllPost  fileFormat=value  compressionFormat=value  fileName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileFormat** | [**ContactExportFileFormat**](.md) | The file's format. | [optional] [default to Csv]
 **compressionFormat** | [**ContactExportCompressionFormat**](.md) | The file's compression. | [optional] [default to None]
 **fileName** | **string** | The file's name; the format's extension is added when missing. contacts.csv, for example, when left out. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactExportApi5Envelope**](ContactExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsExportByIdStatusGet

Get Contact Export Status

Returns where a contact export is. Its file can be downloaded once it is Ready. Required Access Level: Export

### Example

```bash
ElasticEmail contactsExportByIdStatusGet id=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **string** | The export's id, as the export operation returned it. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactExportStatusApi5Envelope**](ContactExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsExportByRulePost

Export Contacts by Rule

Starts an export of the contacts that match a rule to a file. The rule needs at least one complete condition; to export every contact, use the operation for all contacts. Poll the export's status until it is Ready, then download the file. Required Access Level: Export

### Example

```bash
ElasticEmail contactsExportByRulePost  fileFormat=value  compressionFormat=value  fileName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contactSelectionByRule** | [**ContactSelectionByRule**](ContactSelectionByRule.md) | The rule that selects the contacts to export. |
 **fileFormat** | [**ContactExportFileFormat**](.md) | The file's format. | [optional] [default to Csv]
 **compressionFormat** | [**ContactExportCompressionFormat**](.md) | The file's compression. | [optional] [default to None]
 **fileName** | **string** | The file's name; the format's extension is added when missing. contacts.csv, for example, when left out. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactExportApi5Envelope**](ContactExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsExportPost

Export Contacts

Starts an export of contacts given by address, up to 1,000, to a file. Poll the export's status until it is Ready, then download the file. Required Access Level: Export

### Example

```bash
ElasticEmail contactsExportPost  fileFormat=value  compressionFormat=value  fileName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contactSelectionByEmails** | [**ContactSelectionByEmails**](ContactSelectionByEmails.md) | Addresses of the contacts to export. |
 **fileFormat** | [**ContactExportFileFormat**](.md) | The file's format. | [optional] [default to Csv]
 **compressionFormat** | [**ContactExportCompressionFormat**](.md) | The file's compression. | [optional] [default to None]
 **fileName** | **string** | The file's name; the format's extension is added when missing. contacts.csv, for example, when left out. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactExportApi5Envelope**](ContactExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsGet

List Contacts

Returns the account's contacts, newest first. Each contact says why its status stops marketing or transactional email, if it does. Pages reach 100,000 contacts deep (offset + limit); export the contacts to read further. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail contactsGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | How many contacts to return. | [optional] [default to 50]
 **offset** | **integer** | How many contacts to skip. offset + limit can be at most 100,000. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactDetailsListApi5Envelope**](ContactDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsImportFromUrlPost

Import Contacts from URL

Imports contacts from a CSV file, or from a ZIP archive holding one, that the service downloads from a public http or https URL, in the background. The file needs an Email column; its other columns that match contact fields are saved too. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsImportFromUrlPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contactImportFromUrl** | [**ContactImportFromUrl**](ContactImportFromUrl.md) | Where to download the file from, and the list to add its contacts to. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactImportApi5Envelope**](ContactImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsImportPost

Import Contacts

Imports contacts from a CSV file, or from a ZIP archive holding one, sent as the raw request body with its name in Content-Disposition, such as attachment; filename=\"contacts.csv\". The file needs an Email column; its other columns that match contact fields are saved too. The contacts are saved before the response. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsImportPost Content-Disposition:value  listName=value  encodingName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **binary** | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. The file to import, sent as the whole body. |
 **contentDisposition** | **string** | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name). | [optional] [default to null]
 **listName** | **string** | The exact name of an existing list to add the contacts to. Leave out to add them to no list. | [optional] [default to null]
 **encodingName** | **string** | The file's text encoding, such as utf-8 or iso-8859-1; utf-8 when left out. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactImportApi5Envelope**](ContactImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contactsPost

Add Contacts

Adds up to 1,000 contacts, or updates the account's contacts that already have these addresses, and returns once they are saved. The response gives each contact as stored, and says whether it was created, updated, or kept the status it had: an existing contact's status changes only from Active, Engaged or Transactional to a status that stops some email, and a deleted contact comes back under the same rule. As in v4, an existing contact is replaced with the values given: its names, custom fields and consent that the request leaves out are cleared. To change only some fields of a contact, update it instead. Engaged, Bounced and NotConfirmed are refused for every contact, and so is an address the contact database would take for a stored contact's address with other accents. Custom fields the account does not have are ignored, and a note names them. A custom-field value its field cannot hold (one of the wrong type, or one too long) is refused when one contact is sent; when more are sent it is stored blank, or cut to the field's length, as in v4, and the response gives the contact as stored. Contacts that join a list start its on-add campaigns and automations. On an account that sells paid newsletters, an existing contact left with the status Transactional, Inactive, Unsubscribed or Abuse, given or kept, has its paid subscriptions cancelled. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail contactsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contactsToAdd** | [**ContactsToAdd**](ContactsToAdd.md) | The contacts to add, and the lists to add them to. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactAdditionsApi5Envelope**](ContactAdditionsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

