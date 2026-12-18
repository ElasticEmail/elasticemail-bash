# SuppressionsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**suppressionsBouncesGet**](SuppressionsApi.md#suppressionsBouncesGet) | **GET** /suppressions/bounces | List Bounced Suppressions
[**suppressionsBouncesImportPost**](SuppressionsApi.md#suppressionsBouncesImportPost) | **POST** /suppressions/bounces/import | Import Bounced Suppressions
[**suppressionsBouncesPost**](SuppressionsApi.md#suppressionsBouncesPost) | **POST** /suppressions/bounces | Add Bounced Suppressions
[**suppressionsByEmailDelete**](SuppressionsApi.md#suppressionsByEmailDelete) | **DELETE** /suppressions/{email} | Delete Suppression
[**suppressionsByEmailGet**](SuppressionsApi.md#suppressionsByEmailGet) | **GET** /suppressions/{email} | Get Suppression
[**suppressionsComplaintsGet**](SuppressionsApi.md#suppressionsComplaintsGet) | **GET** /suppressions/complaints | List Complaint Suppressions
[**suppressionsComplaintsImportPost**](SuppressionsApi.md#suppressionsComplaintsImportPost) | **POST** /suppressions/complaints/import | Import Complaint Suppressions
[**suppressionsComplaintsPost**](SuppressionsApi.md#suppressionsComplaintsPost) | **POST** /suppressions/complaints | Add Complaint Suppressions
[**suppressionsGet**](SuppressionsApi.md#suppressionsGet) | **GET** /suppressions | List Suppressions
[**suppressionsPost**](SuppressionsApi.md#suppressionsPost) | **POST** /suppressions | Add Suppressions
[**suppressionsUnsubscribesGet**](SuppressionsApi.md#suppressionsUnsubscribesGet) | **GET** /suppressions/unsubscribes | List Unsubscribed Suppressions
[**suppressionsUnsubscribesImportPost**](SuppressionsApi.md#suppressionsUnsubscribesImportPost) | **POST** /suppressions/unsubscribes/import | Import Unsubscribed Suppressions
[**suppressionsUnsubscribesPost**](SuppressionsApi.md#suppressionsUnsubscribesPost) | **POST** /suppressions/unsubscribes | Add Unsubscribed Suppressions



## suppressionsBouncesGet

List Bounced Suppressions

Returns recipients whose delivery permanently bounced. Required Access Level: ViewContacts, ViewSuppressions

### Example

```bash
ElasticEmail suppressionsBouncesGet  search=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **search** | **string** | Optional text in the recipient address. | [optional] [default to null]
 **limit** | **integer** | How many suppressions to return. | [optional] [default to 50]
 **offset** | **integer** | How many suppressions to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsBouncesImportPost

Import Bounced Suppressions

Imports a file of recipients whose delivery permanently bounced. Send the file as the raw request body. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsBouncesImportPost Content-Disposition:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **binary** | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body. |
 **contentDisposition** | **string** | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name). | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionImportApi5Envelope**](SuppressionImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsBouncesPost

Add Bounced Suppressions

Suppresses up to 1,000 recipients whose delivery permanently bounced. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsBouncesPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailsToSuppress** | [**EmailsToSuppress**](EmailsToSuppress.md) | Addresses to suppress. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsByEmailDelete

Delete Suppression

Removes one suppressed recipient after the caller confirms a person has approved removal for its particular reason. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsByEmailDelete email=value  humanApproved=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | Suppressed email address to remove. | [default to null]
 **humanApproved** | **boolean** | Set to true only after a person has approved removal after inspecting the suppression. This confirmation is not independently verifiable by the API. | [optional] [default to false]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionApi5Envelope**](SuppressionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsByEmailGet

Get Suppression

Returns why one recipient is suppressed and whether a person may decide to remove it. Required Access Level: ViewContacts, ViewSuppressions

### Example

```bash
ElasticEmail suppressionsByEmailGet email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | Suppressed email address. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionApi5Envelope**](SuppressionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsComplaintsGet

List Complaint Suppressions

Returns recipients who reported email as spam or abuse. Required Access Level: ViewContacts, ViewSuppressions

### Example

```bash
ElasticEmail suppressionsComplaintsGet  search=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **search** | **string** | Optional text in the recipient address. | [optional] [default to null]
 **limit** | **integer** | How many suppressions to return. | [optional] [default to 50]
 **offset** | **integer** | How many suppressions to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsComplaintsImportPost

Import Complaint Suppressions

Imports a file of recipients who reported email as spam or abuse. Send the file as the raw request body. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsComplaintsImportPost Content-Disposition:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **binary** | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body. |
 **contentDisposition** | **string** | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name). | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionImportApi5Envelope**](SuppressionImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsComplaintsPost

Add Complaint Suppressions

Suppresses up to 1,000 recipients who reported email as spam or abuse. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsComplaintsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailsToSuppress** | [**EmailsToSuppress**](EmailsToSuppress.md) | Addresses to suppress. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsGet

List Suppressions

Returns suppressed recipients on the account, regardless of their suppression reason. Required Access Level: ViewContacts, ViewSuppressions

### Example

```bash
ElasticEmail suppressionsGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | How many suppressions to return. | [optional] [default to 50]
 **offset** | **integer** | How many suppressions to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsPost

Add Suppressions

Suppresses up to 1,000 recipients for one specified reason. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **suppressionsToAdd** | [**SuppressionsToAdd**](SuppressionsToAdd.md) | Addresses and the reason to suppress them. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsUnsubscribesGet

List Unsubscribed Suppressions

Returns recipients who opted out of email. Required Access Level: ViewContacts, ViewSuppressions

### Example

```bash
ElasticEmail suppressionsUnsubscribesGet  search=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **search** | **string** | Optional text in the recipient address. | [optional] [default to null]
 **limit** | **integer** | How many suppressions to return. | [optional] [default to 50]
 **offset** | **integer** | How many suppressions to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsUnsubscribesImportPost

Import Unsubscribed Suppressions

Imports a file of recipients who opted out of email. Send the file as the raw request body. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsUnsubscribesImportPost Content-Disposition:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **binary** | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body. |
 **contentDisposition** | **string** | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name). | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionImportApi5Envelope**](SuppressionImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## suppressionsUnsubscribesPost

Add Unsubscribed Suppressions

Suppresses up to 1,000 recipients who opted out of email. Required Access Level: ModifyContacts, ModifySuppressions

### Example

```bash
ElasticEmail suppressionsUnsubscribesPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailsToSuppress** | [**EmailsToSuppress**](EmailsToSuppress.md) | Addresses to suppress. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

