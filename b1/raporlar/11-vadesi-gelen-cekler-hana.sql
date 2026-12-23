-- Vadesi gelen çekler: bugünden başlayarak GUN gün içinde vadesi dolanlar
-- ALINAN: bankaya yatırılmamış, ciro ve iptal edilmemiş müşteri çekleri. VERILEN: iptal edilmemiş ödemelerdeki çekler.
-- Verilen çekin bankadan ödenip ödenmediği burada görünmez; banka ekstresiyle karşılaştırın.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH, 30 AS GUN FROM DUMMY
), CEK AS (
    SELECT 'ALINAN' AS YON, c."CheckNum", c."CheckDate" AS VADE, c."CardCode", c."BankCode",
           c."CheckSum" AS TUTAR, c."Currency"
    FROM "SEMA"."OCHH" c
    WHERE c."Deposited" = 'N' AND c."Canceled" = 'N' AND COALESCE(c."Converted", 'N') <> 'Y'
    UNION ALL
    SELECT 'VERILEN', v."CheckNum", v."DueDate", o."CardCode", v."BankCode", v."CheckSum", v."Currency"
    FROM "SEMA"."VPM1" v
    JOIN "SEMA"."OVPM" o ON o."DocEntry" = v."DocNum"
    WHERE o."Canceled" = 'N'
)
SELECT k.YON, k."CheckNum" AS CEK_NO, k.VADE, k."CardCode" AS CARI_KODU, m."CardName" AS CARI_ADI,
       k."BankCode" AS BANKA, k.TUTAR, k."Currency" AS PARA_BIRIMI,
       DAYS_BETWEEN(p.TARIH, k.VADE) AS KALAN_GUN
FROM CEK k
CROSS JOIN P p
LEFT JOIN "SEMA"."OCRD" m ON m."CardCode" = k."CardCode"
WHERE DAYS_BETWEEN(p.TARIH, k.VADE) BETWEEN 0 AND p.GUN
ORDER BY k.VADE, k.YON, CEK_NO;
