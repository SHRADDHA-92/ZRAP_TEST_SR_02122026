*CLASS zcl_check_pr_dept DEFINITION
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
*CLASS zcl_check_pr_dept IMPLEMENTATION.
*ENDCLASS.


CLASS zcl_check_pr_dept DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_check_pr_dept IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_dept TYPE STANDARD TABLE OF zpr_dept WITH EMPTY KEY.
    lt_dept = VALUE #(
      ( department = 'IT'  description = 'Information Technology' )
      ( department = 'FIN' description = 'Finance' )
      ( department = 'HR'  description = 'Human Resources' )
      ( department = 'OPS' description = 'Operations' ) ).

    MODIFY zpr_dept FROM TABLE @lt_dept.
    COMMIT WORK.

    SELECT * FROM zpr_dept INTO TABLE @DATA(lt_check).
    out->write( |Rows in ZPR_DEPT now: { lines( lt_check ) }| ).
    out->write( lt_check ).
  ENDMETHOD.
ENDCLASS.
