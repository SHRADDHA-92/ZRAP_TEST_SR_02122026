//@EndUserText.label: 'ZA_PR_REJECT'
//define abstract entity ZA_PR_REJECT
//  with parameters parameter_name : parameter_type
//{
//    element_name : element_type;
//    
//}

@EndUserText.label: 'Rejection Reason'
define abstract entity ZA_PR_REJECT
{
  @EndUserText.label: 'Reason'
  Reason : abap.char(200);
}
