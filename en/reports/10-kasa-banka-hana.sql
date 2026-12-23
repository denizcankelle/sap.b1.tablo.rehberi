-- Cash and bank balances: G/L accounts marked as cash accounts
-- An account linked to one of the house bank accounts is shown as BANK, the others as CASH_AND_OTHER.
-- FC_BALANCE is meaningful only for foreign currency accounts with a single currency.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE FROM DUMMY
), BANK AS (
    SELECT d."GLAccount", MIN(d."BankCode") AS BANK_CODE
    FROM "SCHEMA"."DSC1" d
    GROUP BY d."GLAccount"
)
SELECT a."AcctCode" AS ACCOUNT_CODE, a."AcctName" AS ACCOUNT_NAME, a."ActCurr" AS CURRENCY,
       CASE WHEN b."GLAccount" IS NULL THEN 'CASH_AND_OTHER' ELSE 'BANK' END AS TYPE,
       b.BANK_CODE,
       SUM(j."Debit" - j."Credit") AS BALANCE,
       SUM(COALESCE(j."FCDebit", 0) - COALESCE(j."FCCredit", 0)) AS FC_BALANCE
FROM "SCHEMA"."OACT" a
JOIN "SCHEMA"."JDT1" j ON j."Account" = a."AcctCode"
JOIN P p ON j."RefDate" <= p.AS_OF_DATE
LEFT JOIN BANK b ON b."GLAccount" = a."AcctCode"
WHERE a."Finanse" = 'Y'
GROUP BY a."AcctCode", a."AcctName", a."ActCurr", b."GLAccount", b.BANK_CODE
ORDER BY TYPE, ACCOUNT_CODE;
