*CLASS zcl_check_pr_nr DEFINITION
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
*CLASS zcl_check_pr_nr IMPLEMENTATION.
*ENDCLASS.



*CLASS zcl_check_pr_nr DEFINITION PUBLIC FINAL CREATE PUBLIC.
*  PUBLIC SECTION.
*    INTERFACES if_oo_adt_classrun.
*ENDCLASS.
*
*CLASS zcl_check_pr_nr IMPLEMENTATION.
*  METHOD if_oo_adt_classrun~main.
*    TRY.
*        cl_numberrange_intervals=>read(
*          EXPORTING object   = 'ZPR_ID'
*          IMPORTING interval = DATA(lt_interval) ).
*        out->write( lt_interval ).
*      CATCH cx_root INTO DATA(lx).
*        out->write( |Exception: { lx->get_text( ) }| ).
*    ENDTRY.
*  ENDMETHOD.
*ENDCLASS.



CLASS ZCL_CHECK_PR_NR DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS ZCL_CHECK_PR_NR IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING nr_range_nr = '01' object = 'ZPR_ID'
          IMPORTING number = DATA(num) returncode = DATA(rc) ).
        out->write( |Number: { num }  Returncode: { rc }| ).
      CATCH cx_root INTO DATA(lx).
        out->write( |Exception: { lx->get_text( ) }| ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
