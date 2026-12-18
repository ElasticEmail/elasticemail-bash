# EventsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**eventsByTransactionidGet**](EventsApi.md#eventsByTransactionidGet) | **GET** /events/{transactionId} | List Transaction Events
[**eventsChannelsByNameExportPost**](EventsApi.md#eventsChannelsByNameExportPost) | **POST** /events/channels/{name}/export | Export Channel Events
[**eventsChannelsByNameGet**](EventsApi.md#eventsChannelsByNameGet) | **GET** /events/channels/{name} | List Channel Events
[**eventsChannelsExportByIdStatusGet**](EventsApi.md#eventsChannelsExportByIdStatusGet) | **GET** /events/channels/export/{id}/status | Get Channel Event Export Status
[**eventsExportByIdStatusGet**](EventsApi.md#eventsExportByIdStatusGet) | **GET** /events/export/{id}/status | Get Event Export Status
[**eventsExportPost**](EventsApi.md#eventsExportPost) | **POST** /events/export | Export Events
[**eventsGet**](EventsApi.md#eventsGet) | **GET** /events | List Events
[**eventsMessagesByMsgidGet**](EventsApi.md#eventsMessagesByMsgidGet) | **GET** /events/messages/{msgid} | Load Message Event History



## eventsByTransactionidGet

List Transaction Events

Returns a page of delivery and engagement events for one transaction. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

### Example

```bash
ElasticEmail eventsByTransactionidGet transactionId=value  from=value  to=value  orderBy=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **transactionId** | **string** | Transaction identifier returned when the email was sent. | [default to null]
 **from** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] [default to null]
 **to** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] [default to null]
 **orderBy** | [**EventOrderBy**](.md) | Ordering for event timestamps. | [optional] [default to DateDescending]
 **limit** | **integer** | How many events to return. | [optional] [default to 50]
 **offset** | **integer** | How many matching events to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsChannelsByNameExportPost

Export Channel Events

Starts an asynchronous export of delivery and engagement events for one channel. Poll the returned status operation until the export is Ready. Required Access Level: Export

### Example

```bash
ElasticEmail eventsChannelsByNameExportPost name=value  Specify as:  eventTypes=value1 eventTypes=value2 eventTypes=...  from=value  to=value  fileFormat=value  compressionFormat=value  fileName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string** | Name of the channel whose events are exported. | [default to null]
 **eventTypes** | [**array[EventType]**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] [default to null]
 **from** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] [default to null]
 **to** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] [default to null]
 **fileFormat** | [**EventExportFileFormat**](.md) | Format of the generated export file. | [optional] [default to Csv]
 **compressionFormat** | [**EventExportCompressionFormat**](.md) | Compression applied to the generated export file. | [optional] [default to None]
 **fileName** | **string** | Optional name for the generated export file. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventExportApi5Envelope**](EventExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsChannelsByNameGet

List Channel Events

Returns a page of delivery and engagement events for one channel. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

### Example

```bash
ElasticEmail eventsChannelsByNameGet name=value  Specify as:  eventTypes=value1 eventTypes=value2 eventTypes=...  from=value  to=value  orderBy=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string** | Name of the channel whose events are returned. | [default to null]
 **eventTypes** | [**array[EventType]**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] [default to null]
 **from** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] [default to null]
 **to** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] [default to null]
 **orderBy** | [**EventOrderBy**](.md) | Ordering for event timestamps. | [optional] [default to DateDescending]
 **limit** | **integer** | How many events to return. | [optional] [default to 50]
 **offset** | **integer** | How many matching events to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsChannelsExportByIdStatusGet

Get Channel Event Export Status

Returns the current status of a channel event export. Required Access Level: Export

### Example

```bash
ElasticEmail eventsChannelsExportByIdStatusGet id=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **string** | Export identifier returned when the export was started. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventExportStatusApi5Envelope**](EventExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsExportByIdStatusGet

Get Event Export Status

Returns the current status of an account event export. Required Access Level: Export

### Example

```bash
ElasticEmail eventsExportByIdStatusGet id=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **string** | Export identifier returned when the export was started. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventExportStatusApi5Envelope**](EventExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsExportPost

Export Events

Starts an asynchronous export of account delivery and engagement events. Poll the returned status operation until the export is Ready. Required Access Level: Export

### Example

```bash
ElasticEmail eventsExportPost  Specify as:  eventTypes=value1 eventTypes=value2 eventTypes=...  from=value  to=value  fileFormat=value  compressionFormat=value  fileName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventTypes** | [**array[EventType]**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] [default to null]
 **from** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] [default to null]
 **to** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] [default to null]
 **fileFormat** | [**EventExportFileFormat**](.md) | Format of the generated export file. | [optional] [default to Csv]
 **compressionFormat** | [**EventExportCompressionFormat**](.md) | Compression applied to the generated export file. | [optional] [default to None]
 **fileName** | **string** | Optional name for the generated export file. | [optional] [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventExportApi5Envelope**](EventExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsGet

List Events

Returns a page of delivery and engagement events for the account. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

### Example

```bash
ElasticEmail eventsGet  Specify as:  eventTypes=value1 eventTypes=value2 eventTypes=...  from=value  to=value  orderBy=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventTypes** | [**array[EventType]**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] [default to null]
 **from** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] [default to null]
 **to** | **string** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] [default to null]
 **orderBy** | [**EventOrderBy**](.md) | Ordering for event timestamps. | [optional] [default to DateDescending]
 **limit** | **integer** | How many events to return. | [optional] [default to 50]
 **offset** | **integer** | How many matching events to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## eventsMessagesByMsgidGet

Load Message Event History

Returns the complete retained event history for one message ID. When the retained partition exists but no event has arrived yet, the response is Pending and its poll tells the caller how to wait. A false EventHorizon.HistoryComplete means delivery is still pending or the message's log partition has expired; inspect EventHorizon.Detail to distinguish them. Required Access Level: ViewReports

### Example

```bash
ElasticEmail eventsMessagesByMsgidGet msgid=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **msgid** | **string** | Message identifier returned when the email was sent. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**MessageEventHistoryApi5Envelope**](MessageEventHistoryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

