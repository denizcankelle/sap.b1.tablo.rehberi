-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Teslim, siparişten oluşturulan mal girişleridir (BaseType 22). Doğrudan satıcı faturasıyla alınan mallar sayılmaz.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BAS, CURRENT_DATE AS BIT FROM DUMMY
), SIPARIS AS (
    SELECT b."CardCode" AS SATICI, s."DocEntry" * 100000 + s."LineNum" AS ID, s."ShipDate" AS VADE, s."InvQty" AS MIKTAR
    FROM "SEMA"."OPOR" b
    JOIN "SEMA"."POR1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON s."ShipDate" BETWEEN P.BAS AND P.BIT
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I'
), GIRIS AS (
    SELECT s."BaseEntry" * 100000 + s."BaseLine" AS ID, b."DocDate" AS TARIH, s."InvQty" AS MIKTAR
    FROM "SEMA"."OPDN" b
    JOIN "SEMA"."PDN1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND s."BaseType" = 22
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT o.SATICI AS SATICI_KODU, c."CardName" AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * DAYS_BETWEEN(o.VADE, o.SON) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
JOIN "SEMA"."OCRD" c ON c."CardCode" = o.SATICI
GROUP BY o.SATICI, c."CardName"
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;
