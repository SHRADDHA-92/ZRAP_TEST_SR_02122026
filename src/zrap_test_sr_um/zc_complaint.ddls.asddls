//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'projection view for ZC_COMPLAINT'
//@Metadata.ignorePropagatedAnnotations: true
//define view entity ZC_COMPLAINT as projection on data_source_name
//{
//    
//}


@EndUserText.label: 'Complaint Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZC_COMPLAINT
  provider contract transactional_query
  as projection on ZI_COMPLAINT
{
  @EndUserText.label: 'Complaint No'
  key ComplaintNo,
  @EndUserText.label: 'Customer'
  CustomerName,
  @EndUserText.label: 'Product'
  Product,
  @EndUserText.label: 'Description'
  Description,
  @EndUserText.label: 'Priority (L/M/H)'
  Priority,
  @EndUserText.label: 'Status Code'
  Status,
  @EndUserText.label: 'Status'
  StatusText,
  StatusCriticality,
  @EndUserText.label: 'Resolution'
  Resolution,
  @EndUserText.label: 'Logged By'
  CreatedBy,
  @EndUserText.label: 'Logged On'
  CreatedAt,
  @EndUserText.label: 'Resolved On'
  ResolvedAt,
  LastChangedAt
}
