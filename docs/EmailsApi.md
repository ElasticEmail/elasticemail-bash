# EmailsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**emailsByMessageidViewGet**](EmailsApi.md#emailsByMessageidViewGet) | **GET** /emails/{messageId}/view | View Email
[**emailsByTransactionidStatusGet**](EmailsApi.md#emailsByTransactionidStatusGet) | **GET** /emails/{transactionId}/status | Get Send Status
[**emailsMergeFilePost**](EmailsApi.md#emailsMergeFilePost) | **POST** /emails/merge-file | Send Email To A CSV File
[**emailsPost**](EmailsApi.md#emailsPost) | **POST** /emails | Send Bulk Email
[**emailsTransactionalPost**](EmailsApi.md#emailsTransactionalPost) | **POST** /emails/transactional | Send Transactional Email
[**emailsTransactionalWithAttachmentsPost**](EmailsApi.md#emailsTransactionalWithAttachmentsPost) | **POST** /emails/transactional/with-attachments | Send Transactional Email With Attachments
[**emailsWithAttachmentsPost**](EmailsApi.md#emailsWithAttachmentsPost) | **POST** /emails/with-attachments | Send Bulk Email With Attachments



## emailsByMessageidViewGet

View Email

Returns one sent email: its content, the files it carried and what happened to it. The content of older emails is no longer kept. Required Access Level: ViewReports

### Example

```bash
ElasticEmail emailsByMessageidViewGet messageId=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageId** | **string** | The email's message id, as a single-recipient send or the status operation returns it. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailMessageApi5Envelope**](EmailMessageApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## emailsByTransactionidStatusGet

Get Send Status

Says what has happened to a send: how far it has got, how many emails were delivered, and which recipients were not delivered and why. While the send is still going, the response's poll says when to ask again. Required Access Level: ViewReports

### Example

```bash
ElasticEmail emailsByTransactionidStatusGet transactionId=value  includeRecipients=value  includeMessageIds=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **transactionId** | **string** | The TransactionId the send returned. | [default to null]
 **includeRecipients** | **boolean** | Whether to list the addresses behind each count. | [optional] [default to false]
 **includeMessageIds** | **boolean** | Whether to list the message id of every email in the send. | [optional] [default to false]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailTransactionStatusApi5Envelope**](EmailTransactionStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## emailsMergeFilePost

Send Email To A CSV File

Sends the email separately to each recipient listed in a CSV file sent with the request, each copy merged with the fields of the recipient's row. The CSV is the 'files' part whose file name the message gives as MergeFileName; any other files are attached. The response says the send was accepted; follow its poll to learn whether it was delivered. Send the request as multipart/form-data, not JSON: first a 'message' part holding the JSON metadata, then one 'files' part per file, carrying the file's raw bytes rather than base64. Required Access Level: SendHttp

### Example

```bash
ElasticEmail emailsMergeFilePost Idempotency-Key:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **message** | [**MergeFileEmail**](MergeFileEmail.md) |  | [default to null]
 **files** | **array[binary]** | The CSV of recipients, then any files to attach, one part per file, each with a file name. | [default to null]
 **idempotencyKey** | **string** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## emailsPost

Send Bulk Email

Sends the email separately to each recipient, each copy merged with that recipient's fields. The response says the send was accepted; follow its poll to learn whether it was delivered. To attach files sent with the request, use /emails/with-attachments, which takes the same message as multipart/form-data. Required Access Level: SendHttp

### Example

```bash
ElasticEmail emailsPost Idempotency-Key:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bulkEmail** | [**BulkEmail**](BulkEmail.md) | The email to send. |
 **idempotencyKey** | **string** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## emailsTransactionalPost

Send Transactional Email

Sends one email to a few recipients who all see one another. The response says the send was accepted; follow its poll to learn whether it was delivered. To attach files sent with the request, use the operation at /emails/transactional/with-attachments, which takes the same message as multipart/form-data. Required Access Level: SendHttp

### Example

```bash
ElasticEmail emailsTransactionalPost Idempotency-Key:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **transactionalEmail** | [**TransactionalEmail**](TransactionalEmail.md) | The email to send. |
 **idempotencyKey** | **string** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## emailsTransactionalWithAttachmentsPost

Send Transactional Email With Attachments

Sends one email to a few recipients who all see one another, with files attached. The response says the send was accepted; follow its poll to learn whether it was delivered. Without files to send, use /emails/transactional, which takes the same message as JSON. Send the request as multipart/form-data, not JSON: first a 'message' part holding the JSON metadata, then one 'attachments' part per file, carrying the file's raw bytes rather than base64. Required Access Level: SendHttp

### Example

```bash
ElasticEmail emailsTransactionalWithAttachmentsPost Idempotency-Key:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **message** | [**TransactionalEmail**](TransactionalEmail.md) |  | [default to null]
 **attachments** | **array[binary]** | The files to attach, one part per file, each with a file name. | [default to null]
 **idempotencyKey** | **string** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## emailsWithAttachmentsPost

Send Bulk Email With Attachments

Sends the email separately to each recipient, each copy merged with that recipient's fields, with files attached. The response says the send was accepted; follow its poll to learn whether it was delivered. Without files to send, use /emails, which takes the same message as JSON. Send the request as multipart/form-data, not JSON: first a 'message' part holding the JSON metadata, then one 'attachments' part per file, carrying the file's raw bytes rather than base64. Required Access Level: SendHttp

### Example

```bash
ElasticEmail emailsWithAttachmentsPost Idempotency-Key:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **message** | [**BulkEmail**](BulkEmail.md) |  | [default to null]
 **attachments** | **array[binary]** | The files to attach, one part per file, each with a file name. | [default to null]
 **idempotencyKey** | **string** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

