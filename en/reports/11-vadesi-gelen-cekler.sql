-- Checks coming due: due within DAYS days from today
-- RECEIVED: customer checks not deposited, endorsed or canceled. ISSUED: checks in outgoing payments that are not canceled.
-- Whether the bank has paid an issued check is not shown here; compare with the bank statement.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS AS_OF_DATE, 30 AS DAYS
), CHECKS AS (
    SELECT 'RECEIVED' AS DIRECTION, c.CheckNum, c.CheckDate AS DUE_DATE, c.CardCode, c.BankCode,
           c.CheckSum AS AMOUNT, c.Currency
    FROM [OCHH] c
    WHERE c.Deposited = 'N' AND c.Canceled = 'N' AND COALESCE(c.Converted, 'N') <> 'Y'
    UNION ALL
    SELECT 'ISSUED', v.CheckNum, v.DueDate, o.CardCode, v.BankCode, v.CheckSum, v.Currency
    FROM [VPM1] v
    JOIN [OVPM] o ON o.DocEntry = v.DocNum
    WHERE o.Canceled = 'N'
)
SELECT k.DIRECTION, k.CheckNum AS CHECK_NO, k.DUE_DATE, k.CardCode AS PARTNER_CODE, m.CardName AS PARTNER_NAME,
       k.BankCode AS BANK, k.AMOUNT, k.Currency AS CURRENCY,
       DATEDIFF(day, p.AS_OF_DATE, k.DUE_DATE) AS DAYS_LEFT
FROM CHECKS k
CROSS JOIN P p
LEFT JOIN [OCRD] m ON m.CardCode = k.CardCode
WHERE DATEDIFF(day, p.AS_OF_DATE, k.DUE_DATE) BETWEEN 0 AND p.DAYS
ORDER BY k.DUE_DATE, k.DIRECTION, CHECK_NO;
