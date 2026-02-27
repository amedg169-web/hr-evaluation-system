CREATE OR REPLACE PACKAGE BODY PX_EVAL_PKG AS

    PROCEDURE CHANGE_STATUS(
        p_eval_id    NUMBER,
        p_new_status VARCHAR2
    ) IS
        v_current_status VARCHAR2(20);
    BEGIN

        SELECT STATUS
        INTO v_current_status
        FROM PX_EVAL_HEADER
        WHERE EVAL_ID = p_eval_id;

        IF v_current_status = 'DRAFT'
           AND p_new_status IN ('SUBMITTED','REJECTED') THEN

            UPDATE PX_EVAL_HEADER
            SET STATUS = p_new_status
            WHERE EVAL_ID = p_eval_id;

        ELSIF v_current_status = 'SUBMITTED'
              AND p_new_status IN ('APPROVED','REJECTED') THEN

            UPDATE PX_EVAL_HEADER
            SET STATUS = p_new_status
            WHERE EVAL_ID = p_eval_id;

        ELSE
            RAISE_APPLICATION_ERROR(
                -20020,
                'Invalid status transition.'
            );
        END IF;

    END CHANGE_STATUS;

END PX_EVAL_PKG;
/