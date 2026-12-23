-- Onay bekleyen belgeler: her satır, kararını vermemiş bir onaylayandır
-- Aynı aşamada birden çok onaylayan varsa belge birden çok satırda görünür. BELGE_TURU nesne türü kodudur (17 satış siparişi gibi).
WITH P AS (
    SELECT CURRENT_DATE AS TARIH FROM DUMMY
)
SELECT w."WddCode" AS ONAY_NO, w."ObjType" AS BELGE_TURU, w."DraftEntry" AS TASLAK_NO,
       t."CardName" AS CARI_ADI, t."DocTotal" AS TUTAR,
       h."U_NAME" AS HAZIRLAYAN, a."Name" AS ASAMA, o."U_NAME" AS ONAYLAYAN,
       d."CreateDate" AS ISTEK_TARIHI, DAYS_BETWEEN(d."CreateDate", p.TARIH) AS BEKLEME_GUNU
FROM "SEMA"."OWDD" w
JOIN "SEMA"."WDD1" d ON d."WddCode" = w."WddCode" AND d."StepCode" = w."CurrStep"
CROSS JOIN P p
LEFT JOIN "SEMA"."ODRF" t ON t."DocEntry" = w."DraftEntry"
LEFT JOIN "SEMA"."OWST" a ON a."WstCode" = d."StepCode"
LEFT JOIN "SEMA"."OUSR" h ON h."USERID" = w."OwnerID"
LEFT JOIN "SEMA"."OUSR" o ON o."USERID" = d."UserID"
WHERE w."Status" = 'W' AND d."Status" = 'W'
ORDER BY BEKLEME_GUNU DESC, ONAY_NO, ONAYLAYAN;
