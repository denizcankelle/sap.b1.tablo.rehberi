-- Satın alma siparişi, mal girişi ve fatura farkı: sipariş satırı bazında
-- Gelen miktar siparişe bağlı mal girişlerinden, fatura mal girişine veya doğrudan siparişe bağlı faturalardan alınır.
-- Siparişe doğrudan bağlı fatura stok girişini de yaptığı için GELEN sütununa da eklenir (ayrılmış faturalar hariç).
-- Ayrılmış faturaya (OPCH.isIns) bağlı mal girişleri ve satıcı alacak dekontları hesaba katılmaz. Bütün satırlar için sondaki WHERE koşulunu kaldırın.
WITH GELEN AS (
    SELECT g."DocEntry", g."LineNum", g."BaseEntry", g."BaseLine", g."InvQty"
    FROM "SEMA"."PDN1" g
    JOIN "SEMA"."OPDN" b ON b."DocEntry" = g."DocEntry"
    WHERE b."CANCELED" = 'N' AND g."BaseType" = 22
), GELEN_T AS (
    SELECT "BaseEntry", "BaseLine", SUM("InvQty") AS MIKTAR FROM GELEN GROUP BY "BaseEntry", "BaseLine"
), IADE_T AS (
    SELECT g."BaseEntry", g."BaseLine", SUM(i."InvQty") AS MIKTAR
    FROM "SEMA"."RPD1" i
    JOIN "SEMA"."ORPD" b ON b."DocEntry" = i."DocEntry"
    JOIN GELEN g ON i."BaseType" = 20 AND g."DocEntry" = i."BaseEntry" AND g."LineNum" = i."BaseLine"
    WHERE b."CANCELED" = 'N'
    GROUP BY g."BaseEntry", g."BaseLine"
), FATURA AS (
    SELECT f."BaseEntry", f."BaseLine", f."InvQty",
           CASE WHEN COALESCE(b."isIns", 'N') = 'Y' THEN 0 ELSE f."InvQty" END AS DOGRUDAN_GELEN
    FROM "SEMA"."PCH1" f
    JOIN "SEMA"."OPCH" b ON b."DocEntry" = f."DocEntry"
    WHERE b."CANCELED" = 'N' AND f."BaseType" = 22
    UNION ALL
    SELECT g."BaseEntry", g."BaseLine", f."InvQty", 0
    FROM "SEMA"."PCH1" f
    JOIN "SEMA"."OPCH" b ON b."DocEntry" = f."DocEntry"
    JOIN GELEN g ON f."BaseType" = 20 AND g."DocEntry" = f."BaseEntry" AND g."LineNum" = f."BaseLine"
    WHERE b."CANCELED" = 'N'
), FATURA_T AS (
    SELECT "BaseEntry", "BaseLine", SUM("InvQty") AS MIKTAR, SUM(DOGRUDAN_GELEN) AS GELEN
    FROM FATURA GROUP BY "BaseEntry", "BaseLine"
), SONUC AS (
    SELECT o."DocNum" AS SIPARIS_NO, o."DocDate" AS SIPARIS_TARIHI, o."CardCode" AS SATICI_KODU, o."CardName" AS SATICI_ADI,
           s."LineNum" AS SATIR, s."ItemCode" AS KALEM_KODU, s."InvQty" AS SIPARIS,
           COALESCE(g.MIKTAR, 0) + COALESCE(f.GELEN, 0) AS GELEN,
           COALESCE(i.MIKTAR, 0) AS IADE, COALESCE(f.MIKTAR, 0) AS FATURALANAN
    FROM "SEMA"."POR1" s
    JOIN "SEMA"."OPOR" o ON o."DocEntry" = s."DocEntry"
    LEFT JOIN GELEN_T g ON g."BaseEntry" = s."DocEntry" AND g."BaseLine" = s."LineNum"
    LEFT JOIN IADE_T i ON i."BaseEntry" = s."DocEntry" AND i."BaseLine" = s."LineNum"
    LEFT JOIN FATURA_T f ON f."BaseEntry" = s."DocEntry" AND f."BaseLine" = s."LineNum"
    WHERE o."CANCELED" = 'N' AND o."DocType" = 'I'
)
SELECT SIPARIS_NO, SIPARIS_TARIHI, SATICI_KODU, SATICI_ADI, SATIR, KALEM_KODU,
       SIPARIS, GELEN, IADE, FATURALANAN,
       SIPARIS - (GELEN - IADE) AS GELMEYEN,
       (GELEN - IADE) - FATURALANAN AS FATURASI_GELMEYEN
FROM SONUC
WHERE SIPARIS <> GELEN - IADE OR GELEN - IADE <> FATURALANAN
ORDER BY SIPARIS_NO, SATIR;
