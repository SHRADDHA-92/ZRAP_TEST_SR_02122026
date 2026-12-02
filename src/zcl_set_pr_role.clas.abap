*CLASS zcl_set_pr_role DEFINITION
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
*CLASS zcl_set_pr_role IMPLEMENTATION.
*ENDCLASS.



CLASS zcl_set_pr_role DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_set_pr_role IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    " >>> CHANGE THIS: 'USER1' = creator, 'USER2' = approver <<<
    DATA lv_mode TYPE string VALUE 'USER1'.
*    DATA lv_mode TYPE string VALUE 'USER2'.

    DATA(me_user) = cl_abap_context_info=>get_user_technical_name( ).
    DELETE FROM zpr_users WHERE user_id = @me_user.

    DATA lt_users TYPE STANDARD TABLE OF zpr_users WITH EMPTY KEY.
*    IF lv_mode = 'USER1'.
IF lv_mode = 'USER1'.
      lt_users = VALUE #( ( user_id = me_user role = 'REQ' ) ).
    ELSE.
      lt_users = VALUE #( ( user_id = me_user role = 'MGR' )
                          ( user_id = me_user role = 'CFO' )
                          ( user_id = me_user role = 'CEO' ) ).
    ENDIF.
    MODIFY zpr_users FROM TABLE @lt_users.
    COMMIT WORK.
    out->write( |{ me_user } is now { lv_mode }| ).
  ENDMETHOD.
ENDCLASS.
