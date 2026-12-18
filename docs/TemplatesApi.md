# TemplatesApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**templatesByTemplatenameDelete**](TemplatesApi.md#templatesByTemplatenameDelete) | **DELETE** /templates/{templateName} | Delete Template
[**templatesByTemplatenameGet**](TemplatesApi.md#templatesByTemplatenameGet) | **GET** /templates/{templateName} | Get Template
[**templatesByTemplatenamePut**](TemplatesApi.md#templatesByTemplatenamePut) | **PUT** /templates/{templateName} | Update Template
[**templatesCategoriesListGet**](TemplatesApi.md#templatesCategoriesListGet) | **GET** /templates/categories/list | List Templates by Category
[**templatesGet**](TemplatesApi.md#templatesGet) | **GET** /templates | List Templates
[**templatesPost**](TemplatesApi.md#templatesPost) | **POST** /templates | Add Template



## templatesByTemplatenameDelete

Delete Template

Permanently deletes one template that is not used by a campaign that is sending or scheduled, or by an automation that has not been deleted. Required Access Level: ModifyTemplates

### Example

```bash
ElasticEmail templatesByTemplatenameDelete templateName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateName** | **string** | Exact template name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## templatesByTemplatenameGet

Get Template

Returns the complete definition of one template on this account. Required Access Level: ViewTemplates

### Example

```bash
ElasticEmail templatesByTemplatenameGet templateName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateName** | **string** | Exact template name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**TemplateDetailsApi5Envelope**](TemplateDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## templatesByTemplatenamePut

Update Template

Replaces an existing template. This is a full, destructive replacement: fields left out of the request are cleared. The body Name may change the template name. Required Access Level: ModifyTemplates

### Example

```bash
ElasticEmail templatesByTemplatenamePut templateName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateName** | **string** | Exact current template name. | [default to null]
 **templateToSave** | [**TemplateToSave**](TemplateToSave.md) | Complete replacement definition. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**TemplateDetailsApi5Envelope**](TemplateDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## templatesCategoriesListGet

List Templates by Category

Lists account templates, gallery templates and campaign drafts by category. Results are ordered by creation date descending, then account and template identifiers for ties. The combined offset and limit must not exceed 100,000. Gallery and campaign draft entries are summaries and may not be readable through the account template operation. Required Access Level: ViewTemplates

### Example

```bash
ElasticEmail templatesCategoriesListGet  Specify as:  category=value1 category=value2 category=...  Specify as:  templateTypes=value1 templateTypes=value2 templateTypes=...  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **category** | [**array[TemplateListCategory]**](TemplateListCategory.md) | One or more categories to include. | [default to null]
 **templateTypes** | [**array[TemplateType]**](TemplateType.md) | Editor types to include. Omit for all supported email template types. | [optional] [default to null]
 **limit** | **integer** | How many templates to return. | [optional] [default to 50]
 **offset** | **integer** | How many templates to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**TemplateCategoryItemListApi5Envelope**](TemplateCategoryItemListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## templatesGet

List Templates

Returns templates in the requested scopes and optional editor types. Without scopes, returns both Personal and Global templates. The response contains summary data; read one template to receive its body. Required Access Level: ViewTemplates

### Example

```bash
ElasticEmail templatesGet  Specify as:  scopeType=value1 scopeType=value2 scopeType=...  Specify as:  templateTypes=value1 templateTypes=value2 templateTypes=...  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **scopeType** | [**array[TemplateScope]**](TemplateScope.md) | Scopes to include. Omit to include both Personal and Global. | [optional] [default to null]
 **templateTypes** | [**array[TemplateType]**](TemplateType.md) | Editor types to include. Omit to include RawHTML, DragDropEditor and TemplateEditor. | [optional] [default to null]
 **limit** | **integer** | How many templates to return. | [optional] [default to 50]
 **offset** | **integer** | How many templates to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**TemplateDetailsListApi5Envelope**](TemplateDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## templatesPost

Add Template

Creates a new email template and returns its complete definition. Required Access Level: ModifyTemplates

### Example

```bash
ElasticEmail templatesPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateToSave** | [**TemplateToSave**](TemplateToSave.md) | Template definition to create. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**TemplateDetailsApi5Envelope**](TemplateDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

