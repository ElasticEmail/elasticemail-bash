# EmailTransactionStatus

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**TransactionId** | **string** |  | [default to null]
**Progress** | [**EmailTransactionProgress**](EmailTransactionProgress.md) |  | [default to null]
**RecipientCount** | **integer** |  | [default to null]
**PendingCount** | **integer** |  | [default to null]
**DeliveredCount** | **integer** |  | [default to null]
**FailedCount** | **integer** |  | [default to null]
**OpenedCount** | **integer** |  | [default to null]
**ClickedCount** | **integer** |  | [default to null]
**UnsubscribedCount** | **integer** |  | [default to null]
**AbuseReportCount** | **integer** |  | [default to null]
**Failed** | [**array[EmailRecipientFailure]**](EmailRecipientFailure.md) |  | [default to null]
**Recipients** | [**EmailTransactionRecipients**](EmailTransactionRecipients.md) |  | [optional] [default to null]
**MessageIds** | **array[string]** |  | [optional] [default to null]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


