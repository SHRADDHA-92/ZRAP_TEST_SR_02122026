*CLASS lhc_complaint DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*
*    METHODS get_instance_features FOR INSTANCE FEATURES
*      keys REQUEST requested_features FOR complaint RESULT result.
*
*    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
*      REQUEST requested_authorizations FOR complaint RESULT result.
*
*    METHODS create FOR MODIFY
*       entities FOR CREATE complaint.
*
*    METHODS update FOR MODIFY
*       entities FOR UPDATE complaint.
*
*    METHODS delete FOR MODIFY
*       keys FOR DELETE complaint.
*
*    METHODS read FOR READ
*       keys FOR READ complaint RESULT result.
*
*    METHODS lock FOR LOCK
*       keys FOR LOCK complaint.
*
*    METHODS close FOR MODIFY
*       keys FOR ACTION complaint~close RESULT result.
*
*    METHODS reopen FOR MODIFY
*       keys FOR ACTION complaint~reopen RESULT result.
*
*    METHODS resolve FOR MODIFY
*       keys FOR ACTION complaint~resolve RESULT result.
*
*    METHODS startwork FOR MODIFY
*       keys FOR ACTION complaint~startwork RESULT result.
*
*ENDCLASS.
*
*CLASS lhc_complaint IMPLEMENTATION.
*
*  METHOD get_instance_features.
*  ENDMETHOD.
*
*  METHOD get_global_authorizations.
*  ENDMETHOD.
*
*  METHOD create.
*  ENDMETHOD.
*
*  METHOD update.
*  ENDMETHOD.
*
*  METHOD delete.
*  ENDMETHOD.
*
*  METHOD read.
*  ENDMETHOD.
*
*  METHOD lock.
*  ENDMETHOD.
*
*  METHOD close.
*  ENDMETHOD.
*
*  METHOD reopen.
*  ENDMETHOD.
*
*  METHOD resolve.
*  ENDMETHOD.
*
*  METHOD startwork.
*  ENDMETHOD.
*
*ENDCLASS.
*
*CLASS lsc_zi_complaint DEFINITION INHERITING FROM cl_abap_behavior_saver.
*  PROTECTED SECTION.
*
*    METHODS finalize REDEFINITION.
*
*    METHODS check_before_save REDEFINITION.
*
*    METHODS save REDEFINITION.
*
*    METHODS cleanup REDEFINITION.
*
*    METHODS cleanup_finalize REDEFINITION.
*
*ENDCLASS.
*
*CLASS lsc_zi_complaint IMPLEMENTATION.
*
*  METHOD finalize.
*  ENDMETHOD.
*
*  METHOD check_before_save.
*  ENDMETHOD.
*
*  METHOD save.
*  ENDMETHOD.
*
*  METHOD cleanup.
*  ENDMETHOD.
*
*  METHOD cleanup_finalize.
*  ENDMETHOD.
*
*ENDCLASS.




CLASS lhc_Complaint DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    TYPES ty_entity TYPE STRUCTURE FOR READ RESULT zi_complaint\\Complaint.

    METHODS map_row IMPORTING is_row TYPE zcl_cmp_api=>ty_row
                    RETURNING VALUE(rs_entity) TYPE ty_entity.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Complaint RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Complaint RESULT result.
    METHODS create FOR MODIFY IMPORTING entities FOR CREATE Complaint.
    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE Complaint.
    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE Complaint.
    METHODS read   FOR READ   IMPORTING keys FOR READ Complaint RESULT result.
    METHODS lock   FOR LOCK   IMPORTING keys FOR LOCK Complaint.
    METHODS startWork FOR MODIFY IMPORTING keys FOR ACTION Complaint~startWork RESULT result.
    METHODS resolve   FOR MODIFY IMPORTING keys FOR ACTION Complaint~resolve   RESULT result.
    METHODS close     FOR MODIFY IMPORTING keys FOR ACTION Complaint~close     RESULT result.
    METHODS reopen    FOR MODIFY IMPORTING keys FOR ACTION Complaint~reopen    RESULT result.
ENDCLASS.

CLASS lhc_Complaint IMPLEMENTATION.

  METHOD map_row.
    rs_entity = VALUE #(
      ComplaintNo       = is_row-complaint_no
      CustomerName      = is_row-customer_name
      Product           = is_row-product
      Description       = is_row-description
      Priority          = is_row-priority
      Status            = is_row-status
      StatusText        = SWITCH #( is_row-status WHEN 'N' THEN 'New' WHEN 'W' THEN 'In Progress'
                                    WHEN 'R' THEN 'Resolved' WHEN 'C' THEN 'Closed' ELSE 'Unknown' )
      StatusCriticality = SWITCH #( is_row-status WHEN 'N' THEN 2 WHEN 'W' THEN 2
                                    WHEN 'R' THEN 3 ELSE 0 )
      Resolution        = is_row-resolution
      CreatedBy         = is_row-created_by
      CreatedAt         = is_row-created_at
      ResolvedAt        = is_row-resolved_at
      LastChangedAt     = is_row-last_changed_at ).
  ENDMETHOD.

  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%update = if_abap_behv=>mk-on.
      result-%update = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%delete = if_abap_behv=>mk-on.
      result-%delete = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%action-startWork = if_abap_behv=>mk-on.
      result-%action-startWork = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%action-resolve = if_abap_behv=>mk-on.
      result-%action-resolve = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%action-close = if_abap_behv=>mk-on.
      result-%action-close = if_abap_behv=>auth-allowed.
    ENDIF.
    IF requested_authorizations-%action-reopen = if_abap_behv=>mk-on.
      result-%action-reopen = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zi_complaint IN LOCAL MODE
      ENTITY Complaint FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(rows).

    result = VALUE #( FOR r IN rows
      ( %tky = r-%tky

        %features-%update = COND #( WHEN r-Status = 'N' OR r-Status = 'W'
                              THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %features-%delete = COND #( WHEN r-Status = 'N'
                              THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-startWork = COND #( WHEN r-Status = 'N'
                              THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-resolve   = COND #( WHEN r-Status = 'W'
                              THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-close     = COND #( WHEN r-Status = 'R'
                              THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-reopen    = COND #( WHEN r-Status = 'R' OR r-Status = 'C'
                              THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled ) ) ).
  ENDMETHOD.

  METHOD create.
    LOOP AT entities INTO DATA(e).
      DATA(err) = zcl_cmp_api=>create_complaint(
                    VALUE #( complaint_no  = e-ComplaintNo
                             customer_name = e-CustomerName
                             product       = e-Product
                             description   = e-Description
                             priority      = e-Priority ) ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %cid = e-%cid ) TO failed-complaint.
        APPEND VALUE #( %cid = e-%cid
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-complaint.
        CONTINUE.
      ENDIF.
      " external numbering: tell RAP which key belongs to this create request
      APPEND VALUE #( %cid = e-%cid ComplaintNo = e-ComplaintNo ) TO mapped-complaint.
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    LOOP AT entities INTO DATA(e).
      DATA(row) = zcl_cmp_api=>get_complaint( e-ComplaintNo ).
      IF row-complaint_no IS INITIAL.
        APPEND VALUE #( %tky = e-%tky
                        %fail-cause = if_abap_behv=>cause-not_found ) TO failed-complaint.
        CONTINUE.
      ENDIF.
      IF e-%control-CustomerName = if_abap_behv=>mk-on.
        row-customer_name = e-CustomerName.
      ENDIF.
      IF e-%control-Product = if_abap_behv=>mk-on.
        row-product = e-Product.
      ENDIF.
      IF e-%control-Description = if_abap_behv=>mk-on.
        row-description = e-Description.
      ENDIF.
      IF e-%control-Priority = if_abap_behv=>mk-on.
        row-priority = e-Priority.
      ENDIF.

      " the check that a validation would do in a managed BO
      DATA(err) = zcl_cmp_api=>check_data( row ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = e-%tky ) TO failed-complaint.
        APPEND VALUE #( %tky = e-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-complaint.
        CONTINUE.
      ENDIF.

      zcl_cmp_api=>update_complaint( row ).
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    LOOP AT keys INTO DATA(k).
      zcl_cmp_api=>delete_complaint( k-ComplaintNo ).
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    LOOP AT keys INTO DATA(k).
      DATA(row) = zcl_cmp_api=>get_complaint( k-ComplaintNo ).
      IF row-complaint_no IS INITIAL.
        APPEND VALUE #( %key = k-%key
                        %fail-cause = if_abap_behv=>cause-not_found ) TO failed-complaint.
        CONTINUE.
      ENDIF.
      APPEND map_row( row ) TO result.
    ENDLOOP.
  ENDMETHOD.

  METHOD lock.
    " Learning version: no real lock.
    " In production you would call an enqueue lock object here and
    " report a conflict in failed / reported when the lock is taken.
  ENDMETHOD.

  METHOD startWork.
    LOOP AT keys INTO DATA(k).
      DATA(err) = zcl_cmp_api=>change_status( iv_no = k-ComplaintNo iv_new_status = 'W' ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = k-%tky ) TO failed-complaint.
        APPEND VALUE #( %tky = k-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-complaint.
        CONTINUE.
      ENDIF.
      APPEND VALUE #( %tky = k-%tky
                      %param = map_row( zcl_cmp_api=>get_complaint( k-ComplaintNo ) ) ) TO result.
    ENDLOOP.
  ENDMETHOD.

  METHOD resolve.
    LOOP AT keys INTO DATA(k).
      DATA(err) = zcl_cmp_api=>change_status( iv_no         = k-ComplaintNo
                                              iv_new_status = 'R'
                                              iv_resolution = k-%param-Resolution ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = k-%tky ) TO failed-complaint.
        APPEND VALUE #( %tky = k-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-complaint.
        CONTINUE.
      ENDIF.
      APPEND VALUE #( %tky = k-%tky
                      %param = map_row( zcl_cmp_api=>get_complaint( k-ComplaintNo ) ) ) TO result.
    ENDLOOP.
  ENDMETHOD.

  METHOD close.
    LOOP AT keys INTO DATA(k).
      DATA(err) = zcl_cmp_api=>change_status( iv_no = k-ComplaintNo iv_new_status = 'C' ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = k-%tky ) TO failed-complaint.
        APPEND VALUE #( %tky = k-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-complaint.
        CONTINUE.
      ENDIF.
      APPEND VALUE #( %tky = k-%tky
                      %param = map_row( zcl_cmp_api=>get_complaint( k-ComplaintNo ) ) ) TO result.
    ENDLOOP.
  ENDMETHOD.

  METHOD reopen.
    LOOP AT keys INTO DATA(k).
      DATA(err) = zcl_cmp_api=>change_status( iv_no = k-ComplaintNo iv_new_status = 'W' ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = k-%tky ) TO failed-complaint.
        APPEND VALUE #( %tky = k-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-complaint.
        CONTINUE.
      ENDIF.
      APPEND VALUE #( %tky = k-%tky
                      %param = map_row( zcl_cmp_api=>get_complaint( k-ComplaintNo ) ) ) TO result.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.


CLASS lsc_zi_complaint DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS save REDEFINITION.
    METHODS cleanup_finalize REDEFINITION.
ENDCLASS.

CLASS lsc_zi_complaint IMPLEMENTATION.
  METHOD save.
    " SAVE PHASE: write the buffer to the database
    zcl_cmp_api=>save( ).
  ENDMETHOD.

  METHOD cleanup_finalize.
    zcl_cmp_api=>clear_buffer( ).
  ENDMETHOD.
ENDCLASS.
