//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Root view ZI_PR_HDR'
//@Metadata.ignorePropagatedAnnotations: true
//define root view entity ZI_PR_HDR as select from data_source_name
//composition of target_data_source_name as _association_name
//{
//    
//    _association_name // Make association public
//}

//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Root view ZI_PR_HDR'
//define root view entity ZI_PR_HDR
//  as select from zpr_hdr
//  composition [0..*] of ZI_PR_ITM  as _Item
//{
//  key pr_uuid     as PrUuid,
//  pr_id           as PrId,
//  description     as Description,
//  department      as Department,
//  status          as Status,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  total_amount    as TotalAmount,
//  currency_code   as CurrencyCode,
//  @Semantics.user.createdBy: true
//  created_by      as CreatedBy,
//  @Semantics.systemDateTime.createdAt: true
//  created_at      as CreatedAt,
//  @Semantics.user.lastChangedBy: true
//  last_changed_by as LastChangedBy,
//  @Semantics.systemDateTime.lastChangedAt: true
//  last_changed_at as LastChangedAt,
//  @Semantics.systemDateTime.localInstanceLastChangedAt: true
//  local_last_changed_at as LocalLastChangedAt,
//  _Item
//}



//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'PR Header'
//define root view entity ZI_PR_HDR
//  as select from zpr_hdr
//  composition [0..*] of ZI_PR_ITM as _Item
//{
//  key pr_uuid           as PrUuid,
//  pr_id                 as PrId,
//  description           as Description,
//  department            as Department,
//  status                as Status,
//  cast( case status
//          when 'N' then 'New'
//          when 'S' then 'Submitted'
//          when 'A' then 'Approved'
//          when 'R' then 'Rejected'
//          else 'Unknown' end as abap.char(12) ) as StatusText,
//  cast( case status
//          when 'N' then 0
//          when 'S' then 2
//          when 'A' then 3
//          when 'R' then 1
//          else 0 end as abap.int1 )             as StatusCriticality,
//  @Semantics.amount.currencyCode: 'CurrencyCode'
//  total_amount          as TotalAmount,
//  currency_code         as CurrencyCode,
//  required_approver     as RequiredApprover,
//  submitted_by          as SubmittedBy,
//  submitted_at          as SubmittedAt,
//  approved_by           as ApprovedBy,
//  approved_at           as ApprovedAt,
//  reject_reason         as RejectReason,
//  @Semantics.user.createdBy: true
//  created_by            as CreatedBy,
//  @Semantics.systemDateTime.createdAt: true
//  created_at            as CreatedAt,
//  @Semantics.user.lastChangedBy: true
//  last_changed_by       as LastChangedBy,
//  @Semantics.systemDateTime.lastChangedAt: true
//  last_changed_at       as LastChangedAt,
//  @Semantics.systemDateTime.localInstanceLastChangedAt: true
//  local_last_changed_at as LocalLastChangedAt,
//  _Item
//}


@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PR Header'
define root view entity ZI_PR_HDR
  as select from zpr_hdr
  composition [0..*] of ZI_PR_ITM as _Item
{
  key pr_uuid           as PrUuid,
      pr_id             as PrId,
      description       as Description,
      department        as Department,
      status            as Status,
      cast( case status
              when 'N' then 'New'
              when 'S' then 'Submitted'
              when 'A' then 'Approved'
              when 'R' then 'Rejected'
              else 'Unknown' end as abap.char(12) ) as StatusText,
      cast( case status
              when 'N' then 0
              when 'S' then 2
              when 'A' then 3
              when 'R' then 1
              else 0 end as abap.int1 )             as StatusCriticality,
      total_amount      as TotalAmount,
      currency_code     as CurrencyCode,
      required_approver as RequiredApprover,
      submitted_by      as SubmittedBy,
      submitted_at      as SubmittedAt,
      approved_by       as ApprovedBy,
      approved_at       as ApprovedAt,
      reject_reason     as RejectReason,
      @Semantics.user.createdBy: true
      created_by        as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at        as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by   as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at   as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      _Item
}

