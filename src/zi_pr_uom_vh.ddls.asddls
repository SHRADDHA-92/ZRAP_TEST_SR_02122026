//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'ZI_PR_UOM_VH'
//@Metadata.ignorePropagatedAnnotations: true
//define view entity ZI_PR_UOM_VH as projection on ZI_PR_CURR_VH
//{
//    key Currency,
//    CurrencyName
//}


@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Unit Value Help'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_PR_UOM_VH
  as select from zpr_vh_uom
{
      @EndUserText.label: 'Unit'
  key code        as Unit,
      @EndUserText.label: 'Name'
      description as UnitName
}
