//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Projection View ZC_PR_HDR'
//@Metadata.ignorePropagatedAnnotations: true
//define root view entity ZC_PR_HDR as projection on ZI_PR_HDR
//{
//    key PrUuid,
//    PrId,
//    Description,
//    Department,
//    Status,
//    @Semantics.amount.currencyCode: 'CurrencyCode'
//    TotalAmount,
//    CurrencyCode,
//    CreatedBy,
//    CreatedAt,
//    LastChangedBy,
//    LastChangedAt,
//    LocalLastChangedAt,
//    /* Associations */
//    _Item
//}



//@EndUserText.label: 'Projection View ZC_PR_HDR'
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@Metadata.allowExtensions: true
//define root view entity ZC_PR_HDR
//  provider contract transactional_query
//  as projection on ZI_PR_HDR
//{
//  key PrUuid,
//  PrId,
//  Description,
//  Department,
//  Status,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  TotalAmount,
//  @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Currency', element: 'Currency' } }]
//  CurrencyCode,
//  LastChangedAt,
//  _Item : redirected to composition child ZC_PR_ITM
//}



//@EndUserText.label: 'PR Header Projection'
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@Metadata.allowExtensions: true
//define root view entity ZC_PR_HDR
//  provider contract transactional_query
//  as projection on ZI_PR_HDR
//{
//  key PrUuid,
//  @EndUserText.label: 'PR Number'
//  PrId,
//  @EndUserText.label: 'Description'
//  Description,
//  @EndUserText.label: 'Department'
//  Department,
//  @EndUserText.label: 'Status'
//  Status,
//  @EndUserText.label: 'Total Amount'
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  TotalAmount,
//  @EndUserText.label: 'Currency'
//  @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Currency', element: 'Currency' } }]
//  CurrencyCode,
//  LastChangedAt,
//  _Item : redirected to composition child ZC_PR_ITM
//}



@EndUserText.label: 'PR Header Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZC_PR_HDR
  provider contract transactional_query
  as projection on ZI_PR_HDR
{
  key PrUuid,
  @EndUserText.label: 'PR Number'
  PrId,
  @EndUserText.label: 'Description'
  Description,
  @EndUserText.label: 'Department'
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_PR_DEPT_VH', element: 'Department' } }]
  Department,
  @EndUserText.label: 'Status Code'
  Status,
  @EndUserText.label: 'Status'
  StatusText,
  StatusCriticality,
  @EndUserText.label: 'Total Amount'
  TotalAmount,
  @EndUserText.label: 'Currency'
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_PR_CURR_VH', element: 'Currency' } }]
  CurrencyCode,
  @EndUserText.label: 'Approver Level'
  RequiredApprover,
  @EndUserText.label: 'Submitted By'
  SubmittedBy,
  @EndUserText.label: 'Submitted On'
  SubmittedAt,
  @EndUserText.label: 'Decided By'
  ApprovedBy,
  @EndUserText.label: 'Decided On'
  ApprovedAt,
  @EndUserText.label: 'Reject Reason'
  RejectReason,
  @EndUserText.label: 'Requester'
  CreatedBy,
  LastChangedAt,
  _Item : redirected to composition child ZC_PR_ITM
}
