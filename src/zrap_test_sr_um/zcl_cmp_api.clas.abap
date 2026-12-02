*CLASS zcl_cmp_api DEFINITION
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
*CLASS zcl_cmp_api IMPLEMENTATION.
*ENDCLASS.



CLASS zcl_cmp_api DEFINITION PUBLIC FINAL CREATE PRIVATE.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_row,
             complaint_no    TYPE zcmp_complaint-complaint_no,
             customer_name   TYPE zcmp_complaint-customer_name,
             product         TYPE zcmp_complaint-product,
             description     TYPE zcmp_complaint-description,
             priority        TYPE zcmp_complaint-priority,
             status          TYPE zcmp_complaint-status,
             resolution      TYPE zcmp_complaint-resolution,
             created_by      TYPE zcmp_complaint-created_by,
             created_at      TYPE zcmp_complaint-created_at,
             resolved_at     TYPE zcmp_complaint-resolved_at,
             last_changed_at TYPE zcmp_complaint-last_changed_at,
           END OF ty_row.

    CLASS-METHODS create_complaint
      IMPORTING is_data TYPE ty_row
      RETURNING VALUE(rv_error) TYPE string.
    CLASS-METHODS update_complaint
      IMPORTING is_data TYPE ty_row.
    CLASS-METHODS delete_complaint
      IMPORTING iv_no TYPE zcmp_complaint-complaint_no.
    CLASS-METHODS get_complaint
      IMPORTING iv_no TYPE zcmp_complaint-complaint_no
      RETURNING VALUE(rs_row) TYPE ty_row.
    CLASS-METHODS check_data
      IMPORTING is_data TYPE ty_row
      RETURNING VALUE(rv_error) TYPE string.
    CLASS-METHODS change_status
      IMPORTING iv_no         TYPE zcmp_complaint-complaint_no
                iv_new_status TYPE zcmp_complaint-status
                iv_resolution TYPE zcmp_complaint-resolution OPTIONAL
      RETURNING VALUE(rv_error) TYPE string.
    CLASS-METHODS save.
    CLASS-METHODS clear_buffer.

  PRIVATE SECTION.
    TYPES: BEGIN OF ty_buf.
             INCLUDE TYPE ty_row.
    TYPES:   flag TYPE c LENGTH 1,   " C = create, U = update, D = delete
           END OF ty_buf.
    CLASS-DATA gt_buffer TYPE SORTED TABLE OF ty_buf WITH UNIQUE KEY complaint_no.
ENDCLASS.

CLASS zcl_cmp_api IMPLEMENTATION.

  METHOD create_complaint.
    IF is_data-complaint_no IS INITIAL.
      rv_error = 'Please enter a complaint number'.
      RETURN.
    ENDIF.

    rv_error = check_data( is_data ).
    IF rv_error IS NOT INITIAL.
      RETURN.
    ENDIF.

    DATA(existing) = get_complaint( is_data-complaint_no ).
    IF existing-complaint_no IS NOT INITIAL.
      rv_error = |Complaint { is_data-complaint_no } already exists|.
      RETURN.
    ENDIF.

    GET TIME STAMP FIELD DATA(now).
    DATA(ls) = CORRESPONDING ty_buf( is_data ).
    ls-status          = 'N'.
    ls-created_by      = cl_abap_context_info=>get_user_technical_name( ).
    ls-created_at      = now.
    ls-last_changed_at = now.

    READ TABLE gt_buffer ASSIGNING FIELD-SYMBOL(<old>)
         WITH KEY complaint_no = ls-complaint_no.
    IF sy-subrc = 0.
      " deleted earlier in this transaction: the new data replaces the old row
      ls-flag = 'U'.
      <old> = ls.
    ELSE.
      ls-flag = 'C'.
      INSERT ls INTO TABLE gt_buffer.
    ENDIF.
  ENDMETHOD.

  METHOD update_complaint.
    GET TIME STAMP FIELD DATA(now).
    DATA(ls) = CORRESPONDING ty_buf( is_data ).
    ls-last_changed_at = now.

    READ TABLE gt_buffer ASSIGNING FIELD-SYMBOL(<buf>)
         WITH KEY complaint_no = ls-complaint_no.
    IF sy-subrc = 0.
      ls-flag = COND #( WHEN <buf>-flag = 'C' THEN 'C' ELSE 'U' ).
      <buf> = ls.
    ELSE.
      ls-flag = 'U'.
      INSERT ls INTO TABLE gt_buffer.
    ENDIF.
  ENDMETHOD.

  METHOD delete_complaint.
    READ TABLE gt_buffer ASSIGNING FIELD-SYMBOL(<buf>)
         WITH KEY complaint_no = iv_no.
    IF sy-subrc = 0.
      IF <buf>-flag = 'C'.
        " created and deleted in the same transaction: nothing to save
        DELETE TABLE gt_buffer WITH TABLE KEY complaint_no = iv_no.
      ELSE.
        <buf>-flag = 'D'.
      ENDIF.
    ELSE.
      INSERT VALUE ty_buf( complaint_no = iv_no flag = 'D' ) INTO TABLE gt_buffer.
    ENDIF.
  ENDMETHOD.

  METHOD get_complaint.
    " 1. buffer first (it holds the newest, unsaved state)
    READ TABLE gt_buffer INTO DATA(ls) WITH KEY complaint_no = iv_no.
    IF sy-subrc = 0.
      IF ls-flag <> 'D'.
        rs_row = CORRESPONDING #( ls ).
      ENDIF.
      RETURN.
    ENDIF.
    " 2. otherwise the database
    SELECT SINGLE * FROM zcmp_complaint
      WHERE complaint_no = @iv_no
      INTO CORRESPONDING FIELDS OF @rs_row.
  ENDMETHOD.

  METHOD check_data.
    IF is_data-priority <> 'L' AND is_data-priority <> 'M' AND is_data-priority <> 'H'.
      rv_error = 'Priority must be L, M or H'.
    ELSEIF strlen( condense( is_data-description ) ) < 10.
      rv_error = 'Description must have at least 10 characters'.
    ENDIF.
  ENDMETHOD.

  METHOD change_status.
    DATA(ls) = get_complaint( iv_no ).
    IF ls-complaint_no IS INITIAL.
      rv_error = 'Complaint not found'.
      RETURN.
    ENDIF.

    DATA(allowed) = SWITCH abap_bool( iv_new_status
      WHEN 'W' THEN xsdbool( ls-status = 'N' OR ls-status = 'R' OR ls-status = 'C' )
      WHEN 'R' THEN xsdbool( ls-status = 'W' )
      WHEN 'C' THEN xsdbool( ls-status = 'R' )
      ELSE abap_false ).
    IF allowed = abap_false.
      rv_error = |Status change from { ls-status } to { iv_new_status } is not allowed|.
      RETURN.
    ENDIF.

    IF iv_new_status = 'R' AND iv_resolution IS INITIAL.
      rv_error = 'Please enter a resolution text'.
      RETURN.
    ENDIF.

    ls-status = iv_new_status.
    CASE iv_new_status.
      WHEN 'R'.
        ls-resolution = iv_resolution.
        GET TIME STAMP FIELD ls-resolved_at.
      WHEN 'W'.
        CLEAR ls-resolved_at.
    ENDCASE.
    update_complaint( ls ).
  ENDMETHOD.

  METHOD save.
    DATA lt_create TYPE STANDARD TABLE OF zcmp_complaint WITH EMPTY KEY.
    DATA lt_update LIKE lt_create.
    DATA lt_delete LIKE lt_create.

    LOOP AT gt_buffer ASSIGNING FIELD-SYMBOL(<b>).
      CASE <b>-flag.
        WHEN 'C'.
          APPEND CORRESPONDING #( <b> ) TO lt_create.
        WHEN 'U'.
          APPEND CORRESPONDING #( <b> ) TO lt_update.
        WHEN 'D'.
          APPEND CORRESPONDING #( <b> ) TO lt_delete.
      ENDCASE.
    ENDLOOP.

    IF lt_create IS NOT INITIAL.
      INSERT zcmp_complaint FROM TABLE @lt_create.
    ENDIF.
    IF lt_update IS NOT INITIAL.
      UPDATE zcmp_complaint FROM TABLE @lt_update.
    ENDIF.
    IF lt_delete IS NOT INITIAL.
      DELETE zcmp_complaint FROM TABLE @lt_delete.
    ENDIF.
  ENDMETHOD.

  METHOD clear_buffer.
    CLEAR gt_buffer.
  ENDMETHOD.

ENDCLASS.
