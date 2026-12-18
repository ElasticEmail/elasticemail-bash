# SegmentsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**segmentsBySegmentnameDelete**](SegmentsApi.md#segmentsBySegmentnameDelete) | **DELETE** /segments/{segmentName} | Delete Segment
[**segmentsBySegmentnameGet**](SegmentsApi.md#segmentsBySegmentnameGet) | **GET** /segments/{segmentName} | Get Segment
[**segmentsBySegmentnamePatch**](SegmentsApi.md#segmentsBySegmentnamePatch) | **PATCH** /segments/{segmentName} | Update Segment
[**segmentsGet**](SegmentsApi.md#segmentsGet) | **GET** /segments | List Segments
[**segmentsPost**](SegmentsApi.md#segmentsPost) | **POST** /segments | Add Segment



## segmentsBySegmentnameDelete

Delete Segment

Permanently deletes a segment. Its contacts are not changed. The built-in segment 'All Contacts' cannot be deleted. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail segmentsBySegmentnameDelete segmentName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **segmentName** | **string** | Exact segment name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## segmentsBySegmentnameGet

Get Segment

Returns one segment. The name 'All Contacts' returns the built-in segment of every contact, which every account has. An account without marketing features has no other segments. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail segmentsBySegmentnameGet segmentName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **segmentName** | **string** | Exact segment name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SegmentDetailsApi5Envelope**](SegmentDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## segmentsBySegmentnamePatch

Update Segment

Renames a segment or changes its rule. Only the fields in the body change: a field left out, or sent as null, keeps its current value. A new rule needs at least one complete condition, as when the segment is created. Campaigns that use the segment follow a rename. The built-in segment 'All Contacts' cannot be changed. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail segmentsBySegmentnamePatch segmentName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **segmentName** | **string** | Exact current segment name. | [default to null]
 **segmentChanges** | [**SegmentChanges**](SegmentChanges.md) | Values to change. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SegmentDetailsApi5Envelope**](SegmentDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## segmentsGet

List Segments

Returns the account's segments, oldest first. The built-in segment 'All Contacts' is not listed; read it by name. An account without marketing features has no segments. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail segmentsGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | How many segments to return. | [optional] [default to 50]
 **offset** | **integer** | How many segments to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SegmentDetailsListApi5Envelope**](SegmentDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## segmentsPost

Add Segment

Creates a segment from a rule with at least one complete condition. A rule with none, such as All, would select every contact and is refused: campaigns reach every contact through the built-in segment 'All Contacts'. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail segmentsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **segmentToAdd** | [**SegmentToAdd**](SegmentToAdd.md) | The segment to create. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**SegmentDetailsApi5Envelope**](SegmentDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

