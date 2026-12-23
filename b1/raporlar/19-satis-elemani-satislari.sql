-- Satış elemanı bazında net satış: belge satırındaki satış elemanına göre
-- İptal, avans ve indirim kuralları aylık satış raporuyla aynıdır.
WITH P AS (
    SELECT CAST('20260101' AS date) AS BASLANGIC, CAST('20261231' AS date) AS BITIS
), HAREKET AS (
    SELECT b.DocDate, s.SlpCode, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100) AS SATIS, 0 AS IADE
    FROM [OINV] b
    JOIN [INV1] s ON s.DocEntry = b.DocEntry
    WHERE b.CANCELED = 'N'
    UNION ALL
    SELECT b.DocDate, s.SlpCode, 0, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100)
    FROM [ORIN] b
    JOIN [RIN1] s ON s.DocEntry = b.DocEntry
    WHERE b.CANCELED = 'N' AND COALESCE(s.BaseType, -1) <> 203
)
SELECT h.SlpCode AS SATIS_ELEMANI_NO, e.SlpName AS SATIS_ELEMANI,
       SUM(h.SATIS) AS SATIS, SUM(h.IADE) AS IADE, SUM(h.SATIS - h.IADE) AS NET_SATIS
FROM HAREKET h
JOIN P p ON h.DocDate BETWEEN p.BASLANGIC AND p.BITIS
LEFT JOIN [OSLP] e ON e.SlpCode = h.SlpCode
GROUP BY h.SlpCode, e.SlpName
ORDER BY NET_SATIS DESC, SATIS_ELEMANI_NO;
