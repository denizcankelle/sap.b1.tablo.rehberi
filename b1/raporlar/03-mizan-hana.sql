-- Mizan: ana hesap bazında devir ve dönem hareketi
-- Muhatap satırları kontrol hesabında toplanır (JDT1.Account).
-- Hesaplar bölümlü ise HESAP yerine OACT.FormatCode kullanın.
-- Yıl sonu kapanış fişi kaydedildiyse tutarlara girer; ayırmak için JDT1.TransType alanına bakın.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BASLANGIC, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS BITIS FROM DUMMY
)
SELECT a."AcctCode" AS HESAP, a."AcctName" AS HESAP_ADI,
       SUM(CASE WHEN j."RefDate" < p.BASLANGIC THEN j."Debit" - j."Credit" ELSE 0 END) AS DEVIR,
       SUM(CASE WHEN j."RefDate" >= p.BASLANGIC THEN j."Debit" ELSE 0 END) AS BORC,
       SUM(CASE WHEN j."RefDate" >= p.BASLANGIC THEN j."Credit" ELSE 0 END) AS ALACAK,
       SUM(j."Debit" - j."Credit") AS BAKIYE
FROM "SEMA"."JDT1" j
JOIN P p ON j."RefDate" <= p.BITIS
JOIN "SEMA"."OACT" a ON a."AcctCode" = j."Account"
GROUP BY a."AcctCode", a."AcctName"
ORDER BY HESAP;
