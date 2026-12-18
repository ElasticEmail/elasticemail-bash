# CampaignsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**campaignsAutomationByAutomationnameTriggerPost**](CampaignsApi.md#campaignsAutomationByAutomationnameTriggerPost) | **POST** /campaigns/automation/{automationName}/trigger | Trigger Automation for Contact
[**campaignsByCampaignnameDelete**](CampaignsApi.md#campaignsByCampaignnameDelete) | **DELETE** /campaigns/{campaignName} | Delete Campaign
[**campaignsByCampaignnameGet**](CampaignsApi.md#campaignsByCampaignnameGet) | **GET** /campaigns/{campaignName} | Load Campaign
[**campaignsByCampaignnamePausePut**](CampaignsApi.md#campaignsByCampaignnamePausePut) | **PUT** /campaigns/{campaignName}/pause | Pause Campaign
[**campaignsByCampaignnamePut**](CampaignsApi.md#campaignsByCampaignnamePut) | **PUT** /campaigns/{campaignName} | Update Campaign
[**campaignsGet**](CampaignsApi.md#campaignsGet) | **GET** /campaigns | List Campaigns
[**campaignsPost**](CampaignsApi.md#campaignsPost) | **POST** /campaigns | Add Campaign



## campaignsAutomationByAutomationnameTriggerPost

Trigger Automation for Contact

Manually starts an automation for one contact. Required Access Level: ModifyAutomations

### Example

```bash
ElasticEmail campaignsAutomationByAutomationnameTriggerPost automationName=value  contactEmail=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **automationName** | **string** | Name of the automation to start. | [default to null]
 **contactEmail** | **string** | Email address of the contact to enter into the automation. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## campaignsByCampaignnameDelete

Delete Campaign

Deletes a campaign. It does not cancel email already in progress. Required Access Level: ModifyCampaigns

### Example

```bash
ElasticEmail campaignsByCampaignnameDelete campaignName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **campaignName** | **string** | Name of the campaign to delete. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## campaignsByCampaignnameGet

Load Campaign

Returns a campaign definition by name. Required Access Level: ViewCampaigns

### Example

```bash
ElasticEmail campaignsByCampaignnameGet campaignName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **campaignName** | **string** | Name of the campaign to return. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## campaignsByCampaignnamePausePut

Pause Campaign

Stops an Active, Processing or Sending campaign. When cancellation changes the campaign, it and its pending content become Cancelled. A future scheduled or recurring campaign remains Active and the response instructs the caller to update it to Paused instead. Required Access Level: ModifyCampaigns

### Example

```bash
ElasticEmail campaignsByCampaignnamePausePut campaignName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **campaignName** | **string** | Name of the campaign to pause. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## campaignsByCampaignnamePut

Update Campaign

Replaces a Draft, Active or Paused campaign's definition. The name in the path identifies it and cannot be changed. Required Access Level: ModifyCampaigns

### Example

```bash
ElasticEmail campaignsByCampaignnamePut campaignName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **campaignName** | **string** | Name of the campaign to replace. | [default to null]
 **campaignToSave** | [**CampaignToSave**](CampaignToSave.md) | Complete replacement definition. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## campaignsGet

List Campaigns

Returns campaigns matching an optional name fragment. Follow page.next until has_more is false; unlike v4, this endpoint never silently cuts a list at one thousand records. Required Access Level: ViewCampaigns

### Example

```bash
ElasticEmail campaignsGet  search=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **search** | **string** | Optional text fragment matched against campaign names. | [optional] [default to null]
 **limit** | **integer** | How many campaigns to return. | [optional] [default to 50]
 **offset** | **integer** | How many campaigns to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**CampaignDetailsListApi5Envelope**](CampaignDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## campaignsPost

Add Campaign

Creates a campaign. An Active campaign can begin delivery immediately; create it as Draft or Paused when it needs review first. Required Access Level: ModifyCampaigns

### Example

```bash
ElasticEmail campaignsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **campaignToSave** | [**CampaignToSave**](CampaignToSave.md) | Complete campaign definition. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

