# ListsApi

All URIs are relative to */v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**listsByListnameContactsAllPost**](ListsApi.md#listsByListnameContactsAllPost) | **POST** /lists/{listName}/contacts/all | Add All Contacts to List
[**listsByListnameContactsByRulePost**](ListsApi.md#listsByListnameContactsByRulePost) | **POST** /lists/{listName}/contacts/by-rule | Add Contacts to List by Rule
[**listsByListnameContactsGet**](ListsApi.md#listsByListnameContactsGet) | **GET** /lists/{listName}/contacts | List Contacts in List
[**listsByListnameContactsPost**](ListsApi.md#listsByListnameContactsPost) | **POST** /lists/{listName}/contacts | Add Contacts to List
[**listsByListnameContactsRemoveAllPost**](ListsApi.md#listsByListnameContactsRemoveAllPost) | **POST** /lists/{listName}/contacts/remove/all | Remove All Contacts from List
[**listsByListnameContactsRemoveByRulePost**](ListsApi.md#listsByListnameContactsRemoveByRulePost) | **POST** /lists/{listName}/contacts/remove/by-rule | Remove Contacts from List by Rule
[**listsByListnameContactsRemovePost**](ListsApi.md#listsByListnameContactsRemovePost) | **POST** /lists/{listName}/contacts/remove | Remove Contacts from List
[**listsByListnameDelete**](ListsApi.md#listsByListnameDelete) | **DELETE** /lists/{listName} | Delete List
[**listsByListnameGet**](ListsApi.md#listsByListnameGet) | **GET** /lists/{listName} | Get List
[**listsByListnamePatch**](ListsApi.md#listsByListnamePatch) | **PATCH** /lists/{listName} | Update List
[**listsGet**](ListsApi.md#listsGet) | **GET** /lists | List Lists
[**listsPost**](ListsApi.md#listsPost) | **POST** /lists | Add List



## listsByListnameContactsAllPost

Add All Contacts to List

Adds every contact on the account to the list, in the background. Contacts that join start the list's on-add campaigns and automations. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameContactsAllPost listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameContactsByRulePost

Add Contacts to List by Rule

Adds the contacts that match a rule to the list, in the background. The rule needs at least one complete condition; to add every contact, use the operation for all contacts. Contacts that join start the list's on-add campaigns and automations. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameContactsByRulePost listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **listContactRule** | [**ListContactRule**](ListContactRule.md) | The rule that selects the contacts to add. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameContactsGet

List Contacts in List

Returns the list's contacts, newest first. Pages reach 100,000 contacts deep (offset + limit); export the contacts to read further. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail listsByListnameContactsGet listName=value  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **limit** | **integer** | How many contacts to return. | [optional] [default to 50]
 **offset** | **integer** | How many contacts to skip. offset + limit can be at most 100,000. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ContactDetailsListApi5Envelope**](ContactDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameContactsPost

Add Contacts to List

Adds existing contacts to the list by address, up to 1,000, and returns once they are on it. The response says, for each address, whether its contact was added, was already on the list, or does not exist. Contacts that join start the list's on-add campaigns and automations, which run in the background. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameContactsPost listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **listContactEmails** | [**ListContactEmails**](ListContactEmails.md) | Addresses of the contacts to add. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListContactChangesApi5Envelope**](ListContactChangesApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameContactsRemoveAllPost

Remove All Contacts from List

Removes every contact from the list, in the background, and keeps the list. The contacts are not deleted. A removed contact comes back only when it is added again. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameContactsRemoveAllPost listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameContactsRemoveByRulePost

Remove Contacts from List by Rule

Removes the list's contacts that match a rule, in the background. The contacts are not deleted. The rule needs at least one complete condition; to empty the list, use the operation that removes all contacts. A removed contact comes back only when it is added again. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameContactsRemoveByRulePost listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **listContactRule** | [**ListContactRule**](ListContactRule.md) | The rule that selects the contacts to remove. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameContactsRemovePost

Remove Contacts from List

Removes contacts from the list by address, up to 1,000, and returns once they are off it. The contacts are not deleted. The response says, for each address, whether its contact was removed, was not on the list, or does not exist. A removed contact comes back only when it is added again. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameContactsRemovePost listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **listContactEmails** | [**ListContactEmails**](ListContactEmails.md) | Addresses of the contacts to remove. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListContactChangesApi5Envelope**](ListContactChangesApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameDelete

Delete List

Permanently deletes a list. Its contacts are not deleted. A list that a campaign, segment, sign-up form, landing page or paid product uses is not deleted; the refusal names what uses it. Automations that use the list are marked invalid, so they stop, even when the delete is then refused or fails. An API key without access to automations cannot delete a list that one uses. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnameDelete listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnameGet

Get List

Returns one list. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail listsByListnameGet listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact list name. | [default to null]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsByListnamePatch

Update List

Renames a list or changes whether its recipients can leave only this list. Only the fields in the body change: a field left out, or sent as null, keeps its current value. Campaigns and automations that use the list follow a rename. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsByListnamePatch listName=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listName** | **string** | Exact current list name. | [default to null]
 **listChanges** | [**ListChanges**](ListChanges.md) | Values to change. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsGet

List Lists

Returns the account's lists, oldest first. An account without marketing features lists none. Required Access Level: ViewContacts

### Example

```bash
ElasticEmail listsGet  limit=value  offset=value X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | How many lists to return. | [optional] [default to 50]
 **offset** | **integer** | How many lists to skip. | [optional] [default to 0]
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListDetailsListApi5Envelope**](ListDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listsPost

Add List

Creates a list, empty or with existing contacts given by address. The response says, for each address given, whether its contact was added or the account has no contact with it. Required Access Level: ModifyContacts

### Example

```bash
ElasticEmail listsPost X-ElasticEmail-ImpersonateAs:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listToAdd** | [**ListToAdd**](ListToAdd.md) | The list to create. |
 **xElasticEmailImpersonateAs** | **string** | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account. | [optional] [default to null]

### Return type

[**ListContactChangesApi5Envelope**](ListContactChangesApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

