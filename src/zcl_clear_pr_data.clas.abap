*CLASS zcl_clear_pr_data DEFINITION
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
*CLASS zcl_clear_pr_data IMPLEMENTATION.
*ENDCLASS.



CLASS zcl_clear_pr_data DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.
CLASS zcl_clear_pr_data IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DELETE FROM zpr_itm.
    DELETE FROM zpr_hdr.
    DELETE FROM zpr_itm_d.
    DELETE FROM zpr_hdr_d.
    COMMIT WORK.
    out->write( 'Test data deleted' ).
  ENDMETHOD.
ENDCLASS.
