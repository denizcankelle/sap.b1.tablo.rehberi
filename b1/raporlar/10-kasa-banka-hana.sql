-- Kasa ve banka bakiyeleri: nakit hesabı olarak işaretlenen ana hesaplar
-- Şirketin banka hesaplarından birine bağlı olan hesap BANKA, diğerleri KASA_VE_DIGER görünür.
-- DOVIZ_BAKIYE yalnızca tek para birimli döviz hesaplarında anlamlıdır.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH FROM DUMMY
), BANKA AS (
    SELECT d."GLAccount", MIN(d."BankCode") AS BANKA_KODU
    FROM "SEMA"."DSC1" d
    GROUP BY d."GLAccount"
)
SELECT a."AcctCode" AS HESAP, a."AcctName" AS HESAP_ADI, a."ActCurr" AS PARA_BIRIMI,
       CASE WHEN b."GLAccount" IS NULL THEN 'KASA_VE_DIGER' ELSE 'BANKA' END AS TUR,
       b.BANKA_KODU,
       SUM(j."Debit" - j."Credit") AS BAKIYE,
       SUM(COALESCE(j."FCDebit", 0) - COALESCE(j."FCCredit", 0)) AS DOVIZ_BAKIYE
FROM "SEMA"."OACT" a
JOIN "SEMA"."JDT1" j ON j."Account" = a."AcctCode"
JOIN P p ON j."RefDate" <= p.TARIH
LEFT JOIN BANKA b ON b."GLAccount" = a."AcctCode"
WHERE a."Finanse" = 'Y'
GROUP BY a."AcctCode", a."AcctName", a."ActCurr", b."GLAccount", b.BANKA_KODU
ORDER BY TUR, HESAP;
