*CLASS zcl_create_pr_interval DEFINITION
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
*CLASS zcl_create_pr_interval IMPLEMENTATION.
*ENDCLASS.



CLASS zcl_create_pr_interval DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_create_pr_interval IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_interval TYPE cl_numberrange_intervals=>nr_interval.
    DATA ls_interval LIKE LINE OF lt_interval.

    ls_interval-nrrangenr  = '01'.
    ls_interval-fromnumber = '0000000001'.
    ls_interval-tonumber   = '9999999999'.
    ls_interval-procind    = 'I'.
    APPEND ls_interval TO lt_interval.

    TRY.
        cl_numberrange_intervals=>create(
          EXPORTING interval  = lt_interval
                    object    = 'ZPR_ID'
                    subobject = ' '
          IMPORTING error     = DATA(lv_error)
                    error_inf = DATA(ls_error)
                    error_iv  = DATA(lt_error_iv)
                    warning   = DATA(lv_warning) ).

        IF lv_error = abap_true.
          out->write( 'Interval creation FAILED. Details:' ).
          out->write( ls_error ).
          out->write( lt_error_iv ).
        ELSE.
          COMMIT WORK.
          out->write( 'Interval 01 created and committed' ).
        ENDIF.
      CATCH cx_root INTO DATA(lx).
        out->write( |Exception: { lx->get_text( ) }| ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
