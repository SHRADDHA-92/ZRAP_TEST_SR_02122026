*CLASS zcl_fill_pr_users DEFINITION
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
*CLASS zcl_fill_pr_users IMPLEMENTATION.
*ENDCLASS.



CLASS zcl_fill_pr_users DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_fill_pr_users IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA(me_user) = cl_abap_context_info=>get_user_technical_name( ).
    DELETE FROM zpr_users WHERE user_id = @me_user.

    " Edit this list to test different roles for YOUR user:
    DATA lt_users TYPE STANDARD TABLE OF zpr_users WITH EMPTY KEY.
    lt_users = VALUE #(
      ( user_id = me_user role = 'REQ' )
      ( user_id = me_user role = 'MGR' )
      ( user_id = me_user role = 'CFO' )
      ( user_id = me_user role = 'CEO' ) ).
    " With a second business user, add e.g.:
    " ( user_id = 'SECOND_USER_ID' role = 'CFO' )

    MODIFY zpr_users FROM TABLE @lt_users.
    COMMIT WORK.
    out->write( |Roles saved for { me_user }| ).
  ENDMETHOD.
ENDCLASS.
