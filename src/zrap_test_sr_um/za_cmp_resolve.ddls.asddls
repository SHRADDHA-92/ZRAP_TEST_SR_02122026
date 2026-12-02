//@EndUserText.label: 'abstract entity for ZA_CMP_RESOLVE'
//define abstract entity ZA_CMP_RESOLVE
//  with parameters parameter_name : parameter_type
//{
//    element_name : element_type;
//    
//}


@EndUserText.label: 'Resolution input'
define abstract entity ZA_CMP_RESOLVE
{
  @EndUserText.label: 'Resolution'
  Resolution : abap.char(200);
}
