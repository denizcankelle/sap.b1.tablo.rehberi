-- Documents pending approval: each row is an approver who has not decided yet
-- If a stage has several approvers, the document appears in several rows. DOCUMENT_TYPE is the object type code (such as 17 for a sales order).
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE FROM DUMMY
)
SELECT w."WddCode" AS APPROVAL_NO, w."ObjType" AS DOCUMENT_TYPE, w."DraftEntry" AS DRAFT_NO,
       t."CardName" AS PARTNER_NAME, t."DocTotal" AS AMOUNT,
       h."U_NAME" AS PREPARED_BY, a."Name" AS STAGE, o."U_NAME" AS APPROVER,
       d."CreateDate" AS REQUEST_DATE, DAYS_BETWEEN(d."CreateDate", p.AS_OF_DATE) AS DAYS_WAITING
FROM "SCHEMA"."OWDD" w
JOIN "SCHEMA"."WDD1" d ON d."WddCode" = w."WddCode" AND d."StepCode" = w."CurrStep"
CROSS JOIN P p
LEFT JOIN "SCHEMA"."ODRF" t ON t."DocEntry" = w."DraftEntry"
LEFT JOIN "SCHEMA"."OWST" a ON a."WstCode" = d."StepCode"
LEFT JOIN "SCHEMA"."OUSR" h ON h."USERID" = w."OwnerID"
LEFT JOIN "SCHEMA"."OUSR" o ON o."USERID" = d."UserID"
WHERE w."Status" = 'W' AND d."Status" = 'W'
ORDER BY DAYS_WAITING DESC, APPROVAL_NO, APPROVER;
