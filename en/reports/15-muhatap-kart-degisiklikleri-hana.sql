-- Business partner changes: comparison of two consecutive versions of the record
-- Previous versions are in ACRD, the current version in OCRD. Only rows where one of the four selected fields changed are listed.
-- If the history has been cleaned up (OCLC), old changes are not shown.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS DATE_FROM FROM DUMMY
), VERSIONS AS (
    SELECT "CardCode", "LogInstanc" AS SEQ, "CardName", "LicTradNum", "CreditLine", "GroupNum", "UserSign2", "UpdateDate" FROM "SCHEMA"."ACRD"
    UNION ALL
    SELECT "CardCode", 999999999, "CardName", "LicTradNum", "CreditLine", "GroupNum", "UserSign2", "UpdateDate" FROM "SCHEMA"."OCRD"
), COMPARED AS (
    SELECT h."CardCode", h.SEQ, h."CardName", h."LicTradNum", h."CreditLine", h."GroupNum", h."UserSign2", h."UpdateDate",
           ROW_NUMBER() OVER (PARTITION BY h."CardCode" ORDER BY h.SEQ) AS ROW_NO,
           LAG(h."CardName") OVER (PARTITION BY h."CardCode" ORDER BY h.SEQ) AS OLD_NAME,
           LAG(h."LicTradNum") OVER (PARTITION BY h."CardCode" ORDER BY h.SEQ) AS OLD_TAX_NO,
           LAG(h."CreditLine") OVER (PARTITION BY h."CardCode" ORDER BY h.SEQ) AS OLD_LIMIT,
           LAG(h."GroupNum") OVER (PARTITION BY h."CardCode" ORDER BY h.SEQ) AS OLD_TERMS
    FROM VERSIONS h
)
SELECT k."CardCode" AS PARTNER_CODE, k."UpdateDate" AS CHANGE_DATE, u."U_NAME" AS CHANGED_BY,
       k.OLD_NAME, k."CardName" AS NEW_NAME, k.OLD_TAX_NO, k."LicTradNum" AS NEW_TAX_NO,
       k.OLD_LIMIT, k."CreditLine" AS NEW_LIMIT, eo."PymntGroup" AS OLD_PAYMENT_TERMS, yo."PymntGroup" AS NEW_PAYMENT_TERMS
FROM COMPARED k
JOIN P p ON k."UpdateDate" >= p.DATE_FROM
LEFT JOIN "SCHEMA"."OUSR" u ON u."USERID" = k."UserSign2"
LEFT JOIN "SCHEMA"."OCTG" eo ON eo."GroupNum" = k.OLD_TERMS
LEFT JOIN "SCHEMA"."OCTG" yo ON yo."GroupNum" = k."GroupNum"
WHERE k.ROW_NO > 1
  AND (COALESCE(k.OLD_NAME, '') <> COALESCE(k."CardName", '')
    OR COALESCE(k.OLD_TAX_NO, '') <> COALESCE(k."LicTradNum", '')
    OR COALESCE(k.OLD_LIMIT, 0) <> COALESCE(k."CreditLine", 0)
    OR k.OLD_TERMS <> k."GroupNum")
ORDER BY PARTNER_CODE, k.SEQ;
