*CLASS lhc_purchasereq DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*
*    METHODS get_instance_features FOR INSTANCE FEATURES
*      keys REQUEST requested_features FOR purchasereq RESULT result.
*
*    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
*      REQUEST requested_authorizations FOR purchasereq RESULT result.
*
*    METHODS approve FOR MODIFY
*       keys FOR ACTION purchasereq~approve RESULT result.
*
*    METHODS reject FOR MODIFY
*       keys FOR ACTION purchasereq~reject RESULT result.
*
*    METHODS submit FOR MODIFY
*       keys FOR ACTION purchasereq~submit RESULT result.
*
*    METHODS setinitialstatus FOR DETERMINE ON MODIFY
*       keys FOR purchasereq~setinitialstatus.
*
*    METHODS setprid FOR DETERMINE ON SAVE
*       keys FOR purchasereq~setprid.
*
*    METHODS validatedepartment FOR VALIDATE ON SAVE
*       keys FOR purchasereq~validatedepartment.
*
*ENDCLASS.
*
*CLASS lhc_purchasereq IMPLEMENTATION.
*
*  METHOD get_instance_features.
*  ENDMETHOD.
*
*  METHOD get_global_authorizations.
*  ENDMETHOD.
*
*  METHOD approve.
*  ENDMETHOD.
*
*  METHOD reject.
*  ENDMETHOD.
*
*  METHOD submit.
*  ENDMETHOD.
*
*  METHOD setinitialstatus.
*  ENDMETHOD.
*
*  METHOD setprid.
*  ENDMETHOD.
*
*  METHOD validatedepartment.
*  ENDMETHOD.
*
*ENDCLASS.
*
*CLASS lhc_purchasereqitem DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*
*    METHODS calculateitemamount FOR DETERMINE ON MODIFY
*       keys FOR purchasereqitem~calculateitemamount.
*
*    METHODS calculatetotal FOR DETERMINE ON MODIFY
*       keys FOR purchasereqitem~calculatetotal.
*
*ENDCLASS.
*
*CLASS lhc_purchasereqitem IMPLEMENTATION.
*
*  METHOD calculateitemamount.
*  ENDMETHOD.
*
*  METHOD calculatetotal.
*  ENDMETHOD.
*
*ENDCLASS.


*CLASS lhc_PurchaseReq DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
*      IMPORTING REQUEST requested_authorizations FOR PurchaseReq RESULT result.
*    METHODS get_instance_features FOR INSTANCE FEATURES
*      IMPORTING keys REQUEST requested_features FOR PurchaseReq RESULT result.
*    METHODS setInitialStatus FOR DETERMINE ON MODIFY
*      IMPORTING keys FOR PurchaseReq~setInitialStatus.
*    METHODS setPrId FOR DETERMINE ON SAVE
*      IMPORTING keys FOR PurchaseReq~setPrId.
*    METHODS validateDepartment FOR VALIDATE ON SAVE
*      IMPORTING keys FOR PurchaseReq~validateDepartment.
*    METHODS submit  FOR MODIFY IMPORTING keys FOR ACTION PurchaseReq~submit  RESULT result.
*    METHODS approve FOR MODIFY IMPORTING keys FOR ACTION PurchaseReq~approve RESULT result.
*    METHODS reject  FOR MODIFY IMPORTING keys FOR ACTION PurchaseReq~reject  RESULT result.
*ENDCLASS.
*
*CLASS lhc_PurchaseReq IMPLEMENTATION.
*
*  METHOD get_global_authorizations.
*    IF requested_authorizations-%create = if_abap_behv=>mk-on.
*      result-%create = if_abap_behv=>auth-allowed.
*    ENDIF.
*    IF requested_authorizations-%update = if_abap_behv=>mk-on.
*      result-%update = if_abap_behv=>auth-allowed.
*    ENDIF.
*    IF requested_authorizations-%delete = if_abap_behv=>mk-on.
*      result-%delete = if_abap_behv=>auth-allowed.
*    ENDIF.
*    IF requested_authorizations-%action-Edit = if_abap_behv=>mk-on.
*      result-%action-Edit = if_abap_behv=>auth-allowed.
*    ENDIF.
*  ENDMETHOD.
*
*  METHOD get_instance_features.
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq FIELDS ( Status ) WITH CORRESPONDING #( keys )
*      RESULT DATA(reqs).
*    result = VALUE #( FOR r IN reqs
*      ( %tky = r-%tky
*        %action-submit  = COND #( WHEN r-Status = 'N'
*                            THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
*        %action-approve = COND #( WHEN r-Status = 'S'
*                            THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
*        %action-reject  = COND #( WHEN r-Status = 'S'
*                            THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled ) ) ).
*  ENDMETHOD.
*
*  METHOD setInitialStatus.
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq FIELDS ( Status ) WITH CORRESPONDING #( keys )
*      RESULT DATA(reqs).
*    DELETE reqs WHERE Status IS NOT INITIAL.
*    CHECK reqs IS NOT INITIAL.
*    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq UPDATE FIELDS ( Status )
*      WITH VALUE #( FOR r IN reqs ( %tky = r-%tky Status = 'N' ) ).
*  ENDMETHOD.
*
*  METHOD setPrId.
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq FIELDS ( PrId ) WITH CORRESPONDING #( keys )
*      RESULT DATA(reqs).
*    DELETE reqs WHERE PrId IS NOT INITIAL.
*    CHECK reqs IS NOT INITIAL.
*
*    " highest PR number already saved
*    SELECT MAX( pr_id ) FROM zpr_hdr INTO @DATA(max_id).
*
*    DATA next_id TYPE zpr_hdr-pr_id.
*    next_id = max_id.
*
*    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.
*    LOOP AT reqs INTO DATA(r).
*      next_id = next_id + 1.
*      APPEND VALUE #( %tky = r-%tky PrId = next_id ) TO updates.
*    ENDLOOP.
*
*    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq UPDATE FIELDS ( PrId ) WITH updates.
*  ENDMETHOD.
*
*  METHOD validateDepartment.
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq FIELDS ( Department ) WITH CORRESPONDING #( keys )
*      RESULT DATA(reqs).
*    LOOP AT reqs INTO DATA(r).
*      APPEND VALUE #( %tky = r-%tky %state_area = 'VAL_DEPT' ) TO reported-purchasereq.
*      IF r-Department <> 'IT' AND r-Department <> 'FIN'
*         AND r-Department <> 'HR' AND r-Department <> 'OPS'.
*        APPEND VALUE #( %tky = r-%tky ) TO failed-purchasereq.
*        APPEND VALUE #( %tky = r-%tky
*          %state_area = 'VAL_DEPT'
*          %element-department = if_abap_behv=>mk-on
*          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                        text = 'Department must be IT, FIN, HR or OPS' ) )
*          TO reported-purchasereq.
*      ENDIF.
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD submit.
*    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq UPDATE FIELDS ( Status )
*      WITH VALUE #( FOR k IN keys ( %tky = k-%tky Status = 'S' ) ).
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(reqs).
*    result = VALUE #( FOR r IN reqs ( %tky = r-%tky %param = r ) ).
*  ENDMETHOD.
*
*  METHOD approve.
*    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq UPDATE FIELDS ( Status )
*      WITH VALUE #( FOR k IN keys ( %tky = k-%tky Status = 'A' ) ).
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(reqs).
*    result = VALUE #( FOR r IN reqs ( %tky = r-%tky %param = r ) ).
*  ENDMETHOD.
*
*  METHOD reject.
*    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq UPDATE FIELDS ( Status )
*      WITH VALUE #( FOR k IN keys ( %tky = k-%tky Status = 'R' ) ).
*    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
*      ENTITY PurchaseReq ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(reqs).
*    result = VALUE #( FOR r IN reqs ( %tky = r-%tky %param = r ) ).
*  ENDMETHOD.
*
*ENDCLASS.


CLASS lhc_PurchaseReq DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    CONSTANTS:
      gc_limit_mgr           TYPE zpr_hdr-total_amount VALUE 10000,
      gc_limit_cfo           TYPE zpr_hdr-total_amount VALUE 100000,
      " set to abap_true when you test with two different users
      gc_block_self_approval TYPE abap_bool VALUE abap_false.

    METHODS has_role IMPORTING iv_role TYPE zpr_users-role
                     RETURNING VALUE(rv_has) TYPE abap_bool.
    METHODS get_rank IMPORTING iv_role TYPE zpr_hdr-required_approver
                     RETURNING VALUE(rv_rank) TYPE i.
    METHODS get_my_rank RETURNING VALUE(rv_rank) TYPE i.
    METHODS get_required_approver IMPORTING iv_total TYPE zpr_hdr-total_amount
                                  RETURNING VALUE(rv_role) TYPE zpr_hdr-required_approver.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR PurchaseReq RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR PurchaseReq RESULT result.
    METHODS setInitialStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR PurchaseReq~setInitialStatus.
    METHODS setPrId FOR DETERMINE ON SAVE
      IMPORTING keys FOR PurchaseReq~setPrId.
    METHODS validateDepartment FOR VALIDATE ON SAVE
      IMPORTING keys FOR PurchaseReq~validateDepartment.
    METHODS submit  FOR MODIFY IMPORTING keys FOR ACTION PurchaseReq~submit  RESULT result.
    METHODS approve FOR MODIFY IMPORTING keys FOR ACTION PurchaseReq~approve RESULT result.
    METHODS reject  FOR MODIFY IMPORTING keys FOR ACTION PurchaseReq~reject  RESULT result.
    METHODS recalcApprover FOR DETERMINE ON SAVE
      keys FOR PurchaseReq~recalcApprover.
ENDCLASS.

CLASS lhc_PurchaseReq IMPLEMENTATION.

  METHOD has_role.
    SELECT SINGLE @abap_true FROM zpr_users
      WHERE user_id = @( cl_abap_context_info=>get_user_technical_name( ) )
        AND role = @iv_role
      INTO @rv_has.
  ENDMETHOD.

  METHOD get_rank.
    rv_rank = SWITCH #( iv_role WHEN 'MGR' THEN 1 WHEN 'CFO' THEN 2 WHEN 'CEO' THEN 3 ELSE 0 ).
  ENDMETHOD.

  METHOD get_my_rank.
    IF has_role( 'CEO' ) = abap_true.
      rv_rank = 3.
    ELSEIF has_role( 'CFO' ) = abap_true.
      rv_rank = 2.
    ELSEIF has_role( 'MGR' ) = abap_true.
      rv_rank = 1.
    ENDIF.
  ENDMETHOD.

  METHOD get_required_approver.
    rv_role = COND #( WHEN iv_total <= gc_limit_mgr THEN 'MGR'
                      WHEN iv_total <= gc_limit_cfo THEN 'CFO'
                      ELSE 'CEO' ).
  ENDMETHOD.

  METHOD get_global_authorizations.
    DATA(is_requester) = has_role( 'REQ' ).
    DATA(is_approver)  = xsdbool( get_my_rank( ) > 0 ).

    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = COND #( WHEN is_requester = abap_true
                               THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%update = if_abap_behv=>mk-on.
      result-%update = COND #( WHEN is_requester = abap_true
                               THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%delete = if_abap_behv=>mk-on.
      result-%delete = COND #( WHEN is_requester = abap_true
                               THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%action-Edit = if_abap_behv=>mk-on.
      result-%action-Edit = COND #( WHEN is_requester = abap_true
                                    THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%action-submit = if_abap_behv=>mk-on.
      result-%action-submit = COND #( WHEN is_requester = abap_true
                                      THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%action-approve = if_abap_behv=>mk-on.
      result-%action-approve = COND #( WHEN is_approver = abap_true
                                       THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%action-reject = if_abap_behv=>mk-on.
      result-%action-reject = COND #( WHEN is_approver = abap_true
                                      THEN if_abap_behv=>auth-allowed ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq
        FIELDS ( Status CreatedBy RequiredApprover ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).

    DATA(me_user) = cl_abap_context_info=>get_user_technical_name( ).
    DATA(my_rank) = get_my_rank( ).

    result = VALUE #( FOR r IN reqs
      LET is_active   = xsdbool( r-%is_draft = if_abap_behv=>mk-off )
          is_new      = xsdbool( r-%is_draft = if_abap_behv=>mk-on OR r-Status = 'N' )
          is_editable = xsdbool( r-%is_draft = if_abap_behv=>mk-on
                                 OR r-Status = 'N' OR r-Status = 'S' )
          is_owner    = xsdbool( r-%is_draft = if_abap_behv=>mk-on OR r-CreatedBy = me_user )
          can_decide  = xsdbool( r-Status = 'S' AND my_rank > 0
                                 AND my_rank >= get_rank( r-RequiredApprover )
                                 AND ( gc_block_self_approval = abap_false
                                       OR r-CreatedBy <> me_user ) )
      IN
      ( %tky = r-%tky
        %features-%update = COND #( WHEN is_editable = abap_true AND is_owner = abap_true
                          THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %features-%delete = COND #( WHEN is_new = abap_true AND is_owner = abap_true
                          THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-Edit = COND #( WHEN is_editable = abap_true AND is_owner = abap_true
                               THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-submit = COND #( WHEN is_active = abap_true AND is_new = abap_true
                                      AND is_owner = abap_true
                                 THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-approve = COND #( WHEN is_active = abap_true AND can_decide = abap_true
                                  THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
        %action-reject = COND #( WHEN is_active = abap_true AND can_decide = abap_true
                                 THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled ) ) ).
  ENDMETHOD.

  METHOD setInitialStatus.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).
    DELETE reqs WHERE Status IS NOT INITIAL.
    CHECK reqs IS NOT INITIAL.
    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( Status )
      WITH VALUE #( FOR r IN reqs ( %tky = r-%tky Status = 'N' ) ).
  ENDMETHOD.

  METHOD setPrId.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( PrId ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).
    DELETE reqs WHERE PrId IS NOT INITIAL.
    CHECK reqs IS NOT INITIAL.

    SELECT MAX( pr_id ) FROM zpr_hdr INTO @DATA(max_id).
    DATA next_id TYPE zpr_hdr-pr_id.
    next_id = max_id.

    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.
    LOOP AT reqs INTO DATA(r).
      next_id = next_id + 1.
      APPEND VALUE #( %tky = r-%tky PrId = next_id ) TO updates.
    ENDLOOP.
    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( PrId ) WITH updates.
  ENDMETHOD.

  METHOD validateDepartment.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( Department ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).
    LOOP AT reqs INTO DATA(r).
      APPEND VALUE #( %tky = r-%tky %state_area = 'VAL_DEPT' ) TO reported-purchasereq.
      IF r-Department <> 'IT' AND r-Department <> 'FIN'
         AND r-Department <> 'HR' AND r-Department <> 'OPS'.
        APPEND VALUE #( %tky = r-%tky ) TO failed-purchasereq.
        APPEND VALUE #( %tky = r-%tky
          %state_area = 'VAL_DEPT'
          %element-department = if_abap_behv=>mk-on
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = 'Department must be IT, FIN, HR or OPS' ) )
          TO reported-purchasereq.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( TotalAmount ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq BY \_Item FIELDS ( PrUuid ItemAmount ) WITH CORRESPONDING #( keys )
      RESULT DATA(items).

    DATA(me_user) = cl_abap_context_info=>get_user_technical_name( ).
    GET TIME STAMP FIELD DATA(now).
    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.

    LOOP AT reqs INTO DATA(r).
      IF NOT line_exists( items[ PrUuid = r-PrUuid ] ) OR r-TotalAmount <= 0.
        APPEND VALUE #( %tky = r-%tky ) TO failed-purchasereq.
        APPEND VALUE #( %tky = r-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                   text = 'Add at least one item with an amount above 0 before submitting' ) )
          TO reported-purchasereq.
        CONTINUE.
      ENDIF.
      DATA(level) = get_required_approver( r-TotalAmount ).
      APPEND VALUE #( %tky = r-%tky
                      Status = 'S'
                      RequiredApprover = level
                      SubmittedBy = me_user
                      SubmittedAt = now ) TO updates.
      APPEND VALUE #( %tky = r-%tky
        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                 text = |Submitted. Waiting for { level } approval| ) )
        TO reported-purchasereq.
    ENDLOOP.

    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( Status RequiredApprover SubmittedBy SubmittedAt )
      WITH updates.

    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(result_reqs).
    result = VALUE #( FOR x IN result_reqs ( %tky = x-%tky %param = x ) ).
  ENDMETHOD.

  METHOD approve.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( Status CreatedBy RequiredApprover ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).

    DATA(me_user) = cl_abap_context_info=>get_user_technical_name( ).
    DATA(my_rank) = get_my_rank( ).
    GET TIME STAMP FIELD DATA(now).
    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.

    LOOP AT reqs INTO DATA(r).
      DATA(err) = COND string(
        WHEN r-Status <> 'S' THEN 'Only submitted requests can be approved'
        WHEN my_rank < get_rank( r-RequiredApprover )
          THEN |This request needs { r-RequiredApprover } approval|
        WHEN gc_block_self_approval = abap_true AND r-CreatedBy = me_user
          THEN 'You cannot approve your own request' ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = r-%tky ) TO failed-purchasereq.
        APPEND VALUE #( %tky = r-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-purchasereq.
        CONTINUE.
      ENDIF.
      APPEND VALUE #( %tky = r-%tky Status = 'A' ApprovedBy = me_user ApprovedAt = now )
        TO updates.
      APPEND VALUE #( %tky = r-%tky
        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                                      text = 'Purchase request approved' ) )
        TO reported-purchasereq.
    ENDLOOP.

    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( Status ApprovedBy ApprovedAt ) WITH updates.

    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(result_reqs).
    result = VALUE #( FOR x IN result_reqs ( %tky = x-%tky %param = x ) ).
  ENDMETHOD.

  METHOD reject.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( Status CreatedBy RequiredApprover ) WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).

    DATA(me_user) = cl_abap_context_info=>get_user_technical_name( ).
    DATA(my_rank) = get_my_rank( ).
    GET TIME STAMP FIELD DATA(now).
    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.

    LOOP AT reqs INTO DATA(r).
      READ TABLE keys INTO DATA(k) WITH KEY %tky = r-%tky.
      DATA(err) = COND string(
        WHEN r-Status <> 'S' THEN 'Only submitted requests can be rejected'
        WHEN my_rank < get_rank( r-RequiredApprover )
          THEN |This request needs { r-RequiredApprover } approval|
        WHEN gc_block_self_approval = abap_true AND r-CreatedBy = me_user
          THEN 'You cannot reject your own request'
        WHEN k-%param-Reason IS INITIAL THEN 'Please enter a rejection reason' ).
      IF err IS NOT INITIAL.
        APPEND VALUE #( %tky = r-%tky ) TO failed-purchasereq.
        APPEND VALUE #( %tky = r-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = err ) ) TO reported-purchasereq.
        CONTINUE.
      ENDIF.
      APPEND VALUE #( %tky = r-%tky Status = 'R' ApprovedBy = me_user ApprovedAt = now
                      RejectReason = k-%param-Reason ) TO updates.
      APPEND VALUE #( %tky = r-%tky
        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                                      text = 'Purchase request rejected' ) )
        TO reported-purchasereq.
    ENDLOOP.

    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( Status ApprovedBy ApprovedAt RejectReason )
      WITH updates.

    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(result_reqs).
    result = VALUE #( FOR x IN result_reqs ( %tky = x-%tky %param = x ) ).
  ENDMETHOD.

  METHOD recalcApprover.

  READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq FIELDS ( Status TotalAmount RequiredApprover )
      WITH CORRESPONDING #( keys )
      RESULT DATA(reqs).
    DELETE reqs WHERE Status <> 'S'.
    CHECK reqs IS NOT INITIAL.

    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.
    LOOP AT reqs INTO DATA(r).
      DATA(level) = get_required_approver( r-TotalAmount ).
      IF level <> r-RequiredApprover.
        APPEND VALUE #( %tky = r-%tky RequiredApprover = level ) TO updates.
        APPEND VALUE #( %tky = r-%tky
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-information
                   text = |Approver level changed to { level } because the total changed| ) )
          TO reported-purchasereq.
      ENDIF.
    ENDLOOP.
    CHECK updates IS NOT INITIAL.

    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( RequiredApprover ) WITH updates.

  ENDMETHOD.

ENDCLASS.


CLASS lhc_PurchaseReqItem DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS calculateItemAmount FOR DETERMINE ON MODIFY
      IMPORTING keys FOR PurchaseReqItem~calculateItemAmount.
    METHODS calculateTotal FOR DETERMINE ON MODIFY
      IMPORTING keys FOR PurchaseReqItem~calculateTotal.
ENDCLASS.

CLASS lhc_PurchaseReqItem IMPLEMENTATION.

  METHOD calculateItemAmount.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReqItem FIELDS ( Quantity UnitPrice ) WITH CORRESPONDING #( keys )
      RESULT DATA(items).
    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReqItem UPDATE FIELDS ( ItemAmount )
      WITH VALUE #( FOR i IN items
                    ( %tky = i-%tky ItemAmount = i-Quantity * i-UnitPrice ) ).
  ENDMETHOD.

  METHOD calculateTotal.
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReqItem BY \_Header FIELDS ( PrUuid )
      WITH CORRESPONDING #( keys ) RESULT DATA(headers).
    READ ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq BY \_Item FIELDS ( ItemAmount )
      WITH CORRESPONDING #( headers ) RESULT DATA(items).

    DATA updates TYPE TABLE FOR UPDATE zi_pr_hdr\\PurchaseReq.
    DATA total TYPE zpr_hdr-total_amount.
    LOOP AT headers INTO DATA(h).
      CLEAR total.
      LOOP AT items INTO DATA(i) WHERE PrUuid = h-PrUuid.
        total = total + i-ItemAmount.
      ENDLOOP.
      APPEND VALUE #( %tky = h-%tky TotalAmount = total ) TO updates.
    ENDLOOP.
    MODIFY ENTITIES OF zi_pr_hdr IN LOCAL MODE
      ENTITY PurchaseReq UPDATE FIELDS ( TotalAmount ) WITH updates.
  ENDMETHOD.

ENDCLASS.
