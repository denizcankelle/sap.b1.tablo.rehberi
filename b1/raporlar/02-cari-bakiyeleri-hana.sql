-- Cari bakiyeleri: TARIH gününe kadar kaydedilen fişlerden
-- BAKIYE artıysa cari size borçludur, eksiyse siz cariye borçlusunuz.
-- KART_BAKIYESI anlık bakiyedir (OCRD.Balance); ileri tarihli fiş yoksa BAKIYE ile aynı çıkar.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH FROM DUMMY
)
SELECT c."CardCode" AS CARI_KODU, c."CardName" AS CARI_ADI, c."CardType" AS TUR,
       SUM(j."Debit") AS BORC, SUM(j."Credit") AS ALACAK,
       SUM(j."Debit" - j."Credit") AS BAKIYE,
       c."Balance" AS KART_BAKIYESI
FROM "SEMA"."JDT1" j
JOIN "SEMA"."OCRD" c ON c."CardCode" = j."ShortName"
JOIN P p ON j."RefDate" <= p.TARIH
GROUP BY c."CardCode", c."CardName", c."CardType", c."Balance"
HAVING SUM(j."Debit" - j."Credit") <> 0
ORDER BY TUR, BAKIYE DESC, CARI_KODU;
