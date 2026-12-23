-- Cari bakiyeleri: TARIH gününe kadar kaydedilen fişlerden
-- BAKIYE artıysa cari size borçludur, eksiyse siz cariye borçlusunuz.
-- KART_BAKIYESI anlık bakiyedir (OCRD.Balance); ileri tarihli fiş yoksa BAKIYE ile aynı çıkar.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH
)
SELECT c.CardCode AS CARI_KODU, c.CardName AS CARI_ADI, c.CardType AS TUR,
       SUM(j.Debit) AS BORC, SUM(j.Credit) AS ALACAK,
       SUM(j.Debit - j.Credit) AS BAKIYE,
       c.Balance AS KART_BAKIYESI
FROM [JDT1] j
JOIN [OCRD] c ON c.CardCode = j.ShortName
JOIN P p ON j.RefDate <= p.TARIH
GROUP BY c.CardCode, c.CardName, c.CardType, c.Balance
HAVING SUM(j.Debit - j.Credit) <> 0
ORDER BY TUR, BAKIYE DESC, CARI_KODU;
