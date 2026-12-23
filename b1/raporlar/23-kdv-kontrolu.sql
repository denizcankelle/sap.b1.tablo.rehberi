-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- Müşteri ve satıcı faturalarının satırları okunur; belge indirimi matrahtan düşülür. Tevkifatlı KDV gruplarında fark çıkması olağandır.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 0.05 AS TOLERANS
), VERGI AS (
    SELECT b.DocNum AS BELGE, b.DocDate AS TARIH, b.CardCode AS CARI, s.VatPrcnt AS ORAN, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100) AS MATRAH, s.VatSum AS KDV
    FROM [OINV] b
    JOIN [INV1] s ON s.DocEntry = b.DocEntry
    JOIN P ON b.DocDate BETWEEN P.BAS AND P.BIT
    WHERE b.CANCELED = 'N'
    UNION ALL
    SELECT b.DocNum, b.DocDate, b.CardCode, s.VatPrcnt, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100), s.VatSum
    FROM [OPCH] b
    JOIN [PCH1] s ON s.DocEntry = b.DocEntry
    JOIN P ON b.DocDate BETWEEN P.BAS AND P.BIT
    WHERE b.CANCELED = 'N'
)
SELECT v.BELGE AS BELGE_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS CARI_KODU,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, BELGE_NO;
