-- =========================================
-- TABLE: PX_EVAL_HEADER
-- =========================================
CREATE TABLE PX_EVAL_HEADER (
    EVAL_ID        NUMBER PRIMARY KEY,
    EMP_ID         NUMBER NOT NULL,
    EVAL_DATE      DATE DEFAULT SYSDATE,
    TOTAL_SCORE    NUMBER,
    FINAL_RATING   VARCHAR2(30),
    STATUS         VARCHAR2(20) DEFAULT 'DRAFT'
);

-- =========================================
-- TABLE: PX_EVAL_DETAILS
-- =========================================
CREATE TABLE PX_EVAL_DETAILS (
    DETAIL_ID   NUMBER PRIMARY KEY,
    EVAL_ID     NUMBER REFERENCES PX_EVAL_HEADER(EVAL_ID),
    CRITERIA    VARCHAR2(100),
    SCORE       NUMBER CHECK (SCORE BETWEEN 0 AND 100)
);