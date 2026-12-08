# AccountsApi

All URIs are relative to */v4*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accountsGet**](AccountsApi.md#accountsGet) | **GET** /accounts | Load Available Accounts



## accountsGet

Load Available Accounts

Returns the authenticated account and, when permitted, its direct subaccounts. Required Access Level: ViewAccount

### Example

```bash
ElasticEmail accountsGet  limit=value  offset=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | Maximum number of accounts to return. Use 0 to return all accounts. Must not be negative. | [optional] [default to null]
 **offset** | **integer** | Number of accounts to skip. Must not be negative. | [optional] [default to null]

### Return type

[**array[AccountSummary]**](AccountSummary.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

