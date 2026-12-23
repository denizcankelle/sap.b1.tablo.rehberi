-- Hareketsiz stoklar: GUN_SINIRI gündür satışı veya çıkışı olmayan kalemler
-- Çıkış sayılanlar: fatura (13), teslimat (15), stok çıkışı ve üretime çıkış (60). Depo transferi ve sayım sayılmaz.
-- Hiç çıkışı olmayan kalemde SON_CIKIS boş gelir ve kalem listede kalır.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH, 180 AS GUN_SINIRI
), CIKIS AS (
    SELECT h.ItemCode, MAX(h.DocDate) AS SON_CIKIS
    FROM [OINM] h
    WHERE h.OutQty > 0 AND h.TransType IN (13, 15, 60)
    GROUP BY h.ItemCode
)
SELECT i.ItemCode AS KALEM_KODU, i.ItemName AS KALEM_ADI, i.InvntryUom AS BIRIM,
       i.OnHand AS ELDEKI, i.StockValue AS STOK_DEGERI, c.SON_CIKIS,
       DATEDIFF(day, c.SON_CIKIS, p.TARIH) AS GECEN_GUN
FROM [OITM] i
CROSS JOIN P p
LEFT JOIN CIKIS c ON c.ItemCode = i.ItemCode
WHERE i.InvntItem = 'Y' AND i.OnHand > 0
  AND (c.SON_CIKIS IS NULL OR DATEDIFF(day, c.SON_CIKIS, p.TARIH) > p.GUN_SINIRI)
ORDER BY STOK_DEGERI DESC, KALEM_KODU;
