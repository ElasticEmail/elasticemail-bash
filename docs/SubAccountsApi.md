# SubAccountsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**subaccountsByEmailCreditsPatch**](SubAccountsApi.md#subaccountsByEmailCreditsPatch) | **PATCH** /subaccounts/{email}/credits | Change Subaccount Credits
[**subaccountsByEmailDelete**](SubAccountsApi.md#subaccountsByEmailDelete) | **DELETE** /subaccounts/{email} | Request Subaccount Deletion
[**subaccountsByEmailGet**](SubAccountsApi.md#subaccountsByEmailGet) | **GET** /subaccounts/{email} | Load Subaccount
[**subaccountsByEmailSettingsEmailPatch**](SubAccountsApi.md#subaccountsByEmailSettingsEmailPatch) | **PATCH** /subaccounts/{email}/settings/email | Update Subaccount Email Settings
[**subaccountsGet**](SubAccountsApi.md#subaccountsGet) | **GET** /subaccounts | List Subaccounts
[**subaccountsPost**](SubAccountsApi.md#subaccountsPost) | **POST** /subaccounts | Add Subaccount



## subaccountsByEmailCreditsPatch

Change Subaccount Credits

Adds or subtracts email credits. When idempotency is enabled, an Idempotency-Key replays the response to a completed matching request. If the result is not confirmed, check the balance before attempting the change again. Required Access Level: ModifySubAccounts

### Example

```bash
ElasticEmail subaccountsByEmailCreditsPatch email=value Idempotency-Key:value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The subaccount's email address. | [default to null]
 **creditChange** | [**CreditChange**](CreditChange.md) | The credit adjustment and optional note. |
 **idempotencyKey** | **string** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## subaccountsByEmailDelete

Request Subaccount Deletion

Sends a deletion confirmation email for a subaccount belonging to the caller. The subaccount is not deleted by this request; deletion requires confirmation through the email. Required Access Level: ModifySubAccounts

### Example

```bash
ElasticEmail subaccountsByEmailDelete email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The subaccount's email address. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## subaccountsByEmailGet

Load Subaccount

Returns a subaccount belonging to the caller. API keys are not included. Required Access Level: ViewSubAccounts

### Example

```bash
ElasticEmail subaccountsByEmailGet email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The subaccount's email address. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SubaccountDetailsApi5Envelope**](SubaccountDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## subaccountsByEmailSettingsEmailPatch

Update Subaccount Email Settings

Changes selected email settings. Omitted or null fields keep their current values. Required Access Level: ModifySubAccounts

### Example

```bash
ElasticEmail subaccountsByEmailSettingsEmailPatch email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | The subaccount's email address. | [default to null]
 **emailSettingsChanges** | [**EmailSettingsChanges**](EmailSettingsChanges.md) | The settings to change. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SubaccountDetailsApi5Envelope**](SubaccountDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## subaccountsGet

List Subaccounts

Returns a page of the caller's subaccounts without API keys. Required Access Level: ViewSubAccounts

### Example

```bash
ElasticEmail subaccountsGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | The maximum number of subaccounts to return. | [optional] [default to 50]
 **offset** | **integer** | The number of subaccounts to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SubaccountDetailsListApi5Envelope**](SubaccountDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## subaccountsPost

Add Subaccount

Creates a subaccount and returns its newly created default API key. The key normally expires after 48 hours; the parent account's settings can change that expiry. API v5 does not provide a later key retrieval operation, but legacy API operations may still return the same key. The new API key is limited to access levels held by the calling key. Creation also creates SMTP credentials and requires the caller to hold SendHttp. Required Access Level: ModifySubAccounts

### Example

```bash
ElasticEmail subaccountsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subaccountToAdd** | [**SubaccountToAdd**](SubaccountToAdd.md) | The subaccount to create. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SubaccountCreatedApi5Envelope**](SubaccountCreatedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

