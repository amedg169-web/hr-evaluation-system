-- =========================================
-- Auto Calculate Total Score + Rating
-- =========================================
CREATE OR REPLACE TRIGGER PX_CALC_TOTAL_TRG
AFTER INSERT OR UPDATE OR DELETE ON PX_EVAL_DETAILS
FOR EACH ROW
DECLARE
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(SCORE),0)
    INTO v_total
    FROM PX_EVAL_DETAILS
    WHERE EVAL_ID = NVL(:NEW.EVAL_ID, :OLD.EVAL_ID);

    UPDATE PX_EVAL_HEADER
    SET TOTAL_SCORE = v_total,
        FINAL_RATING =
            CASE
                WHEN v_total >= 90 THEN 'EXCELLENT'
                WHEN v_total >= 80 THEN 'VERY GOOD'
                WHEN v_total >= 70 THEN 'GOOD'
                WHEN v_total >= 60 THEN 'FAIR'
                ELSE 'POOR'
            END
    WHERE EVAL_ID = NVL(:NEW.EVAL_ID, :OLD.EVAL_ID);
END;
/