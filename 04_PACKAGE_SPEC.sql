CREATE OR REPLACE PACKAGE PX_EVAL_PKG AS

    PROCEDURE CHANGE_STATUS(
        p_eval_id    NUMBER,
        p_new_status VARCHAR2
    );

END PX_EVAL_PKG;
/