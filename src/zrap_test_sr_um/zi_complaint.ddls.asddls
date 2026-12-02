//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'cds for ZI_COMPLAINT'
//@Metadata.ignorePropagatedAnnotations: true
//define root view entity ZI_COMPLAINT as select from data_source_name
//composition of target_data_source_name as _association_name
//{
//    
//    _association_name // Make association public
//}


@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Complaint'
define root view entity ZI_COMPLAINT
  as select from zcmp_complaint
{
  key complaint_no   as ComplaintNo,
      customer_name  as CustomerName,
      product        as Product,
      description    as Description,
      priority       as Priority,
      status         as Status,
      cast( case status
              when 'N' then 'New'
              when 'W' then 'In Progress'
              when 'R' then 'Resolved'
              when 'C' then 'Closed'
              else 'Unknown' end as abap.char(12) ) as StatusText,
      cast( case status
              when 'N' then 2
              when 'W' then 2
              when 'R' then 3
              when 'C' then 0
              else 0 end as abap.int1 )             as StatusCriticality,
      resolution     as Resolution,
      created_by     as CreatedBy,
      created_at     as CreatedAt,
      resolved_at    as ResolvedAt,
      last_changed_at as LastChangedAt
}
