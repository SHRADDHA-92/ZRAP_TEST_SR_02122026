*CLASS zcl_fill_pr_vh DEFINITION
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
*CLASS zcl_fill_pr_vh IMPLEMENTATION.
*ENDCLASS.


CLASS zcl_fill_pr_vh DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_fill_pr_vh IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_curr TYPE STANDARD TABLE OF zpr_vh_curr WITH EMPTY KEY.
    lt_curr = VALUE #(
      ( code = 'INR' description = 'Indian Rupee' )
      ( code = 'USD' description = 'US Dollar' )
      ( code = 'EUR' description = 'Euro' )
      ( code = 'GBP' description = 'British Pound' ) ).
    MODIFY zpr_vh_curr FROM TABLE @lt_curr.

    DATA lt_uom TYPE STANDARD TABLE OF zpr_vh_uom WITH EMPTY KEY.
    lt_uom = VALUE #(
      ( code = 'PC'  description = 'Piece' )
      ( code = 'KG'  description = 'Kilogram' )
      ( code = 'L'   description = 'Litre' )
      ( code = 'M'   description = 'Metre' )
      ( code = 'BOX' description = 'Box' )
      ( code = 'SET' description = 'Set' ) ).
    MODIFY zpr_vh_uom FROM TABLE @lt_uom.

    DATA lt_dept TYPE STANDARD TABLE OF zpr_dept WITH EMPTY KEY.
    lt_dept = VALUE #(
      ( department = 'IT'  description = 'Information Technology' )
      ( department = 'FIN' description = 'Finance' )
      ( department = 'HR'  description = 'Human Resources' )
      ( department = 'OPS' description = 'Operations' ) ).
    MODIFY zpr_dept FROM TABLE @lt_dept.

    COMMIT WORK.
    out->write( 'Currencies, units and departments saved' ).
  ENDMETHOD.
ENDCLASS.
