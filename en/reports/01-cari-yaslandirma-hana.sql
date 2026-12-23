-- Receivables aging: open items by due date
-- Source: the open amounts of the journal lines (BalDueDeb, BalDueCred). Installments are separate lines; payments not yet cleared appear as negative.
-- PARTNER_TYPE: C customer, S vendor (for vendors, what you owe appears as negative).
-- AS_OF_DATE is used only to calculate the days overdue. It does not give the open items of a past date.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE, 'C' AS PARTNER_TYPE FROM DUMMY
), OPEN_ITEMS AS (
    SELECT c."CardCode", c."CardName",
           j."BalDueDeb" - j."BalDueCred" AS OPEN_AMOUNT,
           DAYS_BETWEEN(j."DueDate", p.AS_OF_DATE) AS DAYS_LATE
    FROM "SCHEMA"."JDT1" j
    JOIN "SCHEMA"."OCRD" c ON c."CardCode" = j."ShortName"
    JOIN P p ON p.PARTNER_TYPE = c."CardType"
    WHERE j."BalDueDeb" <> j."BalDueCred"
)
SELECT k."CardCode" AS PARTNER_CODE, k."CardName" AS PARTNER_NAME,
       SUM(k.OPEN_AMOUNT) AS TOTAL,
       SUM(CASE WHEN k.DAYS_LATE <= 0 THEN k.OPEN_AMOUNT ELSE 0 END) AS NOT_DUE,
       SUM(CASE WHEN k.DAYS_LATE BETWEEN 1 AND 30 THEN k.OPEN_AMOUNT ELSE 0 END) AS DAYS_1_30,
       SUM(CASE WHEN k.DAYS_LATE BETWEEN 31 AND 60 THEN k.OPEN_AMOUNT ELSE 0 END) AS DAYS_31_60,
       SUM(CASE WHEN k.DAYS_LATE BETWEEN 61 AND 90 THEN k.OPEN_AMOUNT ELSE 0 END) AS DAYS_61_90,
       SUM(CASE WHEN k.DAYS_LATE > 90 THEN k.OPEN_AMOUNT ELSE 0 END) AS DAYS_OVER_90
FROM OPEN_ITEMS k
GROUP BY k."CardCode", k."CardName"
ORDER BY TOTAL DESC, PARTNER_CODE;
