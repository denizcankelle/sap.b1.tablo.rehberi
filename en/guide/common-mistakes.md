# Common Mistakes

[← Home](../README.md) · [Türkçe](../../b1/sik-yapilan-hatalar.md)

## 1. Filtering canceled documents the wrong way

A canceled document is not deleted. The old document becomes `CANCELED = 'Y'`, and the reversing document that cancels it has `CANCELED = 'C'`. Both are stored with positive amounts.

```sql
WHERE CANCELED = 'N'      -- right: both are left out
WHERE CANCELED <> 'Y'     -- wrong: the reversing document is added up like a sale
```

No filter is needed for accounting (`JDT1`) and inventory (`OINM`). There a cancellation is written as a reversing entry, so the total comes out right by itself.

## 2. Joining on `DocNum`

`DocNum` is the number shown on screen and can repeat in different series. Always link header and lines by `DocEntry`.

The names in the payment tables are misleading: `RCT2.DocNum` is the internal number of the incoming payment (`ORCT.DocEntry`), while `RCT2.DocEntry` is the internal number of the cleared invoice.

## 3. Leaving out the base document type

`BaseEntry` alone does not tell which document it belongs to. Record number 15 can exist both as an order and as a delivery.

```sql
JOIN INV1 f ON f.BaseType = 15 AND f.BaseEntry = t.DocEntry AND f.BaseLine = t.LineNum
```

For `RCT2` and `VPM2`, add the `InvType` condition as well.

## 4. Mixing up `Account` and `ShortName`

`JDT1.Account` is always the G/L account. On a business partner line it shows the control account. The business partner code is in `JDT1.ShortName`.

- For business partner balances: `ShortName = OCRD.CardCode`
- For the trial balance: `Account = OACT.AcctCode`

## 5. Adding up sales with `DocTotal`

`DocTotal` includes VAT and freight, and excludes the down payment drawn. For sales excluding VAT, sum the lines and subtract the document discount:

```sql
SUM(s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100))
```

`LineTotal` is the amount after the line discount and before the document discount. Credit memos (`ORIN`) are stored with positive amounts; subtract them separately. Because the discount rate is rounded, there can be differences of a few cents.

## 6. Counting down payment invoices as sales

`ODPI` is a down payment invoice, not a sale. If it is added to the `OINV` issued later for the same business, the sale is counted twice. In credit memos that reverse a down payment, the line has `BaseType` 203; leave those out of sales reports too.

## 7. Using a single due date for documents with installments

`OINV.DocDueDate` is a single date. The due dates of the installments are in `INV6`, and in accounting they are on the `JDT1` lines. Use one of these two for aging.

## 8. Getting open balances of a past date wrong

`BalDueDeb`, `BalDueCred`, `OCRD.Balance`, `OITW.OnHand` and `PaidToDate` show today's state. For a past date:

- Balance: filter the `JDT1` lines by `RefDate` and sum them.
- Inventory quantity: filter the `OINM` rows by `DocDate` and sum `InQty - OutQty`.
- Open items: add back the clearings made after that date, using `OITR` and `ITR1`.

## 9. Forgetting double quotes in HANA

HANA converts unquoted names to upper case. It looks for `DocEntry` as `DOCENTRY` and does not find it.

| SQL Server | HANA |
|---|---|
| `SELECT DocNum FROM OINV` | `SELECT "DocNum" FROM "SCHEMA"."OINV"` |
| `ISNULL(x, 0)` | `IFNULL(x, 0)`; `COALESCE` works in both |
| `GETDATE()` | `CURRENT_DATE`, with the time `CURRENT_TIMESTAMP` |
| `DATEDIFF(day, a, b)` | `DAYS_BETWEEN(a, b)` |
| `DATEADD(day, 7, a)` | `ADD_DAYS(a, 7)` |
| `a + b` (text) | `a \|\| b` |
| `SELECT 1` | `SELECT 1 FROM DUMMY` |
| `[@VEHICLES]` | `"SCHEMA"."@VEHICLES"` |

Upper and lower case in field names differ by table: `OITM.ItemCode` but `OINS.itemCode`, `OITM.validFor` but `OACT.ValidFor`. In HANA, use the spelling in this guide exactly.

## 10. Writing to the tables directly

Do not change data with `INSERT`, `UPDATE` or `DELETE`. Balances, stock and linked records get corrupted. Use the DI API or the Service Layer to write data. All queries in this guide only read data.

## 11. Reading large tables without a filter

`JDT1`, `OINM` and `INV1` can reach millions of rows. Always add a date condition. If you run reports on SQL Server at busy hours, talk to your system administrator about the read method to reduce locking.

## 12. Taking a history table for the main table

Tables starting with `A`, such as `ACRD`, `AITM` and `ADOC`, keep previous versions of a record; every change is a new row. If you include them in a report directly, the same business partner or document is counted several times. Use `LogInstanc` in the join as well.

`ADOC` keeps all document types together. `DocEntry` is not enough on its own; add the `ObjType` condition:

```sql
SELECT * FROM ADOC WHERE ObjType = '13' AND DocEntry = 1250 ORDER BY LogInstanc
```

## 13. Mixing up draft, template and copy tables

`ODRF` holds document drafts, `OPDF` payment drafts, `OICD` counting drafts and `OIPD` inventory posting drafts. None of them changes stock or balances. Tables with another prefix in their name, such as `SITM` and `UITM`, are copies the program uses while calculating; do not use them in reports. For that reason they are not in this guide.
