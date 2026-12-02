//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'ZI_PR_CURR_VH'
//@Metadata.ignorePropagatedAnnotations: true
//define view entity ZI_PR_CURR_VH as projection on data_source_name
//{
//    
//}



@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Currency Value Help'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_PR_CURR_VH
  as select from zpr_vh_curr
{
      @EndUserText.label: 'Currency'
  key code        as Currency,
      @EndUserText.label: 'Name'
      description as CurrencyName
}
