-- Son kullanma tarihi yaklaşan partiler: stokta kalanlar, depo bazında
-- KALAN_GUN eksiyse süre geçmiştir. ExpDate girilmemiş partiler listelenmez.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH, 90 AS GUN
)
SELECT b.ItemCode AS KALEM_KODU, i.ItemName AS KALEM_ADI, b.DistNumber AS PARTI_NO,
       q.WhsCode AS DEPO, q.Quantity AS MIKTAR, b.ExpDate AS SON_KULLANMA,
       DATEDIFF(day, p.TARIH, b.ExpDate) AS KALAN_GUN
FROM [OBTN] b
JOIN [OBTQ] q ON q.MdAbsEntry = b.AbsEntry
JOIN [OITM] i ON i.ItemCode = b.ItemCode
CROSS JOIN P p
WHERE q.Quantity > 0 AND DATEDIFF(day, p.TARIH, b.ExpDate) <= p.GUN
ORDER BY KALAN_GUN, KALEM_KODU, PARTI_NO, DEPO;
