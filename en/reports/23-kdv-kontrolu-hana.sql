-- VAT check: recorded VAT against the VAT calculated from base and rate
-- Lists only rows whose difference is above TOLERANCE. An empty result means no differences.
-- Reads the lines of A/R and A/P invoices; the document discount is deducted from the base. Differences are normal for tax groups with withholding.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS PERIOD_START, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS PERIOD_END, 0.05 AS TOLERANCE FROM DUMMY
), TAX_LINES AS (
    SELECT b."DocNum" AS DOC_NO, b."DocDate" AS DOC_DATE, b."CardCode" AS PARTNER, s."VatPrcnt" AS RATE, s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS TAX_BASE_AMT, s."VatSum" AS VAT_AMT
    FROM "SCHEMA"."OINV" b
    JOIN "SCHEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON b."DocDate" BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE b."CANCELED" = 'N'
    UNION ALL
    SELECT b."DocNum", b."DocDate", b."CardCode", s."VatPrcnt", s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100), s."VatSum"
    FROM "SCHEMA"."OPCH" b
    JOIN "SCHEMA"."PCH1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON b."DocDate" BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE b."CANCELED" = 'N'
)
SELECT v.DOC_NO AS DOCUMENT_NO, v.DOC_DATE AS DOCUMENT_DATE, v.PARTNER AS PARTNER_CODE,
       v.RATE AS VAT_RATE, v.TAX_BASE_AMT AS TAX_BASE, v.VAT_AMT AS RECORDED_VAT,
       ROUND(v.TAX_BASE_AMT * v.RATE / 100, 2) AS CALCULATED_VAT,
       ROUND(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100, 2) AS DIFFERENCE
FROM TAX_LINES v
CROSS JOIN P
WHERE ABS(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100) > P.TOLERANCE
ORDER BY DOCUMENT_DATE, DOCUMENT_NO;
