-- Business partner balances: from entries posted up to AS_OF_DATE
-- If BALANCE is positive, the business partner owes you; if negative, you owe them.
-- MASTER_BALANCE is the current balance (OCRD.Balance); it equals BALANCE unless there are entries with a later date.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE FROM DUMMY
)
SELECT c."CardCode" AS PARTNER_CODE, c."CardName" AS PARTNER_NAME, c."CardType" AS TYPE,
       SUM(j."Debit") AS DEBIT, SUM(j."Credit") AS CREDIT,
       SUM(j."Debit" - j."Credit") AS BALANCE,
       c."Balance" AS MASTER_BALANCE
FROM "SCHEMA"."JDT1" j
JOIN "SCHEMA"."OCRD" c ON c."CardCode" = j."ShortName"
JOIN P p ON j."RefDate" <= p.AS_OF_DATE
GROUP BY c."CardCode", c."CardName", c."CardType", c."Balance"
HAVING SUM(j."Debit" - j."Credit") <> 0
ORDER BY TYPE, BALANCE DESC, PARTNER_CODE;
