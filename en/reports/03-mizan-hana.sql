-- Trial balance: opening balance and period movements by G/L account
-- Business partner lines are summed in the control account (JDT1.Account).
-- If the accounts are segmented, use OACT.FormatCode instead of ACCOUNT_CODE.
-- If the year-end closing entry has been posted, it is included in the amounts; use JDT1.TransType to separate it.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS DATE_FROM, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS DATE_TO FROM DUMMY
)
SELECT a."AcctCode" AS ACCOUNT_CODE, a."AcctName" AS ACCOUNT_NAME,
       SUM(CASE WHEN j."RefDate" < p.DATE_FROM THEN j."Debit" - j."Credit" ELSE 0 END) AS OPENING,
       SUM(CASE WHEN j."RefDate" >= p.DATE_FROM THEN j."Debit" ELSE 0 END) AS DEBIT,
       SUM(CASE WHEN j."RefDate" >= p.DATE_FROM THEN j."Credit" ELSE 0 END) AS CREDIT,
       SUM(j."Debit" - j."Credit") AS BALANCE
FROM "SCHEMA"."JDT1" j
JOIN P p ON j."RefDate" <= p.DATE_TO
JOIN "SCHEMA"."OACT" a ON a."AcctCode" = j."Account"
GROUP BY a."AcctCode", a."AcctName"
ORDER BY ACCOUNT_CODE;
