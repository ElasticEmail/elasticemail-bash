# DomainsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**domainsByDomainDelete**](DomainsApi.md#domainsByDomainDelete) | **DELETE** /domains/{domain} | Delete Domain
[**domainsByDomainDkimPost**](DomainsApi.md#domainsByDomainDkimPost) | **POST** /domains/{domain}/dkim | Generate DKIM Keys
[**domainsByDomainGet**](DomainsApi.md#domainsByDomainGet) | **GET** /domains/{domain} | Load Domain
[**domainsByDomainPut**](DomainsApi.md#domainsByDomainPut) | **PUT** /domains/{domain} | Update Domain
[**domainsByDomainRestrictedGet**](DomainsApi.md#domainsByDomainRestrictedGet) | **GET** /domains/{domain}/restricted | Check Domain Restriction
[**domainsByDomainVerificationPut**](DomainsApi.md#domainsByDomainVerificationPut) | **PUT** /domains/{domain}/verification | Verify Domain
[**domainsByEmailDefaultPatch**](DomainsApi.md#domainsByEmailDefaultPatch) | **PATCH** /domains/{email}/default | Set Default Sender
[**domainsGet**](DomainsApi.md#domainsGet) | **GET** /domains | List Domains
[**domainsPost**](DomainsApi.md#domainsPost) | **POST** /domains | Add Domain



## domainsByDomainDelete

Delete Domain

Removes the domain from the account, along with any tracking certificate it holds. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail domainsByDomainDelete domain=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. example.com | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsByDomainDkimPost

Generate DKIM Keys

Generates a DKIM key pair for the domain and returns the record to publish. A domain added without one needs this before it can be DKIM signed. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail domainsByDomainDkimPost domain=value  selector=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. example.com | [default to null]
 **selector** | **string** | DKIM selector the record is published under. Defaults to \"api\". | [optional] [default to api]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDkimRecordApi5Envelope**](DomainDkimRecordApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsByDomainGet

Load Domain

Returns a domain configured for the account, including which DNS records still need fixing. Required Access Level: ViewSettings

### Example

```bash
ElasticEmail domainsByDomainGet domain=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. example.com | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsByDomainPut

Update Domain

Updates the domain's bounce handling and tracking certificate. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail domainsByDomainPut domain=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. example.com | [default to null]
 **domainToUpdate** | [**DomainToUpdate**](DomainToUpdate.md) | Values to apply |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsByDomainRestrictedGet

Check Domain Restriction

Says whether a domain may be used as a sending domain at all, before trying to add it. Free providers such as gmail.com are restricted. Required Access Level: ViewSettings

### Example

```bash
ElasticEmail domainsByDomainRestrictedGet domain=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. example.com | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainRestrictionApi5Envelope**](DomainRestrictionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsByDomainVerificationPut

Verify Domain

Re-checks the domain's DNS records and returns what is still missing. Call it after publishing the records; verification is not automatic. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail domainsByDomainVerificationPut domain=value  trackingType=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. example.com | [default to null]
 **trackingType** | [**DomainTrackingType**](.md) | Tracking set-up to verify against | [optional] [default to Http]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsByEmailDefaultPatch

Set Default Sender

Makes this address the account's default sender. Its domain must already be verified on the account. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail domainsByEmailDefaultPatch email=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string** | Address to send from by default, e.g. mail@example.com | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsGet

List Domains

Returns every domain configured for the account, each with the state of its DNS records. Required Access Level: ViewSettings

### Example

```bash
ElasticEmail domainsGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | How many domains to return. | [optional] [default to 50]
 **offset** | **integer** | How many domains to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsListApi5Envelope**](DomainDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## domainsPost

Add Domain

Adds a sending domain to the account. The domain cannot send until its DNS records are published and verified, which the response's blockers and next steps describe. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail domainsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domainToAdd** | [**DomainToAdd**](DomainToAdd.md) | Domain to add |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

