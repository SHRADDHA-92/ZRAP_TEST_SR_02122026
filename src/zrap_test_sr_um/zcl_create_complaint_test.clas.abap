*CLASS zcl_create_complaint_test DEFINITION
*  PUBLIC
*  FINAL
*  CREATE PUBLIC .
*
*  PUBLIC SECTION.
*  PROTECTED SECTION.
*  PRIVATE SECTION.
*ENDCLASS.
*
*
*
*CLASS zcl_create_complaint_test IMPLEMENTATION.
*ENDCLASS.

CLASS zcl_create_complaint_test DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_create_complaint_test IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    MODIFY ENTITIES OF zi_complaint
      ENTITY Complaint
        CREATE FIELDS ( ComplaintNo CustomerName Product Description Priority )
        WITH VALUE #( ( %cid          = 'C1'
                        ComplaintNo   = '0000001001'
                        CustomerName  = 'Ravi Kumar'
                        Product       = 'Washing machine WM-200'
                        Description   = 'Machine stopped working after two days'
                        Priority      = 'H' ) )
      MAPPED DATA(mapped)
      FAILED DATA(failed)
      REPORTED DATA(reported).

    IF failed IS NOT INITIAL.
      out->write( 'Create failed' ).
      RETURN.
    ENDIF.

    COMMIT ENTITIES RESPONSE OF zi_complaint
      FAILED DATA(failed_commit)
      REPORTED DATA(reported_commit).

    IF failed_commit IS INITIAL.
      out->write( 'Complaint 1001 created' ).
    ELSE.
      out->write( 'Save failed' ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
