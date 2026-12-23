-- Slow-moving stock: items with no sale or issue for DAY_LIMIT days
-- Counted as an issue: invoice (13), delivery (15), goods issue and issue for production (60). Inventory transfers and counting are not counted.
-- For items that never had an issue, LAST_ISSUE is empty and the item stays in the list.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS AS_OF_DATE, 180 AS DAY_LIMIT
), ISSUES AS (
    SELECT h.ItemCode, MAX(h.DocDate) AS LAST_ISSUE
    FROM [OINM] h
    WHERE h.OutQty > 0 AND h.TransType IN (13, 15, 60)
    GROUP BY h.ItemCode
)
SELECT i.ItemCode AS ITEM_CODE, i.ItemName AS ITEM_NAME, i.InvntryUom AS UOM,
       i.OnHand AS IN_STOCK, i.StockValue AS STOCK_VALUE, c.LAST_ISSUE,
       DATEDIFF(day, c.LAST_ISSUE, p.AS_OF_DATE) AS DAYS_SINCE
FROM [OITM] i
CROSS JOIN P p
LEFT JOIN ISSUES c ON c.ItemCode = i.ItemCode
WHERE i.InvntItem = 'Y' AND i.OnHand > 0
  AND (c.LAST_ISSUE IS NULL OR DATEDIFF(day, c.LAST_ISSUE, p.AS_OF_DATE) > p.DAY_LIMIT)
ORDER BY STOCK_VALUE DESC, ITEM_CODE;
