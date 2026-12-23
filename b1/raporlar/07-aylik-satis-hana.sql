-- Aylık satış: faturalar eksi alacak dekontları, KDV hariç, belge indirimi düşülmüş
-- CANCELED = 'N' hem iptal edilen (Y) hem iptal eden (C) belgeyi dışarıda bırakır.
-- Avans faturaları (ODPI) satış sayılmaz; avansı geri alan dekont satırları da (BaseType = 203) bu yüzden dışarıdadır.
-- Belgeye eklenen nakliye gibi ek masraflar dahil değildir.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BASLANGIC, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS BITIS FROM DUMMY
), HAREKET AS (
    SELECT b."DocDate", s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS SATIS, 0 AS IADE
    FROM "SEMA"."OINV" b
    JOIN "SEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N'
    UNION ALL
    SELECT b."DocDate", 0, s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100)
    FROM "SEMA"."ORIN" b
    JOIN "SEMA"."RIN1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND COALESCE(s."BaseType", -1) <> 203
)
SELECT TO_VARCHAR(h."DocDate", 'YYYY-MM') AS AY,
       SUM(h.SATIS) AS SATIS, SUM(h.IADE) AS IADE, SUM(h.SATIS - h.IADE) AS NET_SATIS
FROM HAREKET h
JOIN P p ON h."DocDate" BETWEEN p.BASLANGIC AND p.BITIS
GROUP BY TO_VARCHAR(h."DocDate", 'YYYY-MM')
ORDER BY AY;
