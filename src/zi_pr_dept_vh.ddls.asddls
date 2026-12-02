//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'ZI_PR_DEPT_VH'
//@Metadata.ignorePropagatedAnnotations: true
//define view entity ZI_PR_DEPT_VH as select from data_source_name
//{
//    
//}

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Department Value Help'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_PR_DEPT_VH
  as select from zpr_dept
{
      @EndUserText.label: 'Department'
  key department as Department,
      @EndUserText.label: 'Name'
      description as DepartmentName
}
