//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Projection View ZC_PR_ITM'
//@Metadata.ignorePropagatedAnnotations: true
//define view entity ZC_PR_ITM as projection on ZI_PR_ITM
//{
//    key ItemUuid,
//    PrUuid,
//    MaterialDesc,
//    Quantity,
//    Unit,
//    UnitPrice,
//    ItemAmount,
//    CurrencyCode,
//    /* Associations */
//    _Header
//}


//@EndUserText.label: 'Projection View ZC_PR_ITM'
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@Metadata.allowExtensions: true
//define view entity ZC_PR_ITM
//  as projection on ZI_PR_ITM
//{
//  key ItemUuid,
//  PrUuid,
//  MaterialDesc,
//  @Semantics.quantity.unitOfMeasure: 'Unit'
//  Quantity,
//  @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' } }]
//  Unit,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  UnitPrice,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  ItemAmount,
//  @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Currency', element: 'Currency' } }]
//  CurrencyCode,
//  _Header : redirected to parent ZC_PR_HDR
//}


@EndUserText.label: 'PR Item Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity ZC_PR_ITM
  as projection on ZI_PR_ITM
{
  key ItemUuid,
  PrUuid,
  @EndUserText.label: 'Material'
  MaterialDesc,
  @EndUserText.label: 'Quantity'
  Quantity,
  @EndUserText.label: 'Unit'
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_PR_UOM_VH', element: 'Unit' } }]
  Unit,
  @EndUserText.label: 'Unit Price'
  UnitPrice,
  @EndUserText.label: 'Item Amount'
  ItemAmount,
  @EndUserText.label: 'Currency'
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_PR_CURR_VH', element: 'Currency' } }]
  CurrencyCode,
  _Header : redirected to parent ZC_PR_HDR
}
