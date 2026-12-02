//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Child view ZI_PR_ITM'
//@Metadata.ignorePropagatedAnnotations: true
//define root view entity ZI_PR_ITM as select from data_source_name
//composition of target_data_source_name as _association_name
//{
//    
//    _association_name // Make association public
//}



//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Child view ZI_PR_ITM'
//define view entity ZI_PR_ITM
//  as select from zpr_itm
//  association to parent ZI_PR_HDR as _Header
//    on $projection.PrUuid = _Header.PrUuid
//{
//  key item_uuid as ItemUuid,
//  pr_uuid       as PrUuid,
//  material_desc as MaterialDesc,
//  @Semantics.quantity.unitOfMeasure: 'Unit'
//  quantity      as Quantity,
//  unit          as Unit,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  unit_price    as UnitPrice,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  item_amount   as ItemAmount,
//  currency_code as CurrencyCode,
//  _Header
//}


@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child view ZI_PR_ITM'
define view entity ZI_PR_ITM
  as select from zpr_itm
  association to parent ZI_PR_HDR as _Header
    on $projection.PrUuid = _Header.PrUuid
{
  key item_uuid     as ItemUuid,
      pr_uuid       as PrUuid,
      material_desc as MaterialDesc,
      quantity      as Quantity,
      unit          as Unit,
      unit_price    as UnitPrice,
      item_amount   as ItemAmount,
      currency_code as CurrencyCode,
      _Header
}
