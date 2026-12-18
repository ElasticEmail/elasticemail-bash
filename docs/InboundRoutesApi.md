# InboundRoutesApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**inboundroutesByRouteidDelete**](InboundRoutesApi.md#inboundroutesByRouteidDelete) | **DELETE** /inbound-routes/{routeId} | Delete Inbound Route
[**inboundroutesByRouteidGet**](InboundRoutesApi.md#inboundroutesByRouteidGet) | **GET** /inbound-routes/{routeId} | Load Inbound Route
[**inboundroutesByRouteidPatch**](InboundRoutesApi.md#inboundroutesByRouteidPatch) | **PATCH** /inbound-routes/{routeId} | Update Inbound Route
[**inboundroutesGet**](InboundRoutesApi.md#inboundroutesGet) | **GET** /inbound-routes | List Inbound Routes
[**inboundroutesOrderPut**](InboundRoutesApi.md#inboundroutesOrderPut) | **PUT** /inbound-routes/order | Change Inbound Route Order
[**inboundroutesPost**](InboundRoutesApi.md#inboundroutesPost) | **POST** /inbound-routes | Add Inbound Route



## inboundroutesByRouteidDelete

Delete Inbound Route

Deletes an inbound route. When it was the last EmailAddress route for its domain, Elastic Email stops receiving that domain's mail for the account; the domain's MX record is not changed. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail inboundroutesByRouteidDelete routeId=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routeId** | **string** | Identifier of the route (a UUID), as returned when it was added. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## inboundroutesByRouteidGet

Load Inbound Route

Returns an inbound route, and whether anything stops it from receiving mail: its domain's MX record not leading to Elastic Email, no domain receiving mail for a subject route, or an earlier Stop route matching everything it does. The MX record is looked up on every call, so load the route again to see whether a published record took effect. Required Access Level: ViewSettings

### Example

```bash
ElasticEmail inboundroutesByRouteidGet routeId=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routeId** | **string** | Identifier of the route (a UUID), as returned when it was added. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## inboundroutesByRouteidPatch

Update Inbound Route

Changes an inbound route. Only the fields in the body change: a field left out, or sent as null, keeps its current value. The changed route is then checked as a whole, as when it is added, so changing the filter type may need a new filter, and changing the action to ForwardToEmail a new destination. Its position does not change; use Change Inbound Route Order for that. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail inboundroutesByRouteidPatch routeId=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routeId** | **string** | Identifier of the route (a UUID), as returned when it was added. | [default to null]
 **inboundRouteChanges** | [**InboundRouteChanges**](InboundRouteChanges.md) | Values to change |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## inboundroutesGet

List Inbound Routes

Returns the account's inbound routes in the order they run. For each email, every route whose filter matches runs, first to last, until a matching Stop route ends the run; so a Stop route placed first keeps the routes after it from ever seeing what it matches. Whether anything stops a route from receiving mail is answered for one route at a time. Required Access Level: ViewSettings

### Example

```bash
ElasticEmail inboundroutesGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | How many routes to return. | [optional] [default to 50]
 **offset** | **integer** | How many routes to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**InboundRouteDetailsListApi5Envelope**](InboundRouteDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## inboundroutesOrderPut

Change Inbound Route Order

Sets the order the account's inbound routes run in, and returns them in that order. Send the ids of all the routes, each once, first to run first. For each email, every route whose filter matches runs in this order until a matching Stop route ends the run, so put a Stop route after the routes that should still see what it matches. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail inboundroutesOrderPut X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboundRouteOrder** | [**InboundRouteOrder**](InboundRouteOrder.md) | The new order |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**InboundRouteDetailsListApi5Envelope**](InboundRouteDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## inboundroutesPost

Add Inbound Route

Adds an inbound route, which runs after the account's existing routes. An EmailAddress route's domain must be one of the account's domains, and starts receiving mail once its MX record leads to Elastic Email; the response says when it does not yet, with the record to publish, and how to send a test email through the route. An account has at most 25 routes, with unique names. Required Access Level: ModifySettings

### Example

```bash
ElasticEmail inboundroutesPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboundRouteToAdd** | [**InboundRouteToAdd**](InboundRouteToAdd.md) | Route to add |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

