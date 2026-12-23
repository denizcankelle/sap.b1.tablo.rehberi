# Sales

[← Home](../README.md) · [Türkçe](../../moduller/03-satis.md) · 137 tables

| Table | Description |
|---|---|
| [`OQUT`](#oqut) | Sales quotation headers |
| [`QUT1`](#qut1) | Sales quotation: item and service lines |
| [`QUT2`](#qut2) | Sales quotation: freight distributed to the lines |
| [`QUT3`](#qut3) | Sales quotation: document-level freight charges (such as transport and insurance) |
| [`QUT4`](#qut4) | Sales quotation: tax details (amounts per tax code and tax jurisdiction) |
| [`QUT5`](#qut5) | Sales quotation: withholding tax lines |
| [`QUT6`](#qut6) | Sales quotation: installments |
| [`QUT7`](#qut7) | Sales quotation: shipment packages |
| [`QUT8`](#qut8) | Sales quotation: items in the packages |
| [`QUT9`](#qut9) | Sales quotation: down payment invoices drawn on the document |
| [`QUT10`](#qut10) | Sales quotation: text and subtotal lines |
| [`QUT11`](#qut11) | Sales quotation: drawn down payments broken down by tax group |
| [`QUT12`](#qut12) | Sales quotation: tax extension and structured address data |
| [`QUT19`](#qut19) | Sales quotation: bin location allocation of the lines |
| [`QUT21`](#qut21) | Sales quotation: referenced documents |
| [`ORDR`](#ordr) | Sales order headers |
| [`RDR1`](#rdr1) | Sales order: item and service lines |
| [`RDR2`](#rdr2) | Sales order: freight distributed to the lines |
| [`RDR3`](#rdr3) | Sales order: document-level freight charges (such as transport and insurance) |
| [`RDR4`](#rdr4) | Sales order: tax details (amounts per tax code and tax jurisdiction) |
| [`RDR5`](#rdr5) | Sales order: withholding tax lines |
| [`RDR6`](#rdr6) | Sales order: installments |
| [`RDR7`](#rdr7) | Sales order: shipment packages |
| [`RDR8`](#rdr8) | Sales order: items in the packages |
| [`RDR9`](#rdr9) | Sales order: down payment invoices drawn on the document |
| [`RDR10`](#rdr10) | Sales order: text and subtotal lines |
| [`RDR11`](#rdr11) | Sales order: drawn down payments broken down by tax group |
| [`RDR12`](#rdr12) | Sales order: tax extension and structured address data |
| [`RDR19`](#rdr19) | Sales order: bin location allocation of the lines |
| [`RDR21`](#rdr21) | Sales order: referenced documents |
| [`RDR14`](#rdr14) | Sales order: components of the assembly BOM |
| [`ODLN`](#odln) | Delivery headers |
| [`DLN1`](#dln1) | Delivery: item and service lines |
| [`DLN2`](#dln2) | Delivery: freight distributed to the lines |
| [`DLN3`](#dln3) | Delivery: document-level freight charges (such as transport and insurance) |
| [`DLN4`](#dln4) | Delivery: tax details (amounts per tax code and tax jurisdiction) |
| [`DLN5`](#dln5) | Delivery: withholding tax lines |
| [`DLN6`](#dln6) | Delivery: installments |
| [`DLN7`](#dln7) | Delivery: shipment packages |
| [`DLN8`](#dln8) | Delivery: items in the packages |
| [`DLN9`](#dln9) | Delivery: down payment invoices drawn on the document |
| [`DLN10`](#dln10) | Delivery: text and subtotal lines |
| [`DLN11`](#dln11) | Delivery: drawn down payments broken down by tax group |
| [`DLN12`](#dln12) | Delivery: tax extension and structured address data |
| [`DLN19`](#dln19) | Delivery: bin location allocation of the lines |
| [`DLN21`](#dln21) | Delivery: referenced documents |
| [`DLN14`](#dln14) | Delivery: components of the assembly BOM |
| [`ORRR`](#orrr) | Return request headers |
| [`RRR1`](#rrr1) | Return request: item and service lines |
| [`RRR2`](#rrr2) | Return request: freight distributed to the lines |
| [`RRR3`](#rrr3) | Return request: document-level freight charges (such as transport and insurance) |
| [`RRR4`](#rrr4) | Return request: tax details (amounts per tax code and tax jurisdiction) |
| [`RRR5`](#rrr5) | Return request: withholding tax lines |
| [`RRR6`](#rrr6) | Return request: installments |
| [`RRR7`](#rrr7) | Return request: shipment packages |
| [`RRR8`](#rrr8) | Return request: items in the packages |
| [`RRR9`](#rrr9) | Return request: down payment invoices drawn on the document |
| [`RRR10`](#rrr10) | Return request: text and subtotal lines |
| [`RRR11`](#rrr11) | Return request: drawn down payments broken down by tax group |
| [`RRR12`](#rrr12) | Return request: tax extension and structured address data |
| [`RRR19`](#rrr19) | Return request: bin location allocation of the lines |
| [`RRR21`](#rrr21) | Return request: referenced documents |
| [`ORDN`](#ordn) | Return headers |
| [`RDN1`](#rdn1) | Return: item and service lines |
| [`RDN2`](#rdn2) | Return: freight distributed to the lines |
| [`RDN3`](#rdn3) | Return: document-level freight charges (such as transport and insurance) |
| [`RDN4`](#rdn4) | Return: tax details (amounts per tax code and tax jurisdiction) |
| [`RDN5`](#rdn5) | Return: withholding tax lines |
| [`RDN6`](#rdn6) | Return: installments |
| [`RDN7`](#rdn7) | Return: shipment packages |
| [`RDN8`](#rdn8) | Return: items in the packages |
| [`RDN9`](#rdn9) | Return: down payment invoices drawn on the document |
| [`RDN10`](#rdn10) | Return: text and subtotal lines |
| [`RDN11`](#rdn11) | Return: drawn down payments broken down by tax group |
| [`RDN12`](#rdn12) | Return: tax extension and structured address data |
| [`RDN19`](#rdn19) | Return: bin location allocation of the lines |
| [`RDN21`](#rdn21) | Return: referenced documents |
| [`RDN14`](#rdn14) | Return: components of the assembly BOM |
| [`ODPI`](#odpi) | A/R down payment invoice headers |
| [`DPI1`](#dpi1) | A/R down payment invoice: item and service lines |
| [`DPI2`](#dpi2) | A/R down payment invoice: freight distributed to the lines |
| [`DPI3`](#dpi3) | A/R down payment invoice: document-level freight charges (such as transport and insurance) |
| [`DPI4`](#dpi4) | A/R down payment invoice: tax details (amounts per tax code and tax jurisdiction) |
| [`DPI5`](#dpi5) | A/R down payment invoice: withholding tax lines |
| [`DPI6`](#dpi6) | A/R down payment invoice: installments |
| [`DPI7`](#dpi7) | A/R down payment invoice: shipment packages |
| [`DPI8`](#dpi8) | A/R down payment invoice: items in the packages |
| [`DPI9`](#dpi9) | A/R down payment invoice: down payment invoices drawn on the document |
| [`DPI10`](#dpi10) | A/R down payment invoice: text and subtotal lines |
| [`DPI11`](#dpi11) | A/R down payment invoice: drawn down payments broken down by tax group |
| [`DPI12`](#dpi12) | A/R down payment invoice: tax extension and structured address data |
| [`DPI19`](#dpi19) | A/R down payment invoice: bin location allocation of the lines |
| [`DPI21`](#dpi21) | A/R down payment invoice: referenced documents |
| [`DPI13`](#dpi13) | A/R down payment invoice: freight as distributed to the lines (with tax and payment data) |
| [`DPI25`](#dpi25) | A/R down payment invoice: taxable amount and tax total per tax group |
| [`OINV`](#oinv) | A/R invoice headers |
| [`INV1`](#inv1) | A/R invoice: item and service lines |
| [`INV2`](#inv2) | A/R invoice: freight distributed to the lines |
| [`INV3`](#inv3) | A/R invoice: document-level freight charges (such as transport and insurance) |
| [`INV4`](#inv4) | A/R invoice: tax details (amounts per tax code and tax jurisdiction) |
| [`INV5`](#inv5) | A/R invoice: withholding tax lines |
| [`INV6`](#inv6) | A/R invoice: installments |
| [`INV7`](#inv7) | A/R invoice: shipment packages |
| [`INV8`](#inv8) | A/R invoice: items in the packages |
| [`INV9`](#inv9) | A/R invoice: down payment invoices drawn on the document |
| [`INV10`](#inv10) | A/R invoice: text and subtotal lines |
| [`INV11`](#inv11) | A/R invoice: drawn down payments broken down by tax group |
| [`INV12`](#inv12) | A/R invoice: tax extension and structured address data |
| [`INV19`](#inv19) | A/R invoice: bin location allocation of the lines |
| [`INV21`](#inv21) | A/R invoice: referenced documents |
| [`INV13`](#inv13) | A/R invoice: freight as distributed to the lines (with tax and payment data) |
| [`INV14`](#inv14) | A/R invoice: components of the assembly BOM |
| [`INV15`](#inv15) | A/R invoice: tax details of the drawn down payment |
| [`INV25`](#inv25) | A/R invoice: taxable amount and tax total per tax group |
| [`ORIN`](#orin) | A/R credit memo headers |
| [`RIN1`](#rin1) | A/R credit memo: item and service lines |
| [`RIN2`](#rin2) | A/R credit memo: freight distributed to the lines |
| [`RIN3`](#rin3) | A/R credit memo: document-level freight charges (such as transport and insurance) |
| [`RIN4`](#rin4) | A/R credit memo: tax details (amounts per tax code and tax jurisdiction) |
| [`RIN5`](#rin5) | A/R credit memo: withholding tax lines |
| [`RIN6`](#rin6) | A/R credit memo: installments |
| [`RIN7`](#rin7) | A/R credit memo: shipment packages |
| [`RIN8`](#rin8) | A/R credit memo: items in the packages |
| [`RIN9`](#rin9) | A/R credit memo: down payment invoices drawn on the document |
| [`RIN10`](#rin10) | A/R credit memo: text and subtotal lines |
| [`RIN11`](#rin11) | A/R credit memo: drawn down payments broken down by tax group |
| [`RIN12`](#rin12) | A/R credit memo: tax extension and structured address data |
| [`RIN19`](#rin19) | A/R credit memo: bin location allocation of the lines |
| [`RIN21`](#rin21) | A/R credit memo: referenced documents |
| [`RIN13`](#rin13) | A/R credit memo: freight as distributed to the lines (with tax and payment data) |
| [`RIN14`](#rin14) | A/R credit memo: components of the assembly BOM |
| [`RIN15`](#rin15) | A/R credit memo: tax details of the drawn down payment |
| [`RIN25`](#rin25) | A/R credit memo: taxable amount and tax total per tax group |
| [`OCSI`](#ocsi) | A/R correction invoice headers |
| [`CSI1`](#csi1) | A/R correction invoice: item and service lines |
| [`OCSV`](#ocsv) | A/R correction invoice reversal headers |
| [`CSV1`](#csv1) | A/R correction invoice reversal: item and service lines |

## OQUT

Sales quotation headers

> The list of all fields is in `OINV`; document headers share the same structure.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (23) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Valid-until date of the quotation |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## QUT1

Sales quotation: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

> The list of all fields is in `INV1`; document lines share the same structure.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |

## QUT2

Sales quotation: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## QUT3

Sales quotation: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## QUT4

Sales quotation: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## QUT5

Sales quotation: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OQUT`](#oqut) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## QUT6

Sales quotation: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |

## QUT7

Sales quotation: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |

## QUT8

Sales quotation: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## QUT9

Sales quotation: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |

## QUT10

Sales quotation: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |

## QUT11

Sales quotation: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## QUT12

Sales quotation: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |

## QUT19

Sales quotation: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## QUT21

Sales quotation: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OQUT`](#oqut) | DocEntry = DocEntry |

## ORDR

Sales order headers

> Open orders: `DocStatus = 'O'` and `CANCELED = 'N'`. The remaining quantity is in `OpenQty` on the line.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (17) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Delivery date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `GrosProfFC` | numeric | 19,6 | Gross profit (foreign currency) |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `ImportEnt` | int |  | Import file number |
| `CreateTran` | char | 1 | Create a journal entry? |
| `SummryType` | char | 1 | Summary method in printing (N: No summary, I: By item, D: By document) |
| `UpdCardBal` | char | 1 | Which business partner balance is updated (N: None, O: Orders, D: Deliveries) |
| `Instance` | smallint |  | Instance number (for year transfer) |
| `Flags` | int |  | Document flags (technical) |
| `InvntDirec` | char | 1 | Inventory direction (X: Issue, E: Receipt) |
| `ShowSCN` | char | 1 | Show the business partner catalog number? |
| `FatherCard` | nvarchar | 15 | Consolidating business partner of the document |
| `DiscSumSy` | numeric | 19,6 | Document discount amount (system currency) |
| `FatherType` | char | 1 | Consolidation type (P: Payment, D: Delivery) |
| `GrosProfSy` | numeric | 19,6 | Gross profit (system currency) |
| `IsICT` | char | 1 | Invoice and payment posted together (retail sale)? |
| `Volume` | numeric | 19,6 | Total volume |
| `VolUnit` | smallint |  | Volume unit |
| `Weight` | numeric | 19,6 | Total weight |
| `WeightUnit` | smallint |  | Weight unit |
| `Filler` | nvarchar | 8 | Source warehouse (in transfer documents) |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `StampNum` | nvarchar | 16 | Stamp number |
| `isCrin` | char | 1 | Correction invoice? |
| `selfInv` | char | 1 | Invoice issued by the buyer (self-invoice)? |
| `VatPaid` | numeric | 19,6 | VAT paid to date |
| `VatPaidFC` | numeric | 19,6 | VAT paid to date (foreign currency) |
| `VatPaidSys` | numeric | 19,6 | VAT paid to date (system currency) |
| `TotalExpSC` | numeric | 19,6 | Freight total (system currency) |
| `DunnLevel` | int |  | Dunning level |
| `LogInstanc` | int |  | Change log instance number |
| `Exported` | char | 1 | Exported? |
| `StationID` | int |  | Number of the computer on which the document was entered |
| `NetProc` | char | 1 | Net procedure? |
| `AqcsTax` | numeric | 19,6 | EU acquisition tax |
| `AqcsTaxFC` | numeric | 19,6 | EU acquisition tax (foreign currency) |
| `AqcsTaxSC` | numeric | 19,6 | EU acquisition tax (system currency) |
| `CashDiscPr` | numeric | 19,6 | Cash discount (%) |
| `CashDiscnt` | numeric | 19,6 | Cash discount amount |
| `CashDiscFC` | numeric | 19,6 | Cash discount amount (foreign currency) |
| `CashDiscSC` | numeric | 19,6 | Cash discount amount (system currency) |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `WTSumSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `RoundDifFC` | numeric | 19,6 | Rounding difference (foreign currency) |
| `RoundDifSy` | numeric | 19,6 | Rounding difference (system currency) |
| `CheckDigit` | char | 1 | Check digit |
| `Form1099` | int |  | 1099 form code (USA) |
| `Box1099` | nvarchar | 20 | 1099 box number (USA) |
| `submitted` | char | 1 | Sent? |
| `PoPrss` | char | 1 | Purchase order process started? |
| `RevisionPo` | char | 1 | Split the purchase order? |
| `Segment` | smallint |  | Number segment |
| `Pick` | char | 1 | Included in a pick list? |
| `BlockDunn` | char | 1 | Block dunning letters? (Y: Yes, N: No) |
| `PayBlock` | char | 1 | Payment blocked? (Y: Yes, N: No) |
| `PayBlckRef` | int |  | Internal number of the payment block reason |
| `MaxDscn` | char | 1 | Maximum discount given? |
| `Reserve` | char | 1 | Reserve document? |
| `Max1099` | numeric | 19,6 | Maximum 1099 amount (USA) |
| `CntrlBnk` | nvarchar | 15 | Central bank indicator |
| `PickRmrk` | nvarchar | 254 | Picking remarks |
| `ISRCodLine` | nvarchar | 53 | Payment slip (ISR) code line (Switzerland) |
| `ExpAppl` | numeric | 19,6 | Freight carried to the target document |
| `ExpApplFC` | numeric | 19,6 | Freight carried to the target document (foreign currency) |
| `ExpApplSC` | numeric | 19,6 | Freight carried to the target document (system currency) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `LetterNum` | nvarchar | 20 | Number of the tax exemption letter |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `WTAppliedF` | numeric | 19,6 | Applied withholding tax (foreign currency) |
| `BoeReserev` | char | 1 | Reserved for a bill of exchange? |
| `AgentCode` | nvarchar | 32 | Agent code |
| `WTAppliedS` | numeric | 19,6 | Applied withholding tax (system currency) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `VATFirst` | char | 1 | VAT charged in the first installment? |
| `NnSbAmnt` | numeric | 19,6 | Amount not subject to withholding tax |
| `NnSbAmntSC` | numeric | 19,6 | Amount not subject to withholding tax (system currency) |
| `NbSbAmntFC` | numeric | 19,6 | Amount not subject to withholding tax (foreign currency) |
| `ExepAmnt` | numeric | 19,6 | Amount exempt from withholding tax |
| `ExepAmntSC` | numeric | 19,6 | Amount exempt from withholding tax (system currency) |
| `ExepAmntFC` | numeric | 19,6 | Amount exempt from withholding tax (foreign currency) |
| `VatDate` | datetime |  | VAT date |
| `CorrExt` | nvarchar | 25 | Number of the corrected external document |
| `CorrInv` | int |  | Internal number of the corrected document |
| `NCorrInv` | int |  | Next correction document |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `BaseAmnt` | numeric | 19,6 | Withholding tax base amount |
| `BaseAmntSC` | numeric | 19,6 | Withholding tax base amount (system currency) |
| `BaseAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `TxInvRptNo` | nvarchar | 10 | Tax invoice report number |
| `TxInvRptDt` | datetime |  | Tax invoice report date |
| `KVVATCode` | ntext |  | VAT code of the tax invoice report |
| `WTDetails` | nvarchar | 100 | Withholding tax details |
| `SumAbsId` | int |  | Internal number of the VAT summary report |
| `SumRptDate` | datetime |  | Date of the VAT summary report |
| `ManualNum` | nvarchar | 20 | Manually entered number |
| `UseShpdGd` | char | 1 | Use the shipped goods account? |
| `BaseVtAt` | numeric | 19,6 | VAT in the withholding tax base |
| `BaseVtAtSC` | numeric | 19,6 | VAT in the withholding tax base (system currency) |
| `BaseVtAtFC` | numeric | 19,6 | VAT in the withholding tax base (foreign currency) |
| `NnSbVAt` | numeric | 19,6 | VAT amount not subject to withholding tax |
| `NnSbVAtSC` | numeric | 19,6 | VAT amount not subject to withholding tax (system currency) |
| `NbSbVAtFC` | numeric | 19,6 | VAT amount not subject to withholding tax (foreign currency) |
| `ExptVAt` | numeric | 19,6 | VAT amount exempt from withholding tax |
| `ExptVAtSC` | numeric | 19,6 | VAT amount exempt from withholding tax (system currency) |
| `ExptVAtFC` | numeric | 19,6 | VAT amount exempt from withholding tax (foreign currency) |
| `LYPmtAt` | numeric | 19,6 | Payments of the previous year |
| `LYPmtAtSC` | numeric | 19,6 | Payments of the previous year (system currency) |
| `LYPmtAtFC` | numeric | 19,6 | Payments of the previous year (foreign currency) |
| `DpmStatus` | char | 1 | Status of the down payment invoice |
| `DpmAmntSC` | numeric | 19,6 | Down payment amount (system currency) |
| `DpmAmntFC` | numeric | 19,6 | Down payment amount (foreign currency) |
| `DpmDrawn` | char | 1 | Drawn from the down payment? |
| `PaidSum` | numeric | 19,6 | Total paid |
| `PaidSumFc` | numeric | 19,6 | Total paid (foreign currency) |
| `PaidSumSc` | numeric | 19,6 | Total paid (system currency) |
| `DpmApplFc` | numeric | 19,6 | Down payment applied to the document (foreign currency) |
| `DpmApplSc` | numeric | 19,6 | Down payment applied to the document (system currency) |
| `LPgFolioN` | int |  | Folio number of the last page of the document |
| `Header` | ntext |  | Opening text of the document |
| `Footer` | ntext |  | Closing text of the document |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `BPChCode` | nvarchar | 15 | Channel business partner code |
| `BPChCntc` | int |  | Contact person of the channel business partner |
| `IsPaytoBnk` | char | 1 | Payable to the bank? |
| `BnkCntry` | nvarchar | 3 | Country of the bank to be paid |
| `BankCode` | nvarchar | 30 | Code of the bank to be paid |
| `BnkAccount` | nvarchar | 50 | Bank account to be paid |
| `BnkBranch` | nvarchar | 50 | Branch of the bank to be paid |
| `TrackNo` | nvarchar | 30 | Shipment tracking number |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `BPNameOW` | char | 1 | Business partner name changed manually? |
| `BillToOW` | char | 1 | Bill-to address changed manually? |
| `ShipToOW` | char | 1 | Ship-to address changed manually? |
| `RetInvoice` | char | 1 | Return invoice? |
| `ClsDate` | datetime |  | Closing date of the document |
| `MInvNum` | int |  | Monthly invoice number |
| `MInvDate` | datetime |  | Monthly invoice date |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `Model` | nvarchar | 6 | Fiscal document model (Brazil) |
| `TaxOnExp` | numeric | 19,6 | Tax on freight |
| `TaxOnExpFc` | numeric | 19,6 | Tax on freight (foreign currency) |
| `TaxOnExpSc` | numeric | 19,6 | Tax on freight (system currency) |
| `TaxOnExAp` | numeric | 19,6 | Tax on the freight carried over |
| `TaxOnExApF` | numeric | 19,6 | Tax on the freight carried over (foreign currency) |
| `TaxOnExApS` | numeric | 19,6 | Tax on the freight carried over (system currency) |
| `LastPmnTyp` | char | 1 | Type of the last payment |
| `LndCstNum` | int |  | Landed costs number |
| `UseCorrVat` | char | 1 | Use the correction tax group? |
| `BlkCredMmo` | char | 1 | Block the target credit memo? |
| `OpenForLaC` | char | 1 | Open for landed cost distribution? |
| `Excised` | char | 1 | Excise duty processed? (India) |
| `ExcRefDate` | datetime |  | Excise duty reference date (India) |
| `ExcRmvTime` | nvarchar | 8 | Excise duty removal time (India) |
| `SrvGpPrcnt` | numeric | 19,6 | Gross profit percentage of the service document (%) |
| `DepositNum` | int |  | Deposit number |
| `CertNum` | nvarchar | 31 | Certificate number |
| `DutyStatus` | char | 1 | Duty status (with or without payment) |
| `AutoCrtFlw` | char | 1 | Create the follow-up document automatically? |
| `FlwRefDate` | datetime |  | Reference date of the follow-up document |
| `FlwRefNum` | nvarchar | 100 | Reference number of the follow-up document |
| `VatJENum` | int |  | Internal number of the VAT journal entry |
| `DpmVat` | numeric | 19,6 | VAT of the down payment |
| `DpmVatFc` | numeric | 19,6 | VAT of the down payment (foreign currency) |
| `DpmVatSc` | numeric | 19,6 | VAT of the down payment (system currency) |
| `DpmAppVat` | numeric | 19,6 | VAT of the applied down payment |
| `DpmAppVatF` | numeric | 19,6 | VAT of the applied down payment (foreign currency) |
| `DpmAppVatS` | numeric | 19,6 | VAT of the applied down payment (system currency) |
| `InsurOp347` | char | 1 | 347 report insurance operation (Spain) |
| `IgnRelDoc` | char | 1 | Ignore related documents in archiving? |
| `BuildDesc` | nvarchar | 50 | Program build that created the record |
| `ResidenNum` | char | 1 | Residence number |
| `Checker` | int |  | Checked by |
| `Payee` | int |  | Payee |
| `CopyNumber` | int |  | Number of copies printed |
| `SSIExmpt` | char | 1 | Exempt from SSI reporting? |
| `PQTGrpSer` | int |  | Series of the purchase quotation group |
| `PQTGrpNum` | int |  | Number of the purchase quotation group |
| `PQTGrpHW` | char | 1 | Purchase quotation group assigned manually? |
| `ReopOriDoc` | char | 1 | Should the return reopen the source order? |
| `ReopManCls` | char | 1 | Reopen manually closed orders? |
| `DocManClsd` | char | 1 | Document closed manually? (Y: Yes, N: No) |
| `ClosingOpt` | smallint |  | Date option used for the closing entry |
| `SpecDate` | datetime |  | Closing date given by the user |
| `Ordered` | char | 1 | Included in a payment order? (Y: Yes, N: No) |
| `NTSApprov` | char | 1 | Approved by the tax authority? (South Korea) |
| `NTSWebSite` | smallint |  | e-tax website (South Korea) |
| `NTSeTaxNo` | nvarchar | 50 | e-tax number (South Korea) |
| `NTSApprNo` | nvarchar | 50 | Tax authority approval number (South Korea) |
| `PayDuMonth` | char | 1 | Due date start (such as E: End of month, H: Mid-month) |
| `ExtraMonth` | smallint |  | Months added to the due date |
| `ExtraDays` | smallint |  | Days added to the due date |
| `CdcOffset` | smallint |  | Cash discount day offset |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar | 50 | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `EDocGenTyp` | char | 1 | Electronic document generation type |
| `ESeries` | smallint |  | Electronic series |
| `EDocExpFrm` | int |  | Electronic document file format |
| `OnlineQuo` | char | 1 | Create an online quotation? |
| `POSEqNum` | nvarchar | 20 | Cash register device number |
| `POSManufSN` | nvarchar | 20 | Manufacturer serial number of the cash register |
| `POSCashN` | int |  | Cashier number |
| `EDocCntnt` | ntext |  | Content of the electronic document |
| `EDocProces` | char | 1 | Electronic document processing status |
| `EDocErrCod` | nvarchar | 50 | Electronic document error code |
| `EDocErrMsg` | ntext |  | Electronic document error message |
| `EDocCancel` | char | 1 | Electronic document cancellation status |
| `EDocTest` | char | 1 | Test electronic document? |
| `EDocPrefix` | nvarchar | 10 | Electronic document prefix |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `DpmAsDscnt` | char | 1 | Down payment drawn as a discount? |
| `Attachment` | ntext |  | Attachment path |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `GTSRlvnt` | char | 1 | Include in the Golden Tax System? (China) |
| `BaseDisc` | numeric | 19,6 | Document discount amount in the tax base |
| `BaseDiscSc` | numeric | 19,6 | Document discount amount in the tax base (system currency) |
| `BaseDiscFc` | numeric | 19,6 | Document discount amount in the tax base (foreign currency) |
| `BaseDiscPr` | numeric | 19,6 | Tax base discount rate (%) |
| `SrvTaxRule` | char | 1 | Apply the service tax rule? (India) |
| `AnnInvDecR` | int |  | Annual invoice declaration reference |
| `Supplier` | nvarchar | 15 | Person who issued the goods |
| `Releaser` | int |  | Person who approved the goods issue |
| `Receiver` | int |  | Person who received the goods |
| `ToWhsCode` | nvarchar | 8 | Target warehouse (in transfer documents) |
| `AssetDate` | datetime |  | Fixed asset value date |
| `Requester` | nvarchar | 25 | Requesting user or employee |
| `ReqName` | nvarchar | 155 | Name of the requester |
| `Branch` | smallint |  | Branch of the requester |
| `Department` | smallint |  | Department of the requester |
| `Email` | nvarchar | 100 | Email of the requester |
| `Notify` | char | 1 | Notify the requester? |
| `ReqType` | int |  | Requester type (12: User, 171: Employee) |
| `OriginType` | char | 1 | Origin of the document |
| `IsReuseNum` | char | 1 | Document number reused? |
| `IsReuseNFN` | char | 1 | Nota fiscal number reused? (Brazil) |
| `DocDlvry` | char | 1 | Sending status of the document |
| `PaidDpm` | numeric | 19,6 | Amount paid with down payments |
| `PaidDpmF` | numeric | 19,6 | Amount paid with down payments (foreign currency) |
| `PaidDpmS` | numeric | 19,6 | Amount paid with down payments (system currency) |
| `EnvTypeNFe` | int |  | Electronic invoice environment (Brazil) |
| `IsAlt` | char | 1 | Amendment document? |
| `AltBaseTyp` | int |  | Type of the amended document |
| `AltBaseEnt` | int |  | Internal number of the amended document |
| `AuthCode` | nvarchar | 250 | Authorization code |
| `StDlvDate` | datetime |  | Shipment start date |
| `StDlvTime` | int |  | Shipment start time |
| `EndDlvDate` | datetime |  | Shipment end date |
| `EndDlvTime` | int |  | Shipment end time |
| `VclPlate` | nvarchar | 20 | Vehicle license plate |
| `ElCoStatus` | nvarchar | 10 | Electronic communication status |
| `AtDocType` | nvarchar | 2 | Tax authority document type (Portugal) |
| `ElCoMsg` | nvarchar | 254 | Electronic communication message |
| `PrintSEPA` | char | 1 | Print the SEPA direct debit notice? |
| `FreeChrg` | numeric | 19,6 | Amount given free of charge |
| `FreeChrgFC` | numeric | 19,6 | Amount given free of charge (foreign currency) |
| `FreeChrgSC` | numeric | 19,6 | Amount given free of charge (system currency) |
| `NfeValue` | numeric | 19,6 | Electronic invoice amount (Brazil) |
| `FiscDocNum` | nvarchar | 100 | Fiscal document number |
| `RelatedTyp` | int |  | Object type of the related document |
| `RelatedEnt` | int |  | Internal number of the related document |
| `CCDEntry` | int |  | Internal number of the customs declaration |
| `NfePrntFo` | int |  | Electronic invoice print format (Brazil) |
| `ZrdAbs` | int |  | Number of the daily cash register summary |
| `POSRcptNo` | int |  | Cash register receipt number |
| `FoCTax` | numeric | 19,6 | Tax on the free delivery |
| `FoCTaxFC` | numeric | 19,6 | Tax on the free delivery (foreign currency) |
| `FoCTaxSC` | numeric | 19,6 | Tax on the free delivery (system currency) |
| `TpCusPres` | int |  | How the end consumer is present at the sale (Brazil) |
| `ExcDocDate` | datetime |  | Excise duty document date |
| `FoCFrght` | numeric | 19,6 | Freight of the free delivery |
| `FoCFrghtFC` | numeric | 19,6 | Freight of the free delivery (foreign currency) |
| `FoCFrghtSC` | numeric | 19,6 | Freight of the free delivery (system currency) |
| `InterimTyp` | smallint |  | Interim account type |
| `PTICode` | nvarchar | 5 | Point of issue code of the document (Argentina) |
| `Letter` | char | 1 | Folio letter (Argentina) |
| `FolNumFrom` | int |  | First folio number |
| `FolNumTo` | int |  | Last folio number |
| `FolSeries` | int |  | Folio series |
| `SplitTax` | numeric | 19,6 | Split payment tax |
| `SplitTaxFC` | numeric | 19,6 | Split payment tax (foreign currency) |
| `SplitTaxSC` | numeric | 19,6 | Split payment tax (system currency) |
| `ToBinCode` | nvarchar | 228 | Target bin location |
| `PriceMode` | char | 1 | Price type (net or gross) |
| `PoDropPrss` | char | 1 | Create a drop-ship purchase order? |
| `PermitNo` | nvarchar | 20 | Permit number |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `DocTaxID` | nvarchar | 32 | Tax number on the document |
| `DateReport` | datetime |  | Reporting date |
| `RepSection` | nvarchar | 3 | Tax return section |
| `ExclTaxRep` | char | 1 | Excluded from the control statement? |
| `PosCashReg` | int |  | Cash register registration number |
| `DmpTransID` | nvarchar | 20 | Internal number of the down payment journal entry |
| `ECommerBP` | nvarchar | 15 | E-commerce operator business partner |
| `EComerGSTN` | nvarchar | 15 | Tax number of the e-commerce operator (India) |
| `Revision` | char | 1 | Revised document? |
| `RevRefNo` | nvarchar | 100 | Reference number of the original document |
| `RevRefDate` | datetime |  | Reference date of the original document |
| `RevCreRefN` | nvarchar | 100 | Reference number of the original memo |
| `RevCreRefD` | datetime |  | Reference date of the original memo |
| `TaxInvNo` | nvarchar | 100 | Tax invoice number |
| `FrmBpDate` | datetime |  | Date on which the document arrived from the vendor |
| `GSTTranTyp` | nvarchar | 2 | Goods and services tax transaction type (India) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `ComTrade` | char | 1 | Commission trade flag |
| `UseBilAddr` | char | 1 | Determine tax by the bill-to address? (India) |
| `IssReason` | smallint |  | Reason for issuing the memo |
| `ComTradeRt` | char | 1 | Commission trade return? |
| `SplitPmnt` | char | 1 | Split payment? |
| `SOIWizId` | int |  | Declaration wizard number |
| `SelfPosted` | char | 1 | Self-invoice created? |
| `EnBnkAcct` | ntext |  | Encrypted form of the bank account |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `SAPPassprt` | ntext |  | Technical tracing data (SAP Passport) |
| `EWBGenType` | char | 1 | Electronic waybill generation type (India) |
| `CtActTax` | numeric | 19,6 | Tax calculated by the recipient |
| `CtActTaxFC` | numeric | 19,6 | Tax calculated by the recipient (foreign currency) |
| `CtActTaxSC` | numeric | 19,6 | Tax calculated by the recipient (system currency) |
| `EDocType` | char |  | Electronic document type |
| `QRCodeSrc` | ntext |  | Source text of the QR code |
| `AggregDoc` | char |  | Aggregated document? |
| `DataVers` | int |  | Data version (technical) |
| `QRCodeSPGn` | ntext |  | Text of the payment QR code |
| `FCEPmnMean` | char |  | Payment means of the electronic credit invoice (Argentina) |
| `NotRel4MI` | char |  | Exclude from the monthly invoice? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## RDR1

Sales order: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |
| `VendorNum` | nvarchar | 50 | Manufacturer catalog number |
| `TaxStatus` | char | 1 | Taxable? (Y: Yes, N: No) |
| `Flags` | int |  | Document flags (technical) |
| `OpenCreQty` | numeric | 19,6 | Quantity open for a credit memo |
| `UseBaseUn` | char | 1 | Inventory unit of measure used? (Y: Yes, N: No) |
| `OpenSumSys` | numeric | 19,6 | Open amount (system currency) |
| `InvntSttus` | char | 1 | Warehouse status of the line (O: Open, C: Closed) |
| `Height1` | numeric | 19,6 | Height 1 |
| `Hght1Unit` | smallint |  | Unit of height 1 |
| `Height2` | numeric | 19,6 | Height 2 |
| `Hght2Unit` | smallint |  | Unit of height 2 |
| `Width1` | numeric | 19,6 | Width 1 |
| `Wdth1Unit` | smallint |  | Unit of width 1 |
| `Width2` | numeric | 19,6 | Width 2 |
| `Wdth2Unit` | smallint |  | Unit of width 2 |
| `Length1` | numeric | 19,6 | Length 1 |
| `Len1Unit` | smallint |  | Unit of length 1 |
| `length2` | numeric | 19,6 | Length 2 |
| `Len2Unit` | smallint |  | Unit of length 2 |
| `VolUnit` | smallint |  | Volume unit |
| `Wght1Unit` | smallint |  | Unit of weight 1 |
| `Weight2` | numeric | 19,6 | Weight 2 |
| `Wght2Unit` | smallint |  | Unit of weight 2 |
| `Factor1` | numeric | 19,6 | Quantity factor 1 |
| `Factor2` | numeric | 19,6 | Quantity factor 2 |
| `Factor3` | numeric | 19,6 | Quantity factor 3 |
| `Factor4` | numeric | 19,6 | Quantity factor 4 |
| `PackQty` | numeric | 19,6 | Number of packages |
| `UpdInvntry` | char | 1 | Inventory update type |
| `BaseDocNum` | int |  | Number of the source document |
| `BaseAtCard` | nvarchar | 100 | Business partner reference in the base document |
| `SWW` | nvarchar | 16 | Additional identifier |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `LogInstanc` | int |  | Change log instance number |
| `BlockNum` | nvarchar | 100 | Block number |
| `ImportLog` | nvarchar | 20 | Import entry |
| `DedVatSum` | numeric | 19,6 | Deductible tax amount |
| `DedVatSumF` | numeric | 19,6 | Deductible tax amount (foreign currency) |
| `DedVatSumS` | numeric | 19,6 | Deductible tax amount (system currency) |
| `IsAqcuistn` | char | 1 | Intra-EU acquisition? |
| `DistribSum` | numeric | 19,6 | Freight distributed to the line |
| `DstrbSumFC` | numeric | 19,6 | Freight distributed to the line (foreign currency) |
| `DstrbSumSC` | numeric | 19,6 | Freight distributed to the line (system currency) |
| `GrssProfSC` | numeric | 19,6 | Gross profit of the line (system currency) |
| `GrssProfFC` | numeric | 19,6 | Gross profit of the line (foreign currency) |
| `INMPrice` | numeric | 19,6 | Sales price of the item in the stock ledger |
| `PoTrgNum` | int |  | Number of the purchase order created |
| `PoTrgEntry` | nvarchar | 11 | Internal number of the purchase order created |
| `PoLineNum` | int |  | Line number of the purchase order created |
| `Address` | nvarchar | 254 | Address |
| `TaxType` | char | 1 | Tax type |
| `OrigItem` | nvarchar | 50 | Original item replaced by an alternative |
| `PickOty` | numeric | 19,6 | Picked quantity |
| `TrnsCode` | smallint |  | Shipping type |
| `VatAppld` | numeric | 19,6 | VAT carried to the target document |
| `VatAppldFC` | numeric | 19,6 | VAT carried to the target document (foreign currency) |
| `VatAppldSC` | numeric | 19,6 | VAT carried to the target document (system currency) |
| `BaseQty` | numeric | 19,6 | Quantity in the base document |
| `BaseOpnQty` | numeric | 19,6 | Open quantity in the base document |
| `VatDscntPr` | numeric | 19,6 | VAT discount (%) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `EquVatPer` | numeric | 19,6 | Equalization tax rate (%) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `LineVat` | numeric | 19,6 | Net VAT of the line |
| `LineVatlF` | numeric | 19,6 | Net VAT of the line (foreign currency) |
| `LineVatS` | numeric | 19,6 | Net VAT of the line (system currency) |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `ToStock` | numeric | 19,6 | Part of the correction posted to stock |
| `ToDiff` | numeric | 19,6 | Part of the correction posted to the difference account |
| `ExciseAmt` | numeric | 19,6 | Excise duty amount |
| `TaxPerUnit` | numeric | 19,6 | Tax per unit |
| `TotInclTax` | numeric | 19,6 | Total including tax |
| `StckDstSum` | numeric | 19,6 | Freight distributed to stock |
| `ReleasQtty` | numeric | 19,6 | Quantity released for picking |
| `LineType` | char | 1 | Line type |
| `TranType` | char | 1 | Transaction type |
| `OwnerCode` | int |  | Employee number of the document owner |
| `ConsumeFCT` | char | 1 | Consume the sales forecast? |
| `LstByDsSum` | numeric | 19,6 | Freight distributed in the last purchase |
| `StckINMPr` | numeric | 19,6 | Inventory price in the stock ledger |
| `LstBINMPr` | numeric | 19,6 | Last purchase price in the stock ledger |
| `StckDstFc` | numeric | 19,6 | Freight distributed to stock (foreign currency) |
| `StckDstSc` | numeric | 19,6 | Freight distributed to stock (system currency) |
| `LstByDsFc` | numeric | 19,6 | Freight distributed in the last purchase (foreign currency) |
| `LstByDsSc` | numeric | 19,6 | Freight distributed in the last purchase (system currency) |
| `StockSum` | numeric | 19,6 | Inventory amount of the line |
| `StockSumFc` | numeric | 19,6 | Inventory amount of the line (foreign currency) |
| `StockSumSc` | numeric | 19,6 | Inventory amount of the line (system currency) |
| `StckSumApp` | numeric | 19,6 | Inventory amount carried to the target document |
| `StckAppFc` | numeric | 19,6 | Inventory amount carried to the target document (foreign currency) |
| `StckAppSc` | numeric | 19,6 | Inventory amount carried to the target document (system currency) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code of the line |
| `ShipToDesc` | nvarchar | 254 | Ship-to address of the line |
| `StckAppD` | numeric | 19,6 | Distributed freight carried to the target document |
| `StckAppDFC` | numeric | 19,6 | Distributed freight carried to the target document (foreign currency) |
| `StckAppDSC` | numeric | 19,6 | Distributed freight carried to the target document (system currency) |
| `BasePrice` | char | 1 | Price from which the total is calculated |
| `GTotalFC` | numeric | 19,6 | Line total including tax (foreign currency) |
| `GTotalSC` | numeric | 19,6 | Line total including tax (system currency) |
| `DistribExp` | char | 1 | Distribute freight to this line? |
| `DescOW` | char | 1 | Description changed manually? |
| `DetailsOW` | char | 1 | Details changed manually? |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `VatWoDpm` | numeric | 19,6 | VAT before the down payment is drawn |
| `VatWoDpmFc` | numeric | 19,6 | VAT before the down payment is drawn (foreign currency) |
| `VatWoDpmSc` | numeric | 19,6 | VAT before the down payment is drawn (system currency) |
| `CFOPCode` | nvarchar | 6 | Fiscal operation code (Brazil, CFOP) |
| `CSTCode` | nvarchar | 6 | ICMS tax status code (Brazil) |
| `Usage` | int |  | Usage code (Brazil) |
| `TaxOnly` | char | 1 | Tax-only line? |
| `WtCalced` | char | 1 | Withholding tax calculated? |
| `QtyToShip` | numeric | 19,6 | Quantity to be shipped |
| `OrderedQty` | numeric | 19,6 | Ordered quantity |
| `CiOppLineN` | int |  | Number of the matching line in the correction invoice |
| `ChgAsmBoMW` | char | 1 | Change the warehouse of the assembly components? |
| `TaxDistSum` | numeric | 19,6 | Distributed tax |
| `TaxDistSFC` | numeric | 19,6 | Distributed tax (foreign currency) |
| `TaxDistSSC` | numeric | 19,6 | Distributed tax (system currency) |
| `PostTax` | char | 1 | Post the tax in the price to stock? |
| `Excisable` | char | 1 | Subject to excise duty? (India) |
| `AssblValue` | numeric | 19,6 | Assessable value (India) |
| `RG23APart1` | int |  | RG23A part 1 number (India) |
| `RG23APart2` | int |  | RG23A part 2 number (India) |
| `RG23CPart1` | int |  | RG23C part 1 number (India) |
| `RG23CPart2` | int |  | RG23C part 2 number (India) |
| `CogsOcrCo2` | nvarchar | 8 | Distribution rule of the cost posting (dimension 2) |
| `CogsOcrCo3` | nvarchar | 8 | Distribution rule of the cost posting (dimension 3) |
| `CogsOcrCo4` | nvarchar | 8 | Distribution rule of the cost posting (dimension 4) |
| `CogsOcrCo5` | nvarchar | 8 | Distribution rule of the cost posting (dimension 5) |
| `LnExcised` | char | 1 | Excise duty of the line processed? (India) |
| `LocCode` | int |  | Location code |
| `GPTtlBasPr` | numeric | 19,6 | Total cost used for the gross profit |
| `unitMsr2` | nvarchar | 100 | Sales or purchasing unit when the inventory unit is used |
| `NumPerMsr2` | numeric | 19,6 | Quantity in the unit when the inventory unit is used |
| `SpecPrice` | char | 1 | Source of the price |
| `CSTfIPI` | nvarchar | 2 | IPI tax status code (Brazil) |
| `CSTfPIS` | nvarchar | 2 | PIS tax status code (Brazil) |
| `CSTfCOFINS` | nvarchar | 2 | COFINS tax status code (Brazil) |
| `ExLineNo` | nvarchar | 10 | External line number |
| `isSrvCall` | char | 1 | Created from a service call? (Y: Yes, N: No) |
| `PQTReqQty` | numeric | 19,6 | Quantity requested in the purchase quotation |
| `PQTReqDate` | datetime |  | Date requested in the purchase quotation |
| `PcDocType` | int |  | Type of the purchase confirmation document |
| `PcQuantity` | numeric | 19,6 | Quantity in the purchase confirmation |
| `LinManClsd` | char | 1 | Line closed manually? (Y: Yes, N: No) |
| `VatGrpSrc` | char | 1 | Where the tax group comes from |
| `ActBaseEnt` | int |  | Internal number of the actual base document |
| `ActBaseLn` | int |  | Line number of the actual base document |
| `ActBaseNum` | int |  | Number of the actual base document |
| `OpenRtnQty` | numeric | 19,6 | Quantity open for return |
| `CredOrigin` | char | 1 | Credit origin (Brazil) |
| `Surpluses` | numeric | 19,6 | Surplus quantity |
| `DefBreak` | numeric | 19,6 | Defective and broken quantity |
| `Shortages` | numeric | 19,6 | Shortage quantity |
| `UomEntry2` | int |  | Internal number of the unit when the inventory unit is used |
| `UomCode2` | nvarchar | 20 | Unit code when the inventory unit is used |
| `NeedQty` | char | 1 | Take the item quantity into account? |
| `PartRetire` | char | 1 | Is the fixed asset partially retired? |
| `RetireQty` | numeric | 19,6 | Retired quantity |
| `RetireAPC` | numeric | 19,6 | Retired asset cost |
| `RetirAPCFC` | numeric | 19,6 | Retired asset cost (foreign currency) |
| `RetirAPCSC` | numeric | 19,6 | Retired asset cost (system currency) |
| `EnSetCost` | char | 1 | Can the return cost be entered manually? |
| `RetCost` | numeric | 19,6 | Cost to be used in the return |
| `Incoterms` | int |  | Terms of delivery (Incoterms) |
| `TransMod` | int |  | Mode of transport |
| `DistribIS` | char | 1 | Distribute the Intrastat charge? (EU) |
| `ISDistrb` | numeric | 19,6 | Distributed Intrastat charge (EU) |
| `ISDistrbFC` | numeric | 19,6 | Distributed Intrastat charge (EU) (foreign currency) |
| `ISDistrbSC` | numeric | 19,6 | Distributed Intrastat charge (EU) (system currency) |
| `IsByPrdct` | char | 1 | By-product? (Y: Yes, N: No) |
| `ItemType` | int |  | Type of the record on the line (item or resource) |
| `PriceEdit` | char | 1 | Price changed manually? (Y: Yes, N: No) |
| `PrntLnNum` | int |  | Number of the parent line |
| `LinePoPrss` | char | 1 | Create a purchase order for the line? |
| `FreeChrgBP` | char | 1 | Free-of-charge line? |
| `TaxRelev` | char | 1 | Include the line in the tax report? |
| `LegalText` | nvarchar | 254 | Legal text |
| `ThirdParty` | char | 1 | Third-party goods? |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `InvQtyOnly` | char | 1 | Only the inventory unit quantity changed? |
| `UnencReasn` | int |  | ICMS exemption reason (Brazil) |
| `ShipFromCo` | nvarchar | 50 | Ship-from address code |
| `ShipFromDe` | nvarchar | 254 | Ship-from address |
| `FisrtBin` | nvarchar | 228 | First bin location |
| `AllocBinC` | nvarchar | 11 | Number of bin locations allocated |
| `ExpType` | nvarchar | 4 | Expense type |
| `ExpUUID` | nvarchar | 50 | Unique ID of the expense document |
| `ExpOpType` | char | 1 | Expense operation type |
| `DIOTNat` | nvarchar | 3 | DIOT nationality (Mexico) |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `GPBefDisc` | numeric | 19,6 | Price including VAT before discount |
| `ReturnRsn` | smallint |  | Return reason |
| `ReturnAct` | smallint |  | Action to take on the return |
| `StgSeqNum` | int |  | Order of the production stage |
| `StgEntry` | int |  | Internal number of the production stage |
| `StgDesc` | nvarchar | 100 | Description of the production stage |
| `ItmTaxType` | nvarchar | 2 | Tax class of the item (India) |
| `SacEntry` | int |  | Internal number of the service accounting code (India) |
| `NCMCode` | int |  | Goods classification code (Brazil, NCM) |
| `HsnEntry` | int |  | Internal number of the goods classification code (India) |
| `OriBAbsEnt` | int |  | Internal number of the original base document |
| `OriBLinNum` | int |  | Line number of the original base document |
| `OriBDocTyp` | int |  | Object type of the original base document |
| `IsPrscGood` | char | 1 | Prescribed goods? |
| `IsCstmAct` | char | 1 | Does the buyer calculate the tax? |
| `EncryptIV` | nvarchar |  | Encryption initialization vector (technical) |
| `IndEscala` | char |  | Production scale indicator (Brazil) |
| `CNJPMan` | nvarchar |  | Tax number of the manufacturer (Brazil) |
| `ListNum` | smallint |  | Price list number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | ListNum = ListNum |

## RDR2

Sales order: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RDR3

Sales order: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RDR4

Sales order: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## RDR5

Sales order: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ORDR`](#ordr) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## RDR6

Sales order: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |

## RDR7

Sales order: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |

## RDR8

Sales order: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## RDR9

Sales order: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |

## RDR10

Sales order: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |

## RDR11

Sales order: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## RDR12

Sales order: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |

## RDR19

Sales order: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## RDR21

Sales order: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |

## RDR14

Sales order: components of the assembly BOM

> Filled only for items whose BOM type is assembly.

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Order of the component |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity per parent item |
| `TotalQty` | numeric | 19,6 | Total quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `BaseChildN` | int |  | Order of the component in the base document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDR`](#ordr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## ODLN

Delivery headers

> Goods leave the stock here. An invoice based on a delivery does not reduce the stock again.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (15) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Delivery date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `GrosProfFC` | numeric | 19,6 | Gross profit (foreign currency) |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `ImportEnt` | int |  | Import file number |
| `CreateTran` | char | 1 | Create a journal entry? |
| `SummryType` | char | 1 | Summary method in printing (N: No summary, I: By item, D: By document) |
| `UpdCardBal` | char | 1 | Which business partner balance is updated (N: None, O: Orders, D: Deliveries) |
| `Instance` | smallint |  | Instance number (for year transfer) |
| `Flags` | int |  | Document flags (technical) |
| `InvntDirec` | char | 1 | Inventory direction (X: Issue, E: Receipt) |
| `ShowSCN` | char | 1 | Show the business partner catalog number? |
| `FatherCard` | nvarchar | 15 | Consolidating business partner of the document |
| `DiscSumSy` | numeric | 19,6 | Document discount amount (system currency) |
| `FatherType` | char | 1 | Consolidation type (P: Payment, D: Delivery) |
| `GrosProfSy` | numeric | 19,6 | Gross profit (system currency) |
| `IsICT` | char | 1 | Invoice and payment posted together (retail sale)? |
| `Volume` | numeric | 19,6 | Total volume |
| `VolUnit` | smallint |  | Volume unit |
| `Weight` | numeric | 19,6 | Total weight |
| `WeightUnit` | smallint |  | Weight unit |
| `Filler` | nvarchar | 8 | Source warehouse (in transfer documents) |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `StampNum` | nvarchar | 16 | Stamp number |
| `isCrin` | char | 1 | Correction invoice? |
| `selfInv` | char | 1 | Invoice issued by the buyer (self-invoice)? |
| `VatPaid` | numeric | 19,6 | VAT paid to date |
| `VatPaidFC` | numeric | 19,6 | VAT paid to date (foreign currency) |
| `VatPaidSys` | numeric | 19,6 | VAT paid to date (system currency) |
| `TotalExpSC` | numeric | 19,6 | Freight total (system currency) |
| `DunnLevel` | int |  | Dunning level |
| `LogInstanc` | int |  | Change log instance number |
| `Exported` | char | 1 | Exported? |
| `StationID` | int |  | Number of the computer on which the document was entered |
| `NetProc` | char | 1 | Net procedure? |
| `AqcsTax` | numeric | 19,6 | EU acquisition tax |
| `AqcsTaxFC` | numeric | 19,6 | EU acquisition tax (foreign currency) |
| `AqcsTaxSC` | numeric | 19,6 | EU acquisition tax (system currency) |
| `CashDiscPr` | numeric | 19,6 | Cash discount (%) |
| `CashDiscnt` | numeric | 19,6 | Cash discount amount |
| `CashDiscFC` | numeric | 19,6 | Cash discount amount (foreign currency) |
| `CashDiscSC` | numeric | 19,6 | Cash discount amount (system currency) |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `WTSumSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `RoundDifFC` | numeric | 19,6 | Rounding difference (foreign currency) |
| `RoundDifSy` | numeric | 19,6 | Rounding difference (system currency) |
| `CheckDigit` | char | 1 | Check digit |
| `Form1099` | int |  | 1099 form code (USA) |
| `Box1099` | nvarchar | 20 | 1099 box number (USA) |
| `submitted` | char | 1 | Sent? |
| `PoPrss` | char | 1 | Purchase order process started? |
| `RevisionPo` | char | 1 | Split the purchase order? |
| `Segment` | smallint |  | Number segment |
| `Pick` | char | 1 | Included in a pick list? |
| `BlockDunn` | char | 1 | Block dunning letters? (Y: Yes, N: No) |
| `PayBlock` | char | 1 | Payment blocked? (Y: Yes, N: No) |
| `PayBlckRef` | int |  | Internal number of the payment block reason |
| `MaxDscn` | char | 1 | Maximum discount given? |
| `Reserve` | char | 1 | Reserve document? |
| `Max1099` | numeric | 19,6 | Maximum 1099 amount (USA) |
| `CntrlBnk` | nvarchar | 15 | Central bank indicator |
| `PickRmrk` | nvarchar | 254 | Picking remarks |
| `ISRCodLine` | nvarchar | 53 | Payment slip (ISR) code line (Switzerland) |
| `ExpAppl` | numeric | 19,6 | Freight carried to the target document |
| `ExpApplFC` | numeric | 19,6 | Freight carried to the target document (foreign currency) |
| `ExpApplSC` | numeric | 19,6 | Freight carried to the target document (system currency) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `LetterNum` | nvarchar | 20 | Number of the tax exemption letter |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `WTAppliedF` | numeric | 19,6 | Applied withholding tax (foreign currency) |
| `BoeReserev` | char | 1 | Reserved for a bill of exchange? |
| `AgentCode` | nvarchar | 32 | Agent code |
| `WTAppliedS` | numeric | 19,6 | Applied withholding tax (system currency) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `VATFirst` | char | 1 | VAT charged in the first installment? |
| `NnSbAmnt` | numeric | 19,6 | Amount not subject to withholding tax |
| `NnSbAmntSC` | numeric | 19,6 | Amount not subject to withholding tax (system currency) |
| `NbSbAmntFC` | numeric | 19,6 | Amount not subject to withholding tax (foreign currency) |
| `ExepAmnt` | numeric | 19,6 | Amount exempt from withholding tax |
| `ExepAmntSC` | numeric | 19,6 | Amount exempt from withholding tax (system currency) |
| `ExepAmntFC` | numeric | 19,6 | Amount exempt from withholding tax (foreign currency) |
| `VatDate` | datetime |  | VAT date |
| `CorrExt` | nvarchar | 25 | Number of the corrected external document |
| `CorrInv` | int |  | Internal number of the corrected document |
| `NCorrInv` | int |  | Next correction document |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `BaseAmnt` | numeric | 19,6 | Withholding tax base amount |
| `BaseAmntSC` | numeric | 19,6 | Withholding tax base amount (system currency) |
| `BaseAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `TxInvRptNo` | nvarchar | 10 | Tax invoice report number |
| `TxInvRptDt` | datetime |  | Tax invoice report date |
| `KVVATCode` | ntext |  | VAT code of the tax invoice report |
| `WTDetails` | nvarchar | 100 | Withholding tax details |
| `SumAbsId` | int |  | Internal number of the VAT summary report |
| `SumRptDate` | datetime |  | Date of the VAT summary report |
| `ManualNum` | nvarchar | 20 | Manually entered number |
| `UseShpdGd` | char | 1 | Use the shipped goods account? |
| `BaseVtAt` | numeric | 19,6 | VAT in the withholding tax base |
| `BaseVtAtSC` | numeric | 19,6 | VAT in the withholding tax base (system currency) |
| `BaseVtAtFC` | numeric | 19,6 | VAT in the withholding tax base (foreign currency) |
| `NnSbVAt` | numeric | 19,6 | VAT amount not subject to withholding tax |
| `NnSbVAtSC` | numeric | 19,6 | VAT amount not subject to withholding tax (system currency) |
| `NbSbVAtFC` | numeric | 19,6 | VAT amount not subject to withholding tax (foreign currency) |
| `ExptVAt` | numeric | 19,6 | VAT amount exempt from withholding tax |
| `ExptVAtSC` | numeric | 19,6 | VAT amount exempt from withholding tax (system currency) |
| `ExptVAtFC` | numeric | 19,6 | VAT amount exempt from withholding tax (foreign currency) |
| `LYPmtAt` | numeric | 19,6 | Payments of the previous year |
| `LYPmtAtSC` | numeric | 19,6 | Payments of the previous year (system currency) |
| `LYPmtAtFC` | numeric | 19,6 | Payments of the previous year (foreign currency) |
| `DpmStatus` | char | 1 | Status of the down payment invoice |
| `DpmAmntSC` | numeric | 19,6 | Down payment amount (system currency) |
| `DpmAmntFC` | numeric | 19,6 | Down payment amount (foreign currency) |
| `DpmDrawn` | char | 1 | Drawn from the down payment? |
| `PaidSum` | numeric | 19,6 | Total paid |
| `PaidSumFc` | numeric | 19,6 | Total paid (foreign currency) |
| `PaidSumSc` | numeric | 19,6 | Total paid (system currency) |
| `DpmApplFc` | numeric | 19,6 | Down payment applied to the document (foreign currency) |
| `DpmApplSc` | numeric | 19,6 | Down payment applied to the document (system currency) |
| `LPgFolioN` | int |  | Folio number of the last page of the document |
| `Header` | ntext |  | Opening text of the document |
| `Footer` | ntext |  | Closing text of the document |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `BPChCode` | nvarchar | 15 | Channel business partner code |
| `BPChCntc` | int |  | Contact person of the channel business partner |
| `IsPaytoBnk` | char | 1 | Payable to the bank? |
| `BnkCntry` | nvarchar | 3 | Country of the bank to be paid |
| `BankCode` | nvarchar | 30 | Code of the bank to be paid |
| `BnkAccount` | nvarchar | 50 | Bank account to be paid |
| `BnkBranch` | nvarchar | 50 | Branch of the bank to be paid |
| `TrackNo` | nvarchar | 30 | Shipment tracking number |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `BPNameOW` | char | 1 | Business partner name changed manually? |
| `BillToOW` | char | 1 | Bill-to address changed manually? |
| `ShipToOW` | char | 1 | Ship-to address changed manually? |
| `RetInvoice` | char | 1 | Return invoice? |
| `ClsDate` | datetime |  | Closing date of the document |
| `MInvNum` | int |  | Monthly invoice number |
| `MInvDate` | datetime |  | Monthly invoice date |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `Model` | nvarchar | 6 | Fiscal document model (Brazil) |
| `TaxOnExp` | numeric | 19,6 | Tax on freight |
| `TaxOnExpFc` | numeric | 19,6 | Tax on freight (foreign currency) |
| `TaxOnExpSc` | numeric | 19,6 | Tax on freight (system currency) |
| `TaxOnExAp` | numeric | 19,6 | Tax on the freight carried over |
| `TaxOnExApF` | numeric | 19,6 | Tax on the freight carried over (foreign currency) |
| `TaxOnExApS` | numeric | 19,6 | Tax on the freight carried over (system currency) |
| `LastPmnTyp` | char | 1 | Type of the last payment |
| `LndCstNum` | int |  | Landed costs number |
| `UseCorrVat` | char | 1 | Use the correction tax group? |
| `BlkCredMmo` | char | 1 | Block the target credit memo? |
| `OpenForLaC` | char | 1 | Open for landed cost distribution? |
| `Excised` | char | 1 | Excise duty processed? (India) |
| `ExcRefDate` | datetime |  | Excise duty reference date (India) |
| `ExcRmvTime` | nvarchar | 8 | Excise duty removal time (India) |
| `SrvGpPrcnt` | numeric | 19,6 | Gross profit percentage of the service document (%) |
| `DepositNum` | int |  | Deposit number |
| `CertNum` | nvarchar | 31 | Certificate number |
| `DutyStatus` | char | 1 | Duty status (with or without payment) |
| `AutoCrtFlw` | char | 1 | Create the follow-up document automatically? |
| `FlwRefDate` | datetime |  | Reference date of the follow-up document |
| `FlwRefNum` | nvarchar | 100 | Reference number of the follow-up document |
| `VatJENum` | int |  | Internal number of the VAT journal entry |
| `DpmVat` | numeric | 19,6 | VAT of the down payment |
| `DpmVatFc` | numeric | 19,6 | VAT of the down payment (foreign currency) |
| `DpmVatSc` | numeric | 19,6 | VAT of the down payment (system currency) |
| `DpmAppVat` | numeric | 19,6 | VAT of the applied down payment |
| `DpmAppVatF` | numeric | 19,6 | VAT of the applied down payment (foreign currency) |
| `DpmAppVatS` | numeric | 19,6 | VAT of the applied down payment (system currency) |
| `InsurOp347` | char | 1 | 347 report insurance operation (Spain) |
| `IgnRelDoc` | char | 1 | Ignore related documents in archiving? |
| `BuildDesc` | nvarchar | 50 | Program build that created the record |
| `ResidenNum` | char | 1 | Residence number |
| `Checker` | int |  | Checked by |
| `Payee` | int |  | Payee |
| `CopyNumber` | int |  | Number of copies printed |
| `SSIExmpt` | char | 1 | Exempt from SSI reporting? |
| `PQTGrpSer` | int |  | Series of the purchase quotation group |
| `PQTGrpNum` | int |  | Number of the purchase quotation group |
| `PQTGrpHW` | char | 1 | Purchase quotation group assigned manually? |
| `ReopOriDoc` | char | 1 | Should the return reopen the source order? |
| `ReopManCls` | char | 1 | Reopen manually closed orders? |
| `DocManClsd` | char | 1 | Document closed manually? (Y: Yes, N: No) |
| `ClosingOpt` | smallint |  | Date option used for the closing entry |
| `SpecDate` | datetime |  | Closing date given by the user |
| `Ordered` | char | 1 | Included in a payment order? (Y: Yes, N: No) |
| `NTSApprov` | char | 1 | Approved by the tax authority? (South Korea) |
| `NTSWebSite` | smallint |  | e-tax website (South Korea) |
| `NTSeTaxNo` | nvarchar | 50 | e-tax number (South Korea) |
| `NTSApprNo` | nvarchar | 50 | Tax authority approval number (South Korea) |
| `PayDuMonth` | char | 1 | Due date start (such as E: End of month, H: Mid-month) |
| `ExtraMonth` | smallint |  | Months added to the due date |
| `ExtraDays` | smallint |  | Days added to the due date |
| `CdcOffset` | smallint |  | Cash discount day offset |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar | 50 | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `EDocGenTyp` | char | 1 | Electronic document generation type |
| `ESeries` | smallint |  | Electronic series |
| `EDocExpFrm` | int |  | Electronic document file format |
| `OnlineQuo` | char | 1 | Create an online quotation? |
| `POSEqNum` | nvarchar | 20 | Cash register device number |
| `POSManufSN` | nvarchar | 20 | Manufacturer serial number of the cash register |
| `POSCashN` | int |  | Cashier number |
| `EDocCntnt` | ntext |  | Content of the electronic document |
| `EDocProces` | char | 1 | Electronic document processing status |
| `EDocErrCod` | nvarchar | 50 | Electronic document error code |
| `EDocErrMsg` | ntext |  | Electronic document error message |
| `EDocCancel` | char | 1 | Electronic document cancellation status |
| `EDocTest` | char | 1 | Test electronic document? |
| `EDocPrefix` | nvarchar | 10 | Electronic document prefix |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `DpmAsDscnt` | char | 1 | Down payment drawn as a discount? |
| `Attachment` | ntext |  | Attachment path |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `GTSRlvnt` | char | 1 | Include in the Golden Tax System? (China) |
| `BaseDisc` | numeric | 19,6 | Document discount amount in the tax base |
| `BaseDiscSc` | numeric | 19,6 | Document discount amount in the tax base (system currency) |
| `BaseDiscFc` | numeric | 19,6 | Document discount amount in the tax base (foreign currency) |
| `BaseDiscPr` | numeric | 19,6 | Tax base discount rate (%) |
| `SrvTaxRule` | char | 1 | Apply the service tax rule? (India) |
| `AnnInvDecR` | int |  | Annual invoice declaration reference |
| `Supplier` | nvarchar | 15 | Person who issued the goods |
| `Releaser` | int |  | Person who approved the goods issue |
| `Receiver` | int |  | Person who received the goods |
| `ToWhsCode` | nvarchar | 8 | Target warehouse (in transfer documents) |
| `AssetDate` | datetime |  | Fixed asset value date |
| `Requester` | nvarchar | 25 | Requesting user or employee |
| `ReqName` | nvarchar | 155 | Name of the requester |
| `Branch` | smallint |  | Branch of the requester |
| `Department` | smallint |  | Department of the requester |
| `Email` | nvarchar | 100 | Email of the requester |
| `Notify` | char | 1 | Notify the requester? |
| `ReqType` | int |  | Requester type (12: User, 171: Employee) |
| `OriginType` | char | 1 | Origin of the document |
| `IsReuseNum` | char | 1 | Document number reused? |
| `IsReuseNFN` | char | 1 | Nota fiscal number reused? (Brazil) |
| `DocDlvry` | char | 1 | Sending status of the document |
| `PaidDpm` | numeric | 19,6 | Amount paid with down payments |
| `PaidDpmF` | numeric | 19,6 | Amount paid with down payments (foreign currency) |
| `PaidDpmS` | numeric | 19,6 | Amount paid with down payments (system currency) |
| `EnvTypeNFe` | int |  | Electronic invoice environment (Brazil) |
| `IsAlt` | char | 1 | Amendment document? |
| `AltBaseTyp` | int |  | Type of the amended document |
| `AltBaseEnt` | int |  | Internal number of the amended document |
| `AuthCode` | nvarchar | 250 | Authorization code |
| `StDlvDate` | datetime |  | Shipment start date |
| `StDlvTime` | int |  | Shipment start time |
| `EndDlvDate` | datetime |  | Shipment end date |
| `EndDlvTime` | int |  | Shipment end time |
| `VclPlate` | nvarchar | 20 | Vehicle license plate |
| `ElCoStatus` | nvarchar | 10 | Electronic communication status |
| `AtDocType` | nvarchar | 2 | Tax authority document type (Portugal) |
| `ElCoMsg` | nvarchar | 254 | Electronic communication message |
| `PrintSEPA` | char | 1 | Print the SEPA direct debit notice? |
| `FreeChrg` | numeric | 19,6 | Amount given free of charge |
| `FreeChrgFC` | numeric | 19,6 | Amount given free of charge (foreign currency) |
| `FreeChrgSC` | numeric | 19,6 | Amount given free of charge (system currency) |
| `NfeValue` | numeric | 19,6 | Electronic invoice amount (Brazil) |
| `FiscDocNum` | nvarchar | 100 | Fiscal document number |
| `RelatedTyp` | int |  | Object type of the related document |
| `RelatedEnt` | int |  | Internal number of the related document |
| `CCDEntry` | int |  | Internal number of the customs declaration |
| `NfePrntFo` | int |  | Electronic invoice print format (Brazil) |
| `ZrdAbs` | int |  | Number of the daily cash register summary |
| `POSRcptNo` | int |  | Cash register receipt number |
| `FoCTax` | numeric | 19,6 | Tax on the free delivery |
| `FoCTaxFC` | numeric | 19,6 | Tax on the free delivery (foreign currency) |
| `FoCTaxSC` | numeric | 19,6 | Tax on the free delivery (system currency) |
| `TpCusPres` | int |  | How the end consumer is present at the sale (Brazil) |
| `ExcDocDate` | datetime |  | Excise duty document date |
| `FoCFrght` | numeric | 19,6 | Freight of the free delivery |
| `FoCFrghtFC` | numeric | 19,6 | Freight of the free delivery (foreign currency) |
| `FoCFrghtSC` | numeric | 19,6 | Freight of the free delivery (system currency) |
| `InterimTyp` | smallint |  | Interim account type |
| `PTICode` | nvarchar | 5 | Point of issue code of the document (Argentina) |
| `Letter` | char | 1 | Folio letter (Argentina) |
| `FolNumFrom` | int |  | First folio number |
| `FolNumTo` | int |  | Last folio number |
| `FolSeries` | int |  | Folio series |
| `SplitTax` | numeric | 19,6 | Split payment tax |
| `SplitTaxFC` | numeric | 19,6 | Split payment tax (foreign currency) |
| `SplitTaxSC` | numeric | 19,6 | Split payment tax (system currency) |
| `ToBinCode` | nvarchar | 228 | Target bin location |
| `PriceMode` | char | 1 | Price type (net or gross) |
| `PoDropPrss` | char | 1 | Create a drop-ship purchase order? |
| `PermitNo` | nvarchar | 20 | Permit number |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `DocTaxID` | nvarchar | 32 | Tax number on the document |
| `DateReport` | datetime |  | Reporting date |
| `RepSection` | nvarchar | 3 | Tax return section |
| `ExclTaxRep` | char | 1 | Excluded from the control statement? |
| `PosCashReg` | int |  | Cash register registration number |
| `DmpTransID` | nvarchar | 20 | Internal number of the down payment journal entry |
| `ECommerBP` | nvarchar | 15 | E-commerce operator business partner |
| `EComerGSTN` | nvarchar | 15 | Tax number of the e-commerce operator (India) |
| `Revision` | char | 1 | Revised document? |
| `RevRefNo` | nvarchar | 100 | Reference number of the original document |
| `RevRefDate` | datetime |  | Reference date of the original document |
| `RevCreRefN` | nvarchar | 100 | Reference number of the original memo |
| `RevCreRefD` | datetime |  | Reference date of the original memo |
| `TaxInvNo` | nvarchar | 100 | Tax invoice number |
| `FrmBpDate` | datetime |  | Date on which the document arrived from the vendor |
| `GSTTranTyp` | nvarchar | 2 | Goods and services tax transaction type (India) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `ComTrade` | char | 1 | Commission trade flag |
| `UseBilAddr` | char | 1 | Determine tax by the bill-to address? (India) |
| `IssReason` | smallint |  | Reason for issuing the memo |
| `ComTradeRt` | char | 1 | Commission trade return? |
| `SplitPmnt` | char | 1 | Split payment? |
| `SOIWizId` | int |  | Declaration wizard number |
| `SelfPosted` | char | 1 | Self-invoice created? |
| `EnBnkAcct` | ntext |  | Encrypted form of the bank account |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `SAPPassprt` | ntext |  | Technical tracing data (SAP Passport) |
| `EWBGenType` | char | 1 | Electronic waybill generation type (India) |
| `CtActTax` | numeric | 19,6 | Tax calculated by the recipient |
| `CtActTaxFC` | numeric | 19,6 | Tax calculated by the recipient (foreign currency) |
| `CtActTaxSC` | numeric | 19,6 | Tax calculated by the recipient (system currency) |
| `EDocType` | char |  | Electronic document type |
| `QRCodeSrc` | ntext |  | Source text of the QR code |
| `AggregDoc` | char |  | Aggregated document? |
| `DataVers` | int |  | Data version (technical) |
| `QRCodeSPGn` | ntext |  | Text of the payment QR code |
| `FCEPmnMean` | char |  | Payment means of the electronic credit invoice (Argentina) |
| `NotRel4MI` | char |  | Exclude from the monthly invoice? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## DLN1

Delivery: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |
| `VendorNum` | nvarchar | 50 | Manufacturer catalog number |
| `TaxStatus` | char | 1 | Taxable? (Y: Yes, N: No) |
| `Flags` | int |  | Document flags (technical) |
| `OpenCreQty` | numeric | 19,6 | Quantity open for a credit memo |
| `UseBaseUn` | char | 1 | Inventory unit of measure used? (Y: Yes, N: No) |
| `OpenSumSys` | numeric | 19,6 | Open amount (system currency) |
| `InvntSttus` | char | 1 | Warehouse status of the line (O: Open, C: Closed) |
| `Height1` | numeric | 19,6 | Height 1 |
| `Hght1Unit` | smallint |  | Unit of height 1 |
| `Height2` | numeric | 19,6 | Height 2 |
| `Hght2Unit` | smallint |  | Unit of height 2 |
| `Width1` | numeric | 19,6 | Width 1 |
| `Wdth1Unit` | smallint |  | Unit of width 1 |
| `Width2` | numeric | 19,6 | Width 2 |
| `Wdth2Unit` | smallint |  | Unit of width 2 |
| `Length1` | numeric | 19,6 | Length 1 |
| `Len1Unit` | smallint |  | Unit of length 1 |
| `length2` | numeric | 19,6 | Length 2 |
| `Len2Unit` | smallint |  | Unit of length 2 |
| `VolUnit` | smallint |  | Volume unit |
| `Wght1Unit` | smallint |  | Unit of weight 1 |
| `Weight2` | numeric | 19,6 | Weight 2 |
| `Wght2Unit` | smallint |  | Unit of weight 2 |
| `Factor1` | numeric | 19,6 | Quantity factor 1 |
| `Factor2` | numeric | 19,6 | Quantity factor 2 |
| `Factor3` | numeric | 19,6 | Quantity factor 3 |
| `Factor4` | numeric | 19,6 | Quantity factor 4 |
| `PackQty` | numeric | 19,6 | Number of packages |
| `UpdInvntry` | char | 1 | Inventory update type |
| `BaseDocNum` | int |  | Number of the source document |
| `BaseAtCard` | nvarchar | 100 | Business partner reference in the base document |
| `SWW` | nvarchar | 16 | Additional identifier |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `LogInstanc` | int |  | Change log instance number |
| `BlockNum` | nvarchar | 100 | Block number |
| `ImportLog` | nvarchar | 20 | Import entry |
| `DedVatSum` | numeric | 19,6 | Deductible tax amount |
| `DedVatSumF` | numeric | 19,6 | Deductible tax amount (foreign currency) |
| `DedVatSumS` | numeric | 19,6 | Deductible tax amount (system currency) |
| `IsAqcuistn` | char | 1 | Intra-EU acquisition? |
| `DistribSum` | numeric | 19,6 | Freight distributed to the line |
| `DstrbSumFC` | numeric | 19,6 | Freight distributed to the line (foreign currency) |
| `DstrbSumSC` | numeric | 19,6 | Freight distributed to the line (system currency) |
| `GrssProfSC` | numeric | 19,6 | Gross profit of the line (system currency) |
| `GrssProfFC` | numeric | 19,6 | Gross profit of the line (foreign currency) |
| `INMPrice` | numeric | 19,6 | Sales price of the item in the stock ledger |
| `PoTrgNum` | int |  | Number of the purchase order created |
| `PoTrgEntry` | nvarchar | 11 | Internal number of the purchase order created |
| `PoLineNum` | int |  | Line number of the purchase order created |
| `Address` | nvarchar | 254 | Address |
| `TaxType` | char | 1 | Tax type |
| `OrigItem` | nvarchar | 50 | Original item replaced by an alternative |
| `PickOty` | numeric | 19,6 | Picked quantity |
| `TrnsCode` | smallint |  | Shipping type |
| `VatAppld` | numeric | 19,6 | VAT carried to the target document |
| `VatAppldFC` | numeric | 19,6 | VAT carried to the target document (foreign currency) |
| `VatAppldSC` | numeric | 19,6 | VAT carried to the target document (system currency) |
| `BaseQty` | numeric | 19,6 | Quantity in the base document |
| `BaseOpnQty` | numeric | 19,6 | Open quantity in the base document |
| `VatDscntPr` | numeric | 19,6 | VAT discount (%) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `EquVatPer` | numeric | 19,6 | Equalization tax rate (%) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `LineVat` | numeric | 19,6 | Net VAT of the line |
| `LineVatlF` | numeric | 19,6 | Net VAT of the line (foreign currency) |
| `LineVatS` | numeric | 19,6 | Net VAT of the line (system currency) |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `ToStock` | numeric | 19,6 | Part of the correction posted to stock |
| `ToDiff` | numeric | 19,6 | Part of the correction posted to the difference account |
| `ExciseAmt` | numeric | 19,6 | Excise duty amount |
| `TaxPerUnit` | numeric | 19,6 | Tax per unit |
| `TotInclTax` | numeric | 19,6 | Total including tax |
| `StckDstSum` | numeric | 19,6 | Freight distributed to stock |
| `ReleasQtty` | numeric | 19,6 | Quantity released for picking |
| `LineType` | char | 1 | Line type |
| `TranType` | char | 1 | Transaction type |
| `OwnerCode` | int |  | Employee number of the document owner |
| `ConsumeFCT` | char | 1 | Consume the sales forecast? |
| `LstByDsSum` | numeric | 19,6 | Freight distributed in the last purchase |
| `StckINMPr` | numeric | 19,6 | Inventory price in the stock ledger |
| `LstBINMPr` | numeric | 19,6 | Last purchase price in the stock ledger |
| `StckDstFc` | numeric | 19,6 | Freight distributed to stock (foreign currency) |
| `StckDstSc` | numeric | 19,6 | Freight distributed to stock (system currency) |
| `LstByDsFc` | numeric | 19,6 | Freight distributed in the last purchase (foreign currency) |
| `LstByDsSc` | numeric | 19,6 | Freight distributed in the last purchase (system currency) |
| `StockSum` | numeric | 19,6 | Inventory amount of the line |
| `StockSumFc` | numeric | 19,6 | Inventory amount of the line (foreign currency) |
| `StockSumSc` | numeric | 19,6 | Inventory amount of the line (system currency) |
| `StckSumApp` | numeric | 19,6 | Inventory amount carried to the target document |
| `StckAppFc` | numeric | 19,6 | Inventory amount carried to the target document (foreign currency) |
| `StckAppSc` | numeric | 19,6 | Inventory amount carried to the target document (system currency) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code of the line |
| `ShipToDesc` | nvarchar | 254 | Ship-to address of the line |
| `StckAppD` | numeric | 19,6 | Distributed freight carried to the target document |
| `StckAppDFC` | numeric | 19,6 | Distributed freight carried to the target document (foreign currency) |
| `StckAppDSC` | numeric | 19,6 | Distributed freight carried to the target document (system currency) |
| `BasePrice` | char | 1 | Price from which the total is calculated |
| `GTotalFC` | numeric | 19,6 | Line total including tax (foreign currency) |
| `GTotalSC` | numeric | 19,6 | Line total including tax (system currency) |
| `DistribExp` | char | 1 | Distribute freight to this line? |
| `DescOW` | char | 1 | Description changed manually? |
| `DetailsOW` | char | 1 | Details changed manually? |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `VatWoDpm` | numeric | 19,6 | VAT before the down payment is drawn |
| `VatWoDpmFc` | numeric | 19,6 | VAT before the down payment is drawn (foreign currency) |
| `VatWoDpmSc` | numeric | 19,6 | VAT before the down payment is drawn (system currency) |
| `CFOPCode` | nvarchar | 6 | Fiscal operation code (Brazil, CFOP) |
| `CSTCode` | nvarchar | 6 | ICMS tax status code (Brazil) |
| `Usage` | int |  | Usage code (Brazil) |
| `TaxOnly` | char | 1 | Tax-only line? |
| `WtCalced` | char | 1 | Withholding tax calculated? |
| `QtyToShip` | numeric | 19,6 | Quantity to be shipped |
| `OrderedQty` | numeric | 19,6 | Ordered quantity |
| `CiOppLineN` | int |  | Number of the matching line in the correction invoice |
| `ChgAsmBoMW` | char | 1 | Change the warehouse of the assembly components? |
| `TaxDistSum` | numeric | 19,6 | Distributed tax |
| `TaxDistSFC` | numeric | 19,6 | Distributed tax (foreign currency) |
| `TaxDistSSC` | numeric | 19,6 | Distributed tax (system currency) |
| `PostTax` | char | 1 | Post the tax in the price to stock? |
| `Excisable` | char | 1 | Subject to excise duty? (India) |
| `AssblValue` | numeric | 19,6 | Assessable value (India) |
| `RG23APart1` | int |  | RG23A part 1 number (India) |
| `RG23APart2` | int |  | RG23A part 2 number (India) |
| `RG23CPart1` | int |  | RG23C part 1 number (India) |
| `RG23CPart2` | int |  | RG23C part 2 number (India) |
| `CogsOcrCo2` | nvarchar | 8 | Distribution rule of the cost posting (dimension 2) |
| `CogsOcrCo3` | nvarchar | 8 | Distribution rule of the cost posting (dimension 3) |
| `CogsOcrCo4` | nvarchar | 8 | Distribution rule of the cost posting (dimension 4) |
| `CogsOcrCo5` | nvarchar | 8 | Distribution rule of the cost posting (dimension 5) |
| `LnExcised` | char | 1 | Excise duty of the line processed? (India) |
| `LocCode` | int |  | Location code |
| `GPTtlBasPr` | numeric | 19,6 | Total cost used for the gross profit |
| `unitMsr2` | nvarchar | 100 | Sales or purchasing unit when the inventory unit is used |
| `NumPerMsr2` | numeric | 19,6 | Quantity in the unit when the inventory unit is used |
| `SpecPrice` | char | 1 | Source of the price |
| `CSTfIPI` | nvarchar | 2 | IPI tax status code (Brazil) |
| `CSTfPIS` | nvarchar | 2 | PIS tax status code (Brazil) |
| `CSTfCOFINS` | nvarchar | 2 | COFINS tax status code (Brazil) |
| `ExLineNo` | nvarchar | 10 | External line number |
| `isSrvCall` | char | 1 | Created from a service call? (Y: Yes, N: No) |
| `PQTReqQty` | numeric | 19,6 | Quantity requested in the purchase quotation |
| `PQTReqDate` | datetime |  | Date requested in the purchase quotation |
| `PcDocType` | int |  | Type of the purchase confirmation document |
| `PcQuantity` | numeric | 19,6 | Quantity in the purchase confirmation |
| `LinManClsd` | char | 1 | Line closed manually? (Y: Yes, N: No) |
| `VatGrpSrc` | char | 1 | Where the tax group comes from |
| `ActBaseEnt` | int |  | Internal number of the actual base document |
| `ActBaseLn` | int |  | Line number of the actual base document |
| `ActBaseNum` | int |  | Number of the actual base document |
| `OpenRtnQty` | numeric | 19,6 | Quantity open for return |
| `CredOrigin` | char | 1 | Credit origin (Brazil) |
| `Surpluses` | numeric | 19,6 | Surplus quantity |
| `DefBreak` | numeric | 19,6 | Defective and broken quantity |
| `Shortages` | numeric | 19,6 | Shortage quantity |
| `UomEntry2` | int |  | Internal number of the unit when the inventory unit is used |
| `UomCode2` | nvarchar | 20 | Unit code when the inventory unit is used |
| `NeedQty` | char | 1 | Take the item quantity into account? |
| `PartRetire` | char | 1 | Is the fixed asset partially retired? |
| `RetireQty` | numeric | 19,6 | Retired quantity |
| `RetireAPC` | numeric | 19,6 | Retired asset cost |
| `RetirAPCFC` | numeric | 19,6 | Retired asset cost (foreign currency) |
| `RetirAPCSC` | numeric | 19,6 | Retired asset cost (system currency) |
| `EnSetCost` | char | 1 | Can the return cost be entered manually? |
| `RetCost` | numeric | 19,6 | Cost to be used in the return |
| `Incoterms` | int |  | Terms of delivery (Incoterms) |
| `TransMod` | int |  | Mode of transport |
| `DistribIS` | char | 1 | Distribute the Intrastat charge? (EU) |
| `ISDistrb` | numeric | 19,6 | Distributed Intrastat charge (EU) |
| `ISDistrbFC` | numeric | 19,6 | Distributed Intrastat charge (EU) (foreign currency) |
| `ISDistrbSC` | numeric | 19,6 | Distributed Intrastat charge (EU) (system currency) |
| `IsByPrdct` | char | 1 | By-product? (Y: Yes, N: No) |
| `ItemType` | int |  | Type of the record on the line (item or resource) |
| `PriceEdit` | char | 1 | Price changed manually? (Y: Yes, N: No) |
| `PrntLnNum` | int |  | Number of the parent line |
| `LinePoPrss` | char | 1 | Create a purchase order for the line? |
| `FreeChrgBP` | char | 1 | Free-of-charge line? |
| `TaxRelev` | char | 1 | Include the line in the tax report? |
| `LegalText` | nvarchar | 254 | Legal text |
| `ThirdParty` | char | 1 | Third-party goods? |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `InvQtyOnly` | char | 1 | Only the inventory unit quantity changed? |
| `UnencReasn` | int |  | ICMS exemption reason (Brazil) |
| `ShipFromCo` | nvarchar | 50 | Ship-from address code |
| `ShipFromDe` | nvarchar | 254 | Ship-from address |
| `FisrtBin` | nvarchar | 228 | First bin location |
| `AllocBinC` | nvarchar | 11 | Number of bin locations allocated |
| `ExpType` | nvarchar | 4 | Expense type |
| `ExpUUID` | nvarchar | 50 | Unique ID of the expense document |
| `ExpOpType` | char | 1 | Expense operation type |
| `DIOTNat` | nvarchar | 3 | DIOT nationality (Mexico) |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `GPBefDisc` | numeric | 19,6 | Price including VAT before discount |
| `ReturnRsn` | smallint |  | Return reason |
| `ReturnAct` | smallint |  | Action to take on the return |
| `StgSeqNum` | int |  | Order of the production stage |
| `StgEntry` | int |  | Internal number of the production stage |
| `StgDesc` | nvarchar | 100 | Description of the production stage |
| `ItmTaxType` | nvarchar | 2 | Tax class of the item (India) |
| `SacEntry` | int |  | Internal number of the service accounting code (India) |
| `NCMCode` | int |  | Goods classification code (Brazil, NCM) |
| `HsnEntry` | int |  | Internal number of the goods classification code (India) |
| `OriBAbsEnt` | int |  | Internal number of the original base document |
| `OriBLinNum` | int |  | Line number of the original base document |
| `OriBDocTyp` | int |  | Object type of the original base document |
| `IsPrscGood` | char | 1 | Prescribed goods? |
| `IsCstmAct` | char | 1 | Does the buyer calculate the tax? |
| `EncryptIV` | nvarchar |  | Encryption initialization vector (technical) |
| `IndEscala` | char |  | Production scale indicator (Brazil) |
| `CNJPMan` | nvarchar |  | Tax number of the manufacturer (Brazil) |
| `ListNum` | smallint |  | Price list number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | ListNum = ListNum |

## DLN2

Delivery: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## DLN3

Delivery: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## DLN4

Delivery: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## DLN5

Delivery: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ODLN`](#odln) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## DLN6

Delivery: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |

## DLN7

Delivery: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |

## DLN8

Delivery: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## DLN9

Delivery: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |

## DLN10

Delivery: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |

## DLN11

Delivery: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## DLN12

Delivery: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |

## DLN19

Delivery: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## DLN21

Delivery: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |

## DLN14

Delivery: components of the assembly BOM

> Filled only for items whose BOM type is assembly.

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Order of the component |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity per parent item |
| `TotalQty` | numeric | 19,6 | Total quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `BaseChildN` | int |  | Order of the component in the base document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODLN`](#odln) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## ORRR

Return request headers

> The list of all fields is in `OINV`; document headers share the same structure.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (234000031) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## RRR1

Return request: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

> The list of all fields is in `INV1`; document lines share the same structure.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |

## RRR2

Return request: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RRR3

Return request: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RRR4

Return request: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## RRR5

Return request: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ORRR`](#orrr) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## RRR6

Return request: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |

## RRR7

Return request: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |

## RRR8

Return request: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## RRR9

Return request: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |

## RRR10

Return request: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |

## RRR11

Return request: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## RRR12

Return request: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |

## RRR19

Return request: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## RRR21

Return request: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORRR`](#orrr) | DocEntry = DocEntry |

## ORDN

Return headers

> This is a stock return and does not change the customer balance. The credit is posted with `ORIN`.

> The list of all fields is in `OINV`; document headers share the same structure.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (16) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## RDN1

Return: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

> The list of all fields is in `INV1`; document lines share the same structure.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |

## RDN2

Return: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RDN3

Return: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RDN4

Return: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## RDN5

Return: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ORDN`](#ordn) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## RDN6

Return: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |

## RDN7

Return: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |

## RDN8

Return: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## RDN9

Return: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |

## RDN10

Return: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |

## RDN11

Return: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## RDN12

Return: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |

## RDN19

Return: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## RDN21

Return: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |

## RDN14

Return: components of the assembly BOM

> Filled only for items whose BOM type is assembly.

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Order of the component |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity per parent item |
| `TotalQty` | numeric | 19,6 | Total quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `BaseChildN` | int |  | Order of the component in the base document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORDN`](#ordn) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## ODPI

A/R down payment invoice headers

> A down payment invoice is not revenue. If it is included in a sales report, the sale is counted twice together with the final invoice.

> The list of all fields is in `OINV`; document headers share the same structure.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (203) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## DPI1

A/R down payment invoice: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

> The list of all fields is in `INV1`; document lines share the same structure.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |

## DPI2

A/R down payment invoice: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## DPI3

A/R down payment invoice: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## DPI4

A/R down payment invoice: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## DPI5

A/R down payment invoice: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ODPI`](#odpi) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## DPI6

A/R down payment invoice: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |

## DPI7

A/R down payment invoice: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |

## DPI8

A/R down payment invoice: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## DPI9

A/R down payment invoice: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |

## DPI10

A/R down payment invoice: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |

## DPI11

A/R down payment invoice: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## DPI12

A/R down payment invoice: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |

## DPI19

A/R down payment invoice: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## DPI21

A/R down payment invoice: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |

## DPI13

A/R down payment invoice: freight as distributed to the lines (with tax and payment data)

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## DPI25

A/R down payment invoice: taxable amount and tax total per tax group

> Can be used for the VAT breakdown of the document without summing the lines. It may be empty in older versions.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `Currency` | nvarchar | 3 | Currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `BaseAmnt` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseAmntFC` | numeric | 19,6 | Taxable amount (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `Type` | int |  | Line type |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODPI`](#odpi) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## OINV

A/R invoice headers

> For invoice lists and revenue, use the filter `CANCELED = 'N'`; this leaves out both canceled (Y) and cancellation (C) documents.

> `DocTotal` includes VAT. For sales excluding VAT, subtract the document discount from the total of `INV1.LineTotal`.

> Balance due: `DocTotal - PaidToDate`. For invoices with installments, the due date and remaining amount are in `INV6`.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (13) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `GrosProfFC` | numeric | 19,6 | Gross profit (foreign currency) |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `ImportEnt` | int |  | Import file number |
| `CreateTran` | char | 1 | Create a journal entry? |
| `SummryType` | char | 1 | Summary method in printing (N: No summary, I: By item, D: By document) |
| `UpdCardBal` | char | 1 | Which business partner balance is updated (N: None, O: Orders, D: Deliveries) |
| `Instance` | smallint |  | Instance number (for year transfer) |
| `Flags` | int |  | Document flags (technical) |
| `InvntDirec` | char | 1 | Inventory direction (X: Issue, E: Receipt) |
| `ShowSCN` | char | 1 | Show the business partner catalog number? |
| `FatherCard` | nvarchar | 15 | Consolidating business partner of the document |
| `DiscSumSy` | numeric | 19,6 | Document discount amount (system currency) |
| `FatherType` | char | 1 | Consolidation type (P: Payment, D: Delivery) |
| `GrosProfSy` | numeric | 19,6 | Gross profit (system currency) |
| `IsICT` | char | 1 | Invoice and payment posted together (retail sale)? |
| `Volume` | numeric | 19,6 | Total volume |
| `VolUnit` | smallint |  | Volume unit |
| `Weight` | numeric | 19,6 | Total weight |
| `WeightUnit` | smallint |  | Weight unit |
| `Filler` | nvarchar | 8 | Source warehouse (in transfer documents) |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `StampNum` | nvarchar | 16 | Stamp number |
| `isCrin` | char | 1 | Correction invoice? |
| `selfInv` | char | 1 | Invoice issued by the buyer (self-invoice)? |
| `VatPaid` | numeric | 19,6 | VAT paid to date |
| `VatPaidFC` | numeric | 19,6 | VAT paid to date (foreign currency) |
| `VatPaidSys` | numeric | 19,6 | VAT paid to date (system currency) |
| `TotalExpSC` | numeric | 19,6 | Freight total (system currency) |
| `DunnLevel` | int |  | Dunning level |
| `LogInstanc` | int |  | Change log instance number |
| `Exported` | char | 1 | Exported? |
| `StationID` | int |  | Number of the computer on which the document was entered |
| `NetProc` | char | 1 | Net procedure? |
| `AqcsTax` | numeric | 19,6 | EU acquisition tax |
| `AqcsTaxFC` | numeric | 19,6 | EU acquisition tax (foreign currency) |
| `AqcsTaxSC` | numeric | 19,6 | EU acquisition tax (system currency) |
| `CashDiscPr` | numeric | 19,6 | Cash discount (%) |
| `CashDiscnt` | numeric | 19,6 | Cash discount amount |
| `CashDiscFC` | numeric | 19,6 | Cash discount amount (foreign currency) |
| `CashDiscSC` | numeric | 19,6 | Cash discount amount (system currency) |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `WTSumSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `RoundDifFC` | numeric | 19,6 | Rounding difference (foreign currency) |
| `RoundDifSy` | numeric | 19,6 | Rounding difference (system currency) |
| `CheckDigit` | char | 1 | Check digit |
| `Form1099` | int |  | 1099 form code (USA) |
| `Box1099` | nvarchar | 20 | 1099 box number (USA) |
| `submitted` | char | 1 | Sent? |
| `PoPrss` | char | 1 | Purchase order process started? |
| `RevisionPo` | char | 1 | Split the purchase order? |
| `Segment` | smallint |  | Number segment |
| `Pick` | char | 1 | Included in a pick list? |
| `BlockDunn` | char | 1 | Block dunning letters? (Y: Yes, N: No) |
| `PayBlock` | char | 1 | Payment blocked? (Y: Yes, N: No) |
| `PayBlckRef` | int |  | Internal number of the payment block reason |
| `MaxDscn` | char | 1 | Maximum discount given? |
| `Reserve` | char | 1 | Reserve document? |
| `Max1099` | numeric | 19,6 | Maximum 1099 amount (USA) |
| `CntrlBnk` | nvarchar | 15 | Central bank indicator |
| `PickRmrk` | nvarchar | 254 | Picking remarks |
| `ISRCodLine` | nvarchar | 53 | Payment slip (ISR) code line (Switzerland) |
| `ExpAppl` | numeric | 19,6 | Freight carried to the target document |
| `ExpApplFC` | numeric | 19,6 | Freight carried to the target document (foreign currency) |
| `ExpApplSC` | numeric | 19,6 | Freight carried to the target document (system currency) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `LetterNum` | nvarchar | 20 | Number of the tax exemption letter |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `WTAppliedF` | numeric | 19,6 | Applied withholding tax (foreign currency) |
| `BoeReserev` | char | 1 | Reserved for a bill of exchange? |
| `AgentCode` | nvarchar | 32 | Agent code |
| `WTAppliedS` | numeric | 19,6 | Applied withholding tax (system currency) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `VATFirst` | char | 1 | VAT charged in the first installment? |
| `NnSbAmnt` | numeric | 19,6 | Amount not subject to withholding tax |
| `NnSbAmntSC` | numeric | 19,6 | Amount not subject to withholding tax (system currency) |
| `NbSbAmntFC` | numeric | 19,6 | Amount not subject to withholding tax (foreign currency) |
| `ExepAmnt` | numeric | 19,6 | Amount exempt from withholding tax |
| `ExepAmntSC` | numeric | 19,6 | Amount exempt from withholding tax (system currency) |
| `ExepAmntFC` | numeric | 19,6 | Amount exempt from withholding tax (foreign currency) |
| `VatDate` | datetime |  | VAT date |
| `CorrExt` | nvarchar | 25 | Number of the corrected external document |
| `CorrInv` | int |  | Internal number of the corrected document |
| `NCorrInv` | int |  | Next correction document |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `BaseAmnt` | numeric | 19,6 | Withholding tax base amount |
| `BaseAmntSC` | numeric | 19,6 | Withholding tax base amount (system currency) |
| `BaseAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `TxInvRptNo` | nvarchar | 10 | Tax invoice report number |
| `TxInvRptDt` | datetime |  | Tax invoice report date |
| `KVVATCode` | ntext |  | VAT code of the tax invoice report |
| `WTDetails` | nvarchar | 100 | Withholding tax details |
| `SumAbsId` | int |  | Internal number of the VAT summary report |
| `SumRptDate` | datetime |  | Date of the VAT summary report |
| `ManualNum` | nvarchar | 20 | Manually entered number |
| `UseShpdGd` | char | 1 | Use the shipped goods account? |
| `BaseVtAt` | numeric | 19,6 | VAT in the withholding tax base |
| `BaseVtAtSC` | numeric | 19,6 | VAT in the withholding tax base (system currency) |
| `BaseVtAtFC` | numeric | 19,6 | VAT in the withholding tax base (foreign currency) |
| `NnSbVAt` | numeric | 19,6 | VAT amount not subject to withholding tax |
| `NnSbVAtSC` | numeric | 19,6 | VAT amount not subject to withholding tax (system currency) |
| `NbSbVAtFC` | numeric | 19,6 | VAT amount not subject to withholding tax (foreign currency) |
| `ExptVAt` | numeric | 19,6 | VAT amount exempt from withholding tax |
| `ExptVAtSC` | numeric | 19,6 | VAT amount exempt from withholding tax (system currency) |
| `ExptVAtFC` | numeric | 19,6 | VAT amount exempt from withholding tax (foreign currency) |
| `LYPmtAt` | numeric | 19,6 | Payments of the previous year |
| `LYPmtAtSC` | numeric | 19,6 | Payments of the previous year (system currency) |
| `LYPmtAtFC` | numeric | 19,6 | Payments of the previous year (foreign currency) |
| `DpmStatus` | char | 1 | Status of the down payment invoice |
| `DpmAmntSC` | numeric | 19,6 | Down payment amount (system currency) |
| `DpmAmntFC` | numeric | 19,6 | Down payment amount (foreign currency) |
| `DpmDrawn` | char | 1 | Drawn from the down payment? |
| `PaidSum` | numeric | 19,6 | Total paid |
| `PaidSumFc` | numeric | 19,6 | Total paid (foreign currency) |
| `PaidSumSc` | numeric | 19,6 | Total paid (system currency) |
| `DpmApplFc` | numeric | 19,6 | Down payment applied to the document (foreign currency) |
| `DpmApplSc` | numeric | 19,6 | Down payment applied to the document (system currency) |
| `LPgFolioN` | int |  | Folio number of the last page of the document |
| `Header` | ntext |  | Opening text of the document |
| `Footer` | ntext |  | Closing text of the document |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `BPChCode` | nvarchar | 15 | Channel business partner code |
| `BPChCntc` | int |  | Contact person of the channel business partner |
| `IsPaytoBnk` | char | 1 | Payable to the bank? |
| `BnkCntry` | nvarchar | 3 | Country of the bank to be paid |
| `BankCode` | nvarchar | 30 | Code of the bank to be paid |
| `BnkAccount` | nvarchar | 50 | Bank account to be paid |
| `BnkBranch` | nvarchar | 50 | Branch of the bank to be paid |
| `TrackNo` | nvarchar | 30 | Shipment tracking number |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `BPNameOW` | char | 1 | Business partner name changed manually? |
| `BillToOW` | char | 1 | Bill-to address changed manually? |
| `ShipToOW` | char | 1 | Ship-to address changed manually? |
| `RetInvoice` | char | 1 | Return invoice? |
| `ClsDate` | datetime |  | Closing date of the document |
| `MInvNum` | int |  | Monthly invoice number |
| `MInvDate` | datetime |  | Monthly invoice date |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `Model` | nvarchar | 6 | Fiscal document model (Brazil) |
| `TaxOnExp` | numeric | 19,6 | Tax on freight |
| `TaxOnExpFc` | numeric | 19,6 | Tax on freight (foreign currency) |
| `TaxOnExpSc` | numeric | 19,6 | Tax on freight (system currency) |
| `TaxOnExAp` | numeric | 19,6 | Tax on the freight carried over |
| `TaxOnExApF` | numeric | 19,6 | Tax on the freight carried over (foreign currency) |
| `TaxOnExApS` | numeric | 19,6 | Tax on the freight carried over (system currency) |
| `LastPmnTyp` | char | 1 | Type of the last payment |
| `LndCstNum` | int |  | Landed costs number |
| `UseCorrVat` | char | 1 | Use the correction tax group? |
| `BlkCredMmo` | char | 1 | Block the target credit memo? |
| `OpenForLaC` | char | 1 | Open for landed cost distribution? |
| `Excised` | char | 1 | Excise duty processed? (India) |
| `ExcRefDate` | datetime |  | Excise duty reference date (India) |
| `ExcRmvTime` | nvarchar | 8 | Excise duty removal time (India) |
| `SrvGpPrcnt` | numeric | 19,6 | Gross profit percentage of the service document (%) |
| `DepositNum` | int |  | Deposit number |
| `CertNum` | nvarchar | 31 | Certificate number |
| `DutyStatus` | char | 1 | Duty status (with or without payment) |
| `AutoCrtFlw` | char | 1 | Create the follow-up document automatically? |
| `FlwRefDate` | datetime |  | Reference date of the follow-up document |
| `FlwRefNum` | nvarchar | 100 | Reference number of the follow-up document |
| `VatJENum` | int |  | Internal number of the VAT journal entry |
| `DpmVat` | numeric | 19,6 | VAT of the down payment |
| `DpmVatFc` | numeric | 19,6 | VAT of the down payment (foreign currency) |
| `DpmVatSc` | numeric | 19,6 | VAT of the down payment (system currency) |
| `DpmAppVat` | numeric | 19,6 | VAT of the applied down payment |
| `DpmAppVatF` | numeric | 19,6 | VAT of the applied down payment (foreign currency) |
| `DpmAppVatS` | numeric | 19,6 | VAT of the applied down payment (system currency) |
| `InsurOp347` | char | 1 | 347 report insurance operation (Spain) |
| `IgnRelDoc` | char | 1 | Ignore related documents in archiving? |
| `BuildDesc` | nvarchar | 50 | Program build that created the record |
| `ResidenNum` | char | 1 | Residence number |
| `Checker` | int |  | Checked by |
| `Payee` | int |  | Payee |
| `CopyNumber` | int |  | Number of copies printed |
| `SSIExmpt` | char | 1 | Exempt from SSI reporting? |
| `PQTGrpSer` | int |  | Series of the purchase quotation group |
| `PQTGrpNum` | int |  | Number of the purchase quotation group |
| `PQTGrpHW` | char | 1 | Purchase quotation group assigned manually? |
| `ReopOriDoc` | char | 1 | Should the return reopen the source order? |
| `ReopManCls` | char | 1 | Reopen manually closed orders? |
| `DocManClsd` | char | 1 | Document closed manually? (Y: Yes, N: No) |
| `ClosingOpt` | smallint |  | Date option used for the closing entry |
| `SpecDate` | datetime |  | Closing date given by the user |
| `Ordered` | char | 1 | Included in a payment order? (Y: Yes, N: No) |
| `NTSApprov` | char | 1 | Approved by the tax authority? (South Korea) |
| `NTSWebSite` | smallint |  | e-tax website (South Korea) |
| `NTSeTaxNo` | nvarchar | 50 | e-tax number (South Korea) |
| `NTSApprNo` | nvarchar | 50 | Tax authority approval number (South Korea) |
| `PayDuMonth` | char | 1 | Due date start (such as E: End of month, H: Mid-month) |
| `ExtraMonth` | smallint |  | Months added to the due date |
| `ExtraDays` | smallint |  | Days added to the due date |
| `CdcOffset` | smallint |  | Cash discount day offset |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar | 50 | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `EDocGenTyp` | char | 1 | Electronic document generation type |
| `ESeries` | smallint |  | Electronic series |
| `EDocExpFrm` | int |  | Electronic document file format |
| `OnlineQuo` | char | 1 | Create an online quotation? |
| `POSEqNum` | nvarchar | 20 | Cash register device number |
| `POSManufSN` | nvarchar | 20 | Manufacturer serial number of the cash register |
| `POSCashN` | int |  | Cashier number |
| `EDocCntnt` | ntext |  | Content of the electronic document |
| `EDocProces` | char | 1 | Electronic document processing status |
| `EDocErrCod` | nvarchar | 50 | Electronic document error code |
| `EDocErrMsg` | ntext |  | Electronic document error message |
| `EDocCancel` | char | 1 | Electronic document cancellation status |
| `EDocTest` | char | 1 | Test electronic document? |
| `EDocPrefix` | nvarchar | 10 | Electronic document prefix |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `DpmAsDscnt` | char | 1 | Down payment drawn as a discount? |
| `Attachment` | ntext |  | Attachment path |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `GTSRlvnt` | char | 1 | Include in the Golden Tax System? (China) |
| `BaseDisc` | numeric | 19,6 | Document discount amount in the tax base |
| `BaseDiscSc` | numeric | 19,6 | Document discount amount in the tax base (system currency) |
| `BaseDiscFc` | numeric | 19,6 | Document discount amount in the tax base (foreign currency) |
| `BaseDiscPr` | numeric | 19,6 | Tax base discount rate (%) |
| `SrvTaxRule` | char | 1 | Apply the service tax rule? (India) |
| `AnnInvDecR` | int |  | Annual invoice declaration reference |
| `Supplier` | nvarchar | 15 | Person who issued the goods |
| `Releaser` | int |  | Person who approved the goods issue |
| `Receiver` | int |  | Person who received the goods |
| `ToWhsCode` | nvarchar | 8 | Target warehouse (in transfer documents) |
| `AssetDate` | datetime |  | Fixed asset value date |
| `Requester` | nvarchar | 25 | Requesting user or employee |
| `ReqName` | nvarchar | 155 | Name of the requester |
| `Branch` | smallint |  | Branch of the requester |
| `Department` | smallint |  | Department of the requester |
| `Email` | nvarchar | 100 | Email of the requester |
| `Notify` | char | 1 | Notify the requester? |
| `ReqType` | int |  | Requester type (12: User, 171: Employee) |
| `OriginType` | char | 1 | Origin of the document |
| `IsReuseNum` | char | 1 | Document number reused? |
| `IsReuseNFN` | char | 1 | Nota fiscal number reused? (Brazil) |
| `DocDlvry` | char | 1 | Sending status of the document |
| `PaidDpm` | numeric | 19,6 | Amount paid with down payments |
| `PaidDpmF` | numeric | 19,6 | Amount paid with down payments (foreign currency) |
| `PaidDpmS` | numeric | 19,6 | Amount paid with down payments (system currency) |
| `EnvTypeNFe` | int |  | Electronic invoice environment (Brazil) |
| `IsAlt` | char | 1 | Amendment document? |
| `AltBaseTyp` | int |  | Type of the amended document |
| `AltBaseEnt` | int |  | Internal number of the amended document |
| `AuthCode` | nvarchar | 250 | Authorization code |
| `StDlvDate` | datetime |  | Shipment start date |
| `StDlvTime` | int |  | Shipment start time |
| `EndDlvDate` | datetime |  | Shipment end date |
| `EndDlvTime` | int |  | Shipment end time |
| `VclPlate` | nvarchar | 20 | Vehicle license plate |
| `ElCoStatus` | nvarchar | 10 | Electronic communication status |
| `AtDocType` | nvarchar | 2 | Tax authority document type (Portugal) |
| `ElCoMsg` | nvarchar | 254 | Electronic communication message |
| `PrintSEPA` | char | 1 | Print the SEPA direct debit notice? |
| `FreeChrg` | numeric | 19,6 | Amount given free of charge |
| `FreeChrgFC` | numeric | 19,6 | Amount given free of charge (foreign currency) |
| `FreeChrgSC` | numeric | 19,6 | Amount given free of charge (system currency) |
| `NfeValue` | numeric | 19,6 | Electronic invoice amount (Brazil) |
| `FiscDocNum` | nvarchar | 100 | Fiscal document number |
| `RelatedTyp` | int |  | Object type of the related document |
| `RelatedEnt` | int |  | Internal number of the related document |
| `CCDEntry` | int |  | Internal number of the customs declaration |
| `NfePrntFo` | int |  | Electronic invoice print format (Brazil) |
| `ZrdAbs` | int |  | Number of the daily cash register summary |
| `POSRcptNo` | int |  | Cash register receipt number |
| `FoCTax` | numeric | 19,6 | Tax on the free delivery |
| `FoCTaxFC` | numeric | 19,6 | Tax on the free delivery (foreign currency) |
| `FoCTaxSC` | numeric | 19,6 | Tax on the free delivery (system currency) |
| `TpCusPres` | int |  | How the end consumer is present at the sale (Brazil) |
| `ExcDocDate` | datetime |  | Excise duty document date |
| `FoCFrght` | numeric | 19,6 | Freight of the free delivery |
| `FoCFrghtFC` | numeric | 19,6 | Freight of the free delivery (foreign currency) |
| `FoCFrghtSC` | numeric | 19,6 | Freight of the free delivery (system currency) |
| `InterimTyp` | smallint |  | Interim account type |
| `PTICode` | nvarchar | 5 | Point of issue code of the document (Argentina) |
| `Letter` | char | 1 | Folio letter (Argentina) |
| `FolNumFrom` | int |  | First folio number |
| `FolNumTo` | int |  | Last folio number |
| `FolSeries` | int |  | Folio series |
| `SplitTax` | numeric | 19,6 | Split payment tax |
| `SplitTaxFC` | numeric | 19,6 | Split payment tax (foreign currency) |
| `SplitTaxSC` | numeric | 19,6 | Split payment tax (system currency) |
| `ToBinCode` | nvarchar | 228 | Target bin location |
| `PriceMode` | char | 1 | Price type (net or gross) |
| `PoDropPrss` | char | 1 | Create a drop-ship purchase order? |
| `PermitNo` | nvarchar | 20 | Permit number |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `DocTaxID` | nvarchar | 32 | Tax number on the document |
| `DateReport` | datetime |  | Reporting date |
| `RepSection` | nvarchar | 3 | Tax return section |
| `ExclTaxRep` | char | 1 | Excluded from the control statement? |
| `PosCashReg` | int |  | Cash register registration number |
| `DmpTransID` | nvarchar | 20 | Internal number of the down payment journal entry |
| `ECommerBP` | nvarchar | 15 | E-commerce operator business partner |
| `EComerGSTN` | nvarchar | 15 | Tax number of the e-commerce operator (India) |
| `Revision` | char | 1 | Revised document? |
| `RevRefNo` | nvarchar | 100 | Reference number of the original document |
| `RevRefDate` | datetime |  | Reference date of the original document |
| `RevCreRefN` | nvarchar | 100 | Reference number of the original memo |
| `RevCreRefD` | datetime |  | Reference date of the original memo |
| `TaxInvNo` | nvarchar | 100 | Tax invoice number |
| `FrmBpDate` | datetime |  | Date on which the document arrived from the vendor |
| `GSTTranTyp` | nvarchar | 2 | Goods and services tax transaction type (India) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `ComTrade` | char | 1 | Commission trade flag |
| `UseBilAddr` | char | 1 | Determine tax by the bill-to address? (India) |
| `IssReason` | smallint |  | Reason for issuing the memo |
| `ComTradeRt` | char | 1 | Commission trade return? |
| `SplitPmnt` | char | 1 | Split payment? |
| `SOIWizId` | int |  | Declaration wizard number |
| `SelfPosted` | char | 1 | Self-invoice created? |
| `EnBnkAcct` | ntext |  | Encrypted form of the bank account |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `SAPPassprt` | ntext |  | Technical tracing data (SAP Passport) |
| `EWBGenType` | char | 1 | Electronic waybill generation type (India) |
| `CtActTax` | numeric | 19,6 | Tax calculated by the recipient |
| `CtActTaxFC` | numeric | 19,6 | Tax calculated by the recipient (foreign currency) |
| `CtActTaxSC` | numeric | 19,6 | Tax calculated by the recipient (system currency) |
| `EDocType` | char |  | Electronic document type |
| `QRCodeSrc` | ntext |  | Source text of the QR code |
| `AggregDoc` | char |  | Aggregated document? |
| `DataVers` | int |  | Data version (technical) |
| `QRCodeSPGn` | ntext |  | Text of the payment QR code |
| `FCEPmnMean` | char |  | Payment means of the electronic credit invoice (Argentina) |
| `NotRel4MI` | char |  | Exclude from the monthly invoice? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## INV1

A/R invoice: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |
| `VendorNum` | nvarchar | 50 | Manufacturer catalog number |
| `TaxStatus` | char | 1 | Taxable? (Y: Yes, N: No) |
| `Flags` | int |  | Document flags (technical) |
| `OpenCreQty` | numeric | 19,6 | Quantity open for a credit memo |
| `UseBaseUn` | char | 1 | Inventory unit of measure used? (Y: Yes, N: No) |
| `OpenSumSys` | numeric | 19,6 | Open amount (system currency) |
| `InvntSttus` | char | 1 | Warehouse status of the line (O: Open, C: Closed) |
| `Height1` | numeric | 19,6 | Height 1 |
| `Hght1Unit` | smallint |  | Unit of height 1 |
| `Height2` | numeric | 19,6 | Height 2 |
| `Hght2Unit` | smallint |  | Unit of height 2 |
| `Width1` | numeric | 19,6 | Width 1 |
| `Wdth1Unit` | smallint |  | Unit of width 1 |
| `Width2` | numeric | 19,6 | Width 2 |
| `Wdth2Unit` | smallint |  | Unit of width 2 |
| `Length1` | numeric | 19,6 | Length 1 |
| `Len1Unit` | smallint |  | Unit of length 1 |
| `length2` | numeric | 19,6 | Length 2 |
| `Len2Unit` | smallint |  | Unit of length 2 |
| `VolUnit` | smallint |  | Volume unit |
| `Wght1Unit` | smallint |  | Unit of weight 1 |
| `Weight2` | numeric | 19,6 | Weight 2 |
| `Wght2Unit` | smallint |  | Unit of weight 2 |
| `Factor1` | numeric | 19,6 | Quantity factor 1 |
| `Factor2` | numeric | 19,6 | Quantity factor 2 |
| `Factor3` | numeric | 19,6 | Quantity factor 3 |
| `Factor4` | numeric | 19,6 | Quantity factor 4 |
| `PackQty` | numeric | 19,6 | Number of packages |
| `UpdInvntry` | char | 1 | Inventory update type |
| `BaseDocNum` | int |  | Number of the source document |
| `BaseAtCard` | nvarchar | 100 | Business partner reference in the base document |
| `SWW` | nvarchar | 16 | Additional identifier |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `LogInstanc` | int |  | Change log instance number |
| `BlockNum` | nvarchar | 100 | Block number |
| `ImportLog` | nvarchar | 20 | Import entry |
| `DedVatSum` | numeric | 19,6 | Deductible tax amount |
| `DedVatSumF` | numeric | 19,6 | Deductible tax amount (foreign currency) |
| `DedVatSumS` | numeric | 19,6 | Deductible tax amount (system currency) |
| `IsAqcuistn` | char | 1 | Intra-EU acquisition? |
| `DistribSum` | numeric | 19,6 | Freight distributed to the line |
| `DstrbSumFC` | numeric | 19,6 | Freight distributed to the line (foreign currency) |
| `DstrbSumSC` | numeric | 19,6 | Freight distributed to the line (system currency) |
| `GrssProfSC` | numeric | 19,6 | Gross profit of the line (system currency) |
| `GrssProfFC` | numeric | 19,6 | Gross profit of the line (foreign currency) |
| `INMPrice` | numeric | 19,6 | Sales price of the item in the stock ledger |
| `PoTrgNum` | int |  | Number of the purchase order created |
| `PoTrgEntry` | nvarchar | 11 | Internal number of the purchase order created |
| `PoLineNum` | int |  | Line number of the purchase order created |
| `Address` | nvarchar | 254 | Address |
| `TaxType` | char | 1 | Tax type |
| `OrigItem` | nvarchar | 50 | Original item replaced by an alternative |
| `PickOty` | numeric | 19,6 | Picked quantity |
| `TrnsCode` | smallint |  | Shipping type |
| `VatAppld` | numeric | 19,6 | VAT carried to the target document |
| `VatAppldFC` | numeric | 19,6 | VAT carried to the target document (foreign currency) |
| `VatAppldSC` | numeric | 19,6 | VAT carried to the target document (system currency) |
| `BaseQty` | numeric | 19,6 | Quantity in the base document |
| `BaseOpnQty` | numeric | 19,6 | Open quantity in the base document |
| `VatDscntPr` | numeric | 19,6 | VAT discount (%) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `EquVatPer` | numeric | 19,6 | Equalization tax rate (%) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `LineVat` | numeric | 19,6 | Net VAT of the line |
| `LineVatlF` | numeric | 19,6 | Net VAT of the line (foreign currency) |
| `LineVatS` | numeric | 19,6 | Net VAT of the line (system currency) |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `ToStock` | numeric | 19,6 | Part of the correction posted to stock |
| `ToDiff` | numeric | 19,6 | Part of the correction posted to the difference account |
| `ExciseAmt` | numeric | 19,6 | Excise duty amount |
| `TaxPerUnit` | numeric | 19,6 | Tax per unit |
| `TotInclTax` | numeric | 19,6 | Total including tax |
| `StckDstSum` | numeric | 19,6 | Freight distributed to stock |
| `ReleasQtty` | numeric | 19,6 | Quantity released for picking |
| `LineType` | char | 1 | Line type |
| `TranType` | char | 1 | Transaction type |
| `OwnerCode` | int |  | Employee number of the document owner |
| `ConsumeFCT` | char | 1 | Consume the sales forecast? |
| `LstByDsSum` | numeric | 19,6 | Freight distributed in the last purchase |
| `StckINMPr` | numeric | 19,6 | Inventory price in the stock ledger |
| `LstBINMPr` | numeric | 19,6 | Last purchase price in the stock ledger |
| `StckDstFc` | numeric | 19,6 | Freight distributed to stock (foreign currency) |
| `StckDstSc` | numeric | 19,6 | Freight distributed to stock (system currency) |
| `LstByDsFc` | numeric | 19,6 | Freight distributed in the last purchase (foreign currency) |
| `LstByDsSc` | numeric | 19,6 | Freight distributed in the last purchase (system currency) |
| `StockSum` | numeric | 19,6 | Inventory amount of the line |
| `StockSumFc` | numeric | 19,6 | Inventory amount of the line (foreign currency) |
| `StockSumSc` | numeric | 19,6 | Inventory amount of the line (system currency) |
| `StckSumApp` | numeric | 19,6 | Inventory amount carried to the target document |
| `StckAppFc` | numeric | 19,6 | Inventory amount carried to the target document (foreign currency) |
| `StckAppSc` | numeric | 19,6 | Inventory amount carried to the target document (system currency) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code of the line |
| `ShipToDesc` | nvarchar | 254 | Ship-to address of the line |
| `StckAppD` | numeric | 19,6 | Distributed freight carried to the target document |
| `StckAppDFC` | numeric | 19,6 | Distributed freight carried to the target document (foreign currency) |
| `StckAppDSC` | numeric | 19,6 | Distributed freight carried to the target document (system currency) |
| `BasePrice` | char | 1 | Price from which the total is calculated |
| `GTotalFC` | numeric | 19,6 | Line total including tax (foreign currency) |
| `GTotalSC` | numeric | 19,6 | Line total including tax (system currency) |
| `DistribExp` | char | 1 | Distribute freight to this line? |
| `DescOW` | char | 1 | Description changed manually? |
| `DetailsOW` | char | 1 | Details changed manually? |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `VatWoDpm` | numeric | 19,6 | VAT before the down payment is drawn |
| `VatWoDpmFc` | numeric | 19,6 | VAT before the down payment is drawn (foreign currency) |
| `VatWoDpmSc` | numeric | 19,6 | VAT before the down payment is drawn (system currency) |
| `CFOPCode` | nvarchar | 6 | Fiscal operation code (Brazil, CFOP) |
| `CSTCode` | nvarchar | 6 | ICMS tax status code (Brazil) |
| `Usage` | int |  | Usage code (Brazil) |
| `TaxOnly` | char | 1 | Tax-only line? |
| `WtCalced` | char | 1 | Withholding tax calculated? |
| `QtyToShip` | numeric | 19,6 | Quantity to be shipped |
| `OrderedQty` | numeric | 19,6 | Ordered quantity |
| `CiOppLineN` | int |  | Number of the matching line in the correction invoice |
| `ChgAsmBoMW` | char | 1 | Change the warehouse of the assembly components? |
| `TaxDistSum` | numeric | 19,6 | Distributed tax |
| `TaxDistSFC` | numeric | 19,6 | Distributed tax (foreign currency) |
| `TaxDistSSC` | numeric | 19,6 | Distributed tax (system currency) |
| `PostTax` | char | 1 | Post the tax in the price to stock? |
| `Excisable` | char | 1 | Subject to excise duty? (India) |
| `AssblValue` | numeric | 19,6 | Assessable value (India) |
| `RG23APart1` | int |  | RG23A part 1 number (India) |
| `RG23APart2` | int |  | RG23A part 2 number (India) |
| `RG23CPart1` | int |  | RG23C part 1 number (India) |
| `RG23CPart2` | int |  | RG23C part 2 number (India) |
| `CogsOcrCo2` | nvarchar | 8 | Distribution rule of the cost posting (dimension 2) |
| `CogsOcrCo3` | nvarchar | 8 | Distribution rule of the cost posting (dimension 3) |
| `CogsOcrCo4` | nvarchar | 8 | Distribution rule of the cost posting (dimension 4) |
| `CogsOcrCo5` | nvarchar | 8 | Distribution rule of the cost posting (dimension 5) |
| `LnExcised` | char | 1 | Excise duty of the line processed? (India) |
| `LocCode` | int |  | Location code |
| `GPTtlBasPr` | numeric | 19,6 | Total cost used for the gross profit |
| `unitMsr2` | nvarchar | 100 | Sales or purchasing unit when the inventory unit is used |
| `NumPerMsr2` | numeric | 19,6 | Quantity in the unit when the inventory unit is used |
| `SpecPrice` | char | 1 | Source of the price |
| `CSTfIPI` | nvarchar | 2 | IPI tax status code (Brazil) |
| `CSTfPIS` | nvarchar | 2 | PIS tax status code (Brazil) |
| `CSTfCOFINS` | nvarchar | 2 | COFINS tax status code (Brazil) |
| `ExLineNo` | nvarchar | 10 | External line number |
| `isSrvCall` | char | 1 | Created from a service call? (Y: Yes, N: No) |
| `PQTReqQty` | numeric | 19,6 | Quantity requested in the purchase quotation |
| `PQTReqDate` | datetime |  | Date requested in the purchase quotation |
| `PcDocType` | int |  | Type of the purchase confirmation document |
| `PcQuantity` | numeric | 19,6 | Quantity in the purchase confirmation |
| `LinManClsd` | char | 1 | Line closed manually? (Y: Yes, N: No) |
| `VatGrpSrc` | char | 1 | Where the tax group comes from |
| `ActBaseEnt` | int |  | Internal number of the actual base document |
| `ActBaseLn` | int |  | Line number of the actual base document |
| `ActBaseNum` | int |  | Number of the actual base document |
| `OpenRtnQty` | numeric | 19,6 | Quantity open for return |
| `CredOrigin` | char | 1 | Credit origin (Brazil) |
| `Surpluses` | numeric | 19,6 | Surplus quantity |
| `DefBreak` | numeric | 19,6 | Defective and broken quantity |
| `Shortages` | numeric | 19,6 | Shortage quantity |
| `UomEntry2` | int |  | Internal number of the unit when the inventory unit is used |
| `UomCode2` | nvarchar | 20 | Unit code when the inventory unit is used |
| `NeedQty` | char | 1 | Take the item quantity into account? |
| `PartRetire` | char | 1 | Is the fixed asset partially retired? |
| `RetireQty` | numeric | 19,6 | Retired quantity |
| `RetireAPC` | numeric | 19,6 | Retired asset cost |
| `RetirAPCFC` | numeric | 19,6 | Retired asset cost (foreign currency) |
| `RetirAPCSC` | numeric | 19,6 | Retired asset cost (system currency) |
| `EnSetCost` | char | 1 | Can the return cost be entered manually? |
| `RetCost` | numeric | 19,6 | Cost to be used in the return |
| `Incoterms` | int |  | Terms of delivery (Incoterms) |
| `TransMod` | int |  | Mode of transport |
| `DistribIS` | char | 1 | Distribute the Intrastat charge? (EU) |
| `ISDistrb` | numeric | 19,6 | Distributed Intrastat charge (EU) |
| `ISDistrbFC` | numeric | 19,6 | Distributed Intrastat charge (EU) (foreign currency) |
| `ISDistrbSC` | numeric | 19,6 | Distributed Intrastat charge (EU) (system currency) |
| `IsByPrdct` | char | 1 | By-product? (Y: Yes, N: No) |
| `ItemType` | int |  | Type of the record on the line (item or resource) |
| `PriceEdit` | char | 1 | Price changed manually? (Y: Yes, N: No) |
| `PrntLnNum` | int |  | Number of the parent line |
| `LinePoPrss` | char | 1 | Create a purchase order for the line? |
| `FreeChrgBP` | char | 1 | Free-of-charge line? |
| `TaxRelev` | char | 1 | Include the line in the tax report? |
| `LegalText` | nvarchar | 254 | Legal text |
| `ThirdParty` | char | 1 | Third-party goods? |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `InvQtyOnly` | char | 1 | Only the inventory unit quantity changed? |
| `UnencReasn` | int |  | ICMS exemption reason (Brazil) |
| `ShipFromCo` | nvarchar | 50 | Ship-from address code |
| `ShipFromDe` | nvarchar | 254 | Ship-from address |
| `FisrtBin` | nvarchar | 228 | First bin location |
| `AllocBinC` | nvarchar | 11 | Number of bin locations allocated |
| `ExpType` | nvarchar | 4 | Expense type |
| `ExpUUID` | nvarchar | 50 | Unique ID of the expense document |
| `ExpOpType` | char | 1 | Expense operation type |
| `DIOTNat` | nvarchar | 3 | DIOT nationality (Mexico) |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `GPBefDisc` | numeric | 19,6 | Price including VAT before discount |
| `ReturnRsn` | smallint |  | Return reason |
| `ReturnAct` | smallint |  | Action to take on the return |
| `StgSeqNum` | int |  | Order of the production stage |
| `StgEntry` | int |  | Internal number of the production stage |
| `StgDesc` | nvarchar | 100 | Description of the production stage |
| `ItmTaxType` | nvarchar | 2 | Tax class of the item (India) |
| `SacEntry` | int |  | Internal number of the service accounting code (India) |
| `NCMCode` | int |  | Goods classification code (Brazil, NCM) |
| `HsnEntry` | int |  | Internal number of the goods classification code (India) |
| `OriBAbsEnt` | int |  | Internal number of the original base document |
| `OriBLinNum` | int |  | Line number of the original base document |
| `OriBDocTyp` | int |  | Object type of the original base document |
| `IsPrscGood` | char | 1 | Prescribed goods? |
| `IsCstmAct` | char | 1 | Does the buyer calculate the tax? |
| `EncryptIV` | nvarchar |  | Encryption initialization vector (technical) |
| `IndEscala` | char |  | Production scale indicator (Brazil) |
| `CNJPMan` | nvarchar |  | Tax number of the manufacturer (Brazil) |
| `ListNum` | smallint |  | Price list number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | ListNum = ListNum |

## INV2

A/R invoice: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## INV3

A/R invoice: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## INV4

A/R invoice: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## INV5

A/R invoice: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OINV`](#oinv) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## INV6

A/R invoice: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |

## INV7

A/R invoice: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |

## INV8

A/R invoice: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## INV9

A/R invoice: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |

## INV10

A/R invoice: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |

## INV11

A/R invoice: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## INV12

A/R invoice: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |

## INV19

A/R invoice: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## INV21

A/R invoice: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |

## INV13

A/R invoice: freight as distributed to the lines (with tax and payment data)

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## INV14

A/R invoice: components of the assembly BOM

> Filled only for items whose BOM type is assembly.

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Order of the component |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity per parent item |
| `TotalQty` | numeric | 19,6 | Total quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `BaseChildN` | int |  | Order of the component in the base document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## INV15

A/R invoice: tax details of the drawn down payment

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `VatGroup` | nvarchar | 8 | Tax group |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment |
| `BaseNetFc` | numeric | 19,6 | Net amount of the down payment (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT amount of the down payment |
| `VatSumFc` | numeric | 19,6 | VAT amount of the down payment (foreign currency) |
| `ApplNet` | numeric | 19,6 | Applied net amount |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## INV25

A/R invoice: taxable amount and tax total per tax group

> Can be used for the VAT breakdown of the document without summing the lines. It may be empty in older versions.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `Currency` | nvarchar | 3 | Currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `BaseAmnt` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseAmntFC` | numeric | 19,6 | Taxable amount (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `Type` | int |  | Line type |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINV`](#oinv) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## ORIN

A/R credit memo headers

> Returns and credit memos are stored here with positive amounts; subtract them in sales reports.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (14) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 200 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 254 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `GrosProfFC` | numeric | 19,6 | Gross profit (foreign currency) |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `ImportEnt` | int |  | Import file number |
| `CreateTran` | char | 1 | Create a journal entry? |
| `SummryType` | char | 1 | Summary method in printing (N: No summary, I: By item, D: By document) |
| `UpdCardBal` | char | 1 | Which business partner balance is updated (N: None, O: Orders, D: Deliveries) |
| `Instance` | smallint |  | Instance number (for year transfer) |
| `Flags` | int |  | Document flags (technical) |
| `InvntDirec` | char | 1 | Inventory direction (X: Issue, E: Receipt) |
| `ShowSCN` | char | 1 | Show the business partner catalog number? |
| `FatherCard` | nvarchar | 15 | Consolidating business partner of the document |
| `DiscSumSy` | numeric | 19,6 | Document discount amount (system currency) |
| `FatherType` | char | 1 | Consolidation type (P: Payment, D: Delivery) |
| `GrosProfSy` | numeric | 19,6 | Gross profit (system currency) |
| `IsICT` | char | 1 | Invoice and payment posted together (retail sale)? |
| `Volume` | numeric | 19,6 | Total volume |
| `VolUnit` | smallint |  | Volume unit |
| `Weight` | numeric | 19,6 | Total weight |
| `WeightUnit` | smallint |  | Weight unit |
| `Filler` | nvarchar | 8 | Source warehouse (in transfer documents) |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `StampNum` | nvarchar | 16 | Stamp number |
| `isCrin` | char | 1 | Correction invoice? |
| `selfInv` | char | 1 | Invoice issued by the buyer (self-invoice)? |
| `VatPaid` | numeric | 19,6 | VAT paid to date |
| `VatPaidFC` | numeric | 19,6 | VAT paid to date (foreign currency) |
| `VatPaidSys` | numeric | 19,6 | VAT paid to date (system currency) |
| `TotalExpSC` | numeric | 19,6 | Freight total (system currency) |
| `DunnLevel` | int |  | Dunning level |
| `LogInstanc` | int |  | Change log instance number |
| `Exported` | char | 1 | Exported? |
| `StationID` | int |  | Number of the computer on which the document was entered |
| `NetProc` | char | 1 | Net procedure? |
| `AqcsTax` | numeric | 19,6 | EU acquisition tax |
| `AqcsTaxFC` | numeric | 19,6 | EU acquisition tax (foreign currency) |
| `AqcsTaxSC` | numeric | 19,6 | EU acquisition tax (system currency) |
| `CashDiscPr` | numeric | 19,6 | Cash discount (%) |
| `CashDiscnt` | numeric | 19,6 | Cash discount amount |
| `CashDiscFC` | numeric | 19,6 | Cash discount amount (foreign currency) |
| `CashDiscSC` | numeric | 19,6 | Cash discount amount (system currency) |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `WTSumSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `RoundDifFC` | numeric | 19,6 | Rounding difference (foreign currency) |
| `RoundDifSy` | numeric | 19,6 | Rounding difference (system currency) |
| `CheckDigit` | char | 1 | Check digit |
| `Form1099` | int |  | 1099 form code (USA) |
| `Box1099` | nvarchar | 20 | 1099 box number (USA) |
| `submitted` | char | 1 | Sent? |
| `PoPrss` | char | 1 | Purchase order process started? |
| `RevisionPo` | char | 1 | Split the purchase order? |
| `Segment` | smallint |  | Number segment |
| `Pick` | char | 1 | Included in a pick list? |
| `BlockDunn` | char | 1 | Block dunning letters? (Y: Yes, N: No) |
| `PayBlock` | char | 1 | Payment blocked? (Y: Yes, N: No) |
| `PayBlckRef` | int |  | Internal number of the payment block reason |
| `MaxDscn` | char | 1 | Maximum discount given? |
| `Reserve` | char | 1 | Reserve document? |
| `Max1099` | numeric | 19,6 | Maximum 1099 amount (USA) |
| `CntrlBnk` | nvarchar | 15 | Central bank indicator |
| `PickRmrk` | nvarchar | 254 | Picking remarks |
| `ISRCodLine` | nvarchar | 53 | Payment slip (ISR) code line (Switzerland) |
| `ExpAppl` | numeric | 19,6 | Freight carried to the target document |
| `ExpApplFC` | numeric | 19,6 | Freight carried to the target document (foreign currency) |
| `ExpApplSC` | numeric | 19,6 | Freight carried to the target document (system currency) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `LetterNum` | nvarchar | 20 | Number of the tax exemption letter |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `WTAppliedF` | numeric | 19,6 | Applied withholding tax (foreign currency) |
| `BoeReserev` | char | 1 | Reserved for a bill of exchange? |
| `AgentCode` | nvarchar | 32 | Agent code |
| `WTAppliedS` | numeric | 19,6 | Applied withholding tax (system currency) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `VATFirst` | char | 1 | VAT charged in the first installment? |
| `NnSbAmnt` | numeric | 19,6 | Amount not subject to withholding tax |
| `NnSbAmntSC` | numeric | 19,6 | Amount not subject to withholding tax (system currency) |
| `NbSbAmntFC` | numeric | 19,6 | Amount not subject to withholding tax (foreign currency) |
| `ExepAmnt` | numeric | 19,6 | Amount exempt from withholding tax |
| `ExepAmntSC` | numeric | 19,6 | Amount exempt from withholding tax (system currency) |
| `ExepAmntFC` | numeric | 19,6 | Amount exempt from withholding tax (foreign currency) |
| `VatDate` | datetime |  | VAT date |
| `CorrExt` | nvarchar | 25 | Number of the corrected external document |
| `CorrInv` | int |  | Internal number of the corrected document |
| `NCorrInv` | int |  | Next correction document |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `BaseAmnt` | numeric | 19,6 | Withholding tax base amount |
| `BaseAmntSC` | numeric | 19,6 | Withholding tax base amount (system currency) |
| `BaseAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `TxInvRptNo` | nvarchar | 10 | Tax invoice report number |
| `TxInvRptDt` | datetime |  | Tax invoice report date |
| `KVVATCode` | ntext |  | VAT code of the tax invoice report |
| `WTDetails` | nvarchar | 100 | Withholding tax details |
| `SumAbsId` | int |  | Internal number of the VAT summary report |
| `SumRptDate` | datetime |  | Date of the VAT summary report |
| `ManualNum` | nvarchar | 20 | Manually entered number |
| `UseShpdGd` | char | 1 | Use the shipped goods account? |
| `BaseVtAt` | numeric | 19,6 | VAT in the withholding tax base |
| `BaseVtAtSC` | numeric | 19,6 | VAT in the withholding tax base (system currency) |
| `BaseVtAtFC` | numeric | 19,6 | VAT in the withholding tax base (foreign currency) |
| `NnSbVAt` | numeric | 19,6 | VAT amount not subject to withholding tax |
| `NnSbVAtSC` | numeric | 19,6 | VAT amount not subject to withholding tax (system currency) |
| `NbSbVAtFC` | numeric | 19,6 | VAT amount not subject to withholding tax (foreign currency) |
| `ExptVAt` | numeric | 19,6 | VAT amount exempt from withholding tax |
| `ExptVAtSC` | numeric | 19,6 | VAT amount exempt from withholding tax (system currency) |
| `ExptVAtFC` | numeric | 19,6 | VAT amount exempt from withholding tax (foreign currency) |
| `LYPmtAt` | numeric | 19,6 | Payments of the previous year |
| `LYPmtAtSC` | numeric | 19,6 | Payments of the previous year (system currency) |
| `LYPmtAtFC` | numeric | 19,6 | Payments of the previous year (foreign currency) |
| `DpmStatus` | char | 1 | Status of the down payment invoice |
| `DpmAmntSC` | numeric | 19,6 | Down payment amount (system currency) |
| `DpmAmntFC` | numeric | 19,6 | Down payment amount (foreign currency) |
| `DpmDrawn` | char | 1 | Drawn from the down payment? |
| `PaidSum` | numeric | 19,6 | Total paid |
| `PaidSumFc` | numeric | 19,6 | Total paid (foreign currency) |
| `PaidSumSc` | numeric | 19,6 | Total paid (system currency) |
| `DpmApplFc` | numeric | 19,6 | Down payment applied to the document (foreign currency) |
| `DpmApplSc` | numeric | 19,6 | Down payment applied to the document (system currency) |
| `LPgFolioN` | int |  | Folio number of the last page of the document |
| `Header` | ntext |  | Opening text of the document |
| `Footer` | ntext |  | Closing text of the document |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `BPChCode` | nvarchar | 15 | Channel business partner code |
| `BPChCntc` | int |  | Contact person of the channel business partner |
| `IsPaytoBnk` | char | 1 | Payable to the bank? |
| `BnkCntry` | nvarchar | 3 | Country of the bank to be paid |
| `BankCode` | nvarchar | 30 | Code of the bank to be paid |
| `BnkAccount` | nvarchar | 50 | Bank account to be paid |
| `BnkBranch` | nvarchar | 50 | Branch of the bank to be paid |
| `TrackNo` | nvarchar | 30 | Shipment tracking number |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `BPNameOW` | char | 1 | Business partner name changed manually? |
| `BillToOW` | char | 1 | Bill-to address changed manually? |
| `ShipToOW` | char | 1 | Ship-to address changed manually? |
| `RetInvoice` | char | 1 | Return invoice? |
| `ClsDate` | datetime |  | Closing date of the document |
| `MInvNum` | int |  | Monthly invoice number |
| `MInvDate` | datetime |  | Monthly invoice date |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `Model` | nvarchar | 6 | Fiscal document model (Brazil) |
| `TaxOnExp` | numeric | 19,6 | Tax on freight |
| `TaxOnExpFc` | numeric | 19,6 | Tax on freight (foreign currency) |
| `TaxOnExpSc` | numeric | 19,6 | Tax on freight (system currency) |
| `TaxOnExAp` | numeric | 19,6 | Tax on the freight carried over |
| `TaxOnExApF` | numeric | 19,6 | Tax on the freight carried over (foreign currency) |
| `TaxOnExApS` | numeric | 19,6 | Tax on the freight carried over (system currency) |
| `LastPmnTyp` | char | 1 | Type of the last payment |
| `LndCstNum` | int |  | Landed costs number |
| `UseCorrVat` | char | 1 | Use the correction tax group? |
| `BlkCredMmo` | char | 1 | Block the target credit memo? |
| `OpenForLaC` | char | 1 | Open for landed cost distribution? |
| `Excised` | char | 1 | Excise duty processed? (India) |
| `ExcRefDate` | datetime |  | Excise duty reference date (India) |
| `ExcRmvTime` | nvarchar | 8 | Excise duty removal time (India) |
| `SrvGpPrcnt` | numeric | 19,6 | Gross profit percentage of the service document (%) |
| `DepositNum` | int |  | Deposit number |
| `CertNum` | nvarchar | 31 | Certificate number |
| `DutyStatus` | char | 1 | Duty status (with or without payment) |
| `AutoCrtFlw` | char | 1 | Create the follow-up document automatically? |
| `FlwRefDate` | datetime |  | Reference date of the follow-up document |
| `FlwRefNum` | nvarchar | 100 | Reference number of the follow-up document |
| `VatJENum` | int |  | Internal number of the VAT journal entry |
| `DpmVat` | numeric | 19,6 | VAT of the down payment |
| `DpmVatFc` | numeric | 19,6 | VAT of the down payment (foreign currency) |
| `DpmVatSc` | numeric | 19,6 | VAT of the down payment (system currency) |
| `DpmAppVat` | numeric | 19,6 | VAT of the applied down payment |
| `DpmAppVatF` | numeric | 19,6 | VAT of the applied down payment (foreign currency) |
| `DpmAppVatS` | numeric | 19,6 | VAT of the applied down payment (system currency) |
| `InsurOp347` | char | 1 | 347 report insurance operation (Spain) |
| `IgnRelDoc` | char | 1 | Ignore related documents in archiving? |
| `BuildDesc` | nvarchar | 50 | Program build that created the record |
| `ResidenNum` | char | 1 | Residence number |
| `Checker` | int |  | Checked by |
| `Payee` | int |  | Payee |
| `CopyNumber` | int |  | Number of copies printed |
| `SSIExmpt` | char | 1 | Exempt from SSI reporting? |
| `PQTGrpSer` | int |  | Series of the purchase quotation group |
| `PQTGrpNum` | int |  | Number of the purchase quotation group |
| `PQTGrpHW` | char | 1 | Purchase quotation group assigned manually? |
| `ReopOriDoc` | char | 1 | Should the return reopen the source order? |
| `ReopManCls` | char | 1 | Reopen manually closed orders? |
| `DocManClsd` | char | 1 | Document closed manually? (Y: Yes, N: No) |
| `ClosingOpt` | smallint |  | Date option used for the closing entry |
| `SpecDate` | datetime |  | Closing date given by the user |
| `Ordered` | char | 1 | Included in a payment order? (Y: Yes, N: No) |
| `NTSApprov` | char | 1 | Approved by the tax authority? (South Korea) |
| `NTSWebSite` | smallint |  | e-tax website (South Korea) |
| `NTSeTaxNo` | nvarchar | 50 | e-tax number (South Korea) |
| `NTSApprNo` | nvarchar | 50 | Tax authority approval number (South Korea) |
| `PayDuMonth` | char | 1 | Due date start (such as E: End of month, H: Mid-month) |
| `ExtraMonth` | smallint |  | Months added to the due date |
| `ExtraDays` | smallint |  | Days added to the due date |
| `CdcOffset` | smallint |  | Cash discount day offset |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar | 50 | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `EDocGenTyp` | char | 1 | Electronic document generation type |
| `ESeries` | smallint |  | Electronic series |
| `EDocExpFrm` | int |  | Electronic document file format |
| `OnlineQuo` | char | 1 | Create an online quotation? |
| `POSEqNum` | nvarchar | 20 | Cash register device number |
| `POSManufSN` | nvarchar | 20 | Manufacturer serial number of the cash register |
| `POSCashN` | int |  | Cashier number |
| `EDocCntnt` | ntext |  | Content of the electronic document |
| `EDocProces` | char | 1 | Electronic document processing status |
| `EDocErrCod` | nvarchar | 50 | Electronic document error code |
| `EDocErrMsg` | ntext |  | Electronic document error message |
| `EDocCancel` | char | 1 | Electronic document cancellation status |
| `EDocTest` | char | 1 | Test electronic document? |
| `EDocPrefix` | nvarchar | 10 | Electronic document prefix |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `DpmAsDscnt` | char | 1 | Down payment drawn as a discount? |
| `Attachment` | ntext |  | Attachment path |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `GTSRlvnt` | char | 1 | Include in the Golden Tax System? (China) |
| `BaseDisc` | numeric | 19,6 | Document discount amount in the tax base |
| `BaseDiscSc` | numeric | 19,6 | Document discount amount in the tax base (system currency) |
| `BaseDiscFc` | numeric | 19,6 | Document discount amount in the tax base (foreign currency) |
| `BaseDiscPr` | numeric | 19,6 | Tax base discount rate (%) |
| `SrvTaxRule` | char | 1 | Apply the service tax rule? (India) |
| `AnnInvDecR` | int |  | Annual invoice declaration reference |
| `Supplier` | nvarchar | 15 | Person who issued the goods |
| `Releaser` | int |  | Person who approved the goods issue |
| `Receiver` | int |  | Person who received the goods |
| `ToWhsCode` | nvarchar | 8 | Target warehouse (in transfer documents) |
| `AssetDate` | datetime |  | Fixed asset value date |
| `Requester` | nvarchar | 25 | Requesting user or employee |
| `ReqName` | nvarchar | 155 | Name of the requester |
| `Branch` | smallint |  | Branch of the requester |
| `Department` | smallint |  | Department of the requester |
| `Email` | nvarchar | 100 | Email of the requester |
| `Notify` | char | 1 | Notify the requester? |
| `ReqType` | int |  | Requester type (12: User, 171: Employee) |
| `OriginType` | char | 1 | Origin of the document |
| `IsReuseNum` | char | 1 | Document number reused? |
| `IsReuseNFN` | char | 1 | Nota fiscal number reused? (Brazil) |
| `DocDlvry` | char | 1 | Sending status of the document |
| `PaidDpm` | numeric | 19,6 | Amount paid with down payments |
| `PaidDpmF` | numeric | 19,6 | Amount paid with down payments (foreign currency) |
| `PaidDpmS` | numeric | 19,6 | Amount paid with down payments (system currency) |
| `EnvTypeNFe` | int |  | Electronic invoice environment (Brazil) |
| `IsAlt` | char | 1 | Amendment document? |
| `AltBaseTyp` | int |  | Type of the amended document |
| `AltBaseEnt` | int |  | Internal number of the amended document |
| `AuthCode` | nvarchar | 250 | Authorization code |
| `StDlvDate` | datetime |  | Shipment start date |
| `StDlvTime` | int |  | Shipment start time |
| `EndDlvDate` | datetime |  | Shipment end date |
| `EndDlvTime` | int |  | Shipment end time |
| `VclPlate` | nvarchar | 20 | Vehicle license plate |
| `ElCoStatus` | nvarchar | 10 | Electronic communication status |
| `AtDocType` | nvarchar | 2 | Tax authority document type (Portugal) |
| `ElCoMsg` | nvarchar | 254 | Electronic communication message |
| `PrintSEPA` | char | 1 | Print the SEPA direct debit notice? |
| `FreeChrg` | numeric | 19,6 | Amount given free of charge |
| `FreeChrgFC` | numeric | 19,6 | Amount given free of charge (foreign currency) |
| `FreeChrgSC` | numeric | 19,6 | Amount given free of charge (system currency) |
| `NfeValue` | numeric | 19,6 | Electronic invoice amount (Brazil) |
| `FiscDocNum` | nvarchar | 100 | Fiscal document number |
| `RelatedTyp` | int |  | Object type of the related document |
| `RelatedEnt` | int |  | Internal number of the related document |
| `CCDEntry` | int |  | Internal number of the customs declaration |
| `NfePrntFo` | int |  | Electronic invoice print format (Brazil) |
| `ZrdAbs` | int |  | Number of the daily cash register summary |
| `POSRcptNo` | int |  | Cash register receipt number |
| `FoCTax` | numeric | 19,6 | Tax on the free delivery |
| `FoCTaxFC` | numeric | 19,6 | Tax on the free delivery (foreign currency) |
| `FoCTaxSC` | numeric | 19,6 | Tax on the free delivery (system currency) |
| `TpCusPres` | int |  | How the end consumer is present at the sale (Brazil) |
| `ExcDocDate` | datetime |  | Excise duty document date |
| `FoCFrght` | numeric | 19,6 | Freight of the free delivery |
| `FoCFrghtFC` | numeric | 19,6 | Freight of the free delivery (foreign currency) |
| `FoCFrghtSC` | numeric | 19,6 | Freight of the free delivery (system currency) |
| `InterimTyp` | smallint |  | Interim account type |
| `PTICode` | nvarchar | 5 | Point of issue code of the document (Argentina) |
| `Letter` | char | 1 | Folio letter (Argentina) |
| `FolNumFrom` | int |  | First folio number |
| `FolNumTo` | int |  | Last folio number |
| `FolSeries` | int |  | Folio series |
| `SplitTax` | numeric | 19,6 | Split payment tax |
| `SplitTaxFC` | numeric | 19,6 | Split payment tax (foreign currency) |
| `SplitTaxSC` | numeric | 19,6 | Split payment tax (system currency) |
| `ToBinCode` | nvarchar | 228 | Target bin location |
| `PriceMode` | char | 1 | Price type (net or gross) |
| `PoDropPrss` | char | 1 | Create a drop-ship purchase order? |
| `PermitNo` | nvarchar | 20 | Permit number |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `DocTaxID` | nvarchar | 32 | Tax number on the document |
| `DateReport` | datetime |  | Reporting date |
| `RepSection` | nvarchar | 3 | Tax return section |
| `ExclTaxRep` | char | 1 | Excluded from the control statement? |
| `PosCashReg` | int |  | Cash register registration number |
| `DmpTransID` | nvarchar | 20 | Internal number of the down payment journal entry |
| `ECommerBP` | nvarchar | 15 | E-commerce operator business partner |
| `EComerGSTN` | nvarchar | 15 | Tax number of the e-commerce operator (India) |
| `Revision` | char | 1 | Revised document? |
| `RevRefNo` | nvarchar | 100 | Reference number of the original document |
| `RevRefDate` | datetime |  | Reference date of the original document |
| `RevCreRefN` | nvarchar | 100 | Reference number of the original memo |
| `RevCreRefD` | datetime |  | Reference date of the original memo |
| `TaxInvNo` | nvarchar | 100 | Tax invoice number |
| `FrmBpDate` | datetime |  | Date on which the document arrived from the vendor |
| `GSTTranTyp` | nvarchar | 2 | Goods and services tax transaction type (India) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `ComTrade` | char | 1 | Commission trade flag |
| `UseBilAddr` | char | 1 | Determine tax by the bill-to address? (India) |
| `IssReason` | smallint |  | Reason for issuing the memo |
| `ComTradeRt` | char | 1 | Commission trade return? |
| `SplitPmnt` | char | 1 | Split payment? |
| `SOIWizId` | int |  | Declaration wizard number |
| `SelfPosted` | char | 1 | Self-invoice created? |
| `EnBnkAcct` | ntext |  | Encrypted form of the bank account |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `SAPPassprt` | ntext |  | Technical tracing data (SAP Passport) |
| `EWBGenType` | char | 1 | Electronic waybill generation type (India) |
| `CtActTax` | numeric | 19,6 | Tax calculated by the recipient |
| `CtActTaxFC` | numeric | 19,6 | Tax calculated by the recipient (foreign currency) |
| `CtActTaxSC` | numeric | 19,6 | Tax calculated by the recipient (system currency) |
| `EDocType` | char |  | Electronic document type |
| `QRCodeSrc` | ntext |  | Source text of the QR code |
| `AggregDoc` | char |  | Aggregated document? |
| `DataVers` | int |  | Data version (technical) |
| `QRCodeSPGn` | ntext |  | Text of the payment QR code |
| `FCEPmnMean` | char |  | Payment means of the electronic credit invoice (Argentina) |
| `NotRel4MI` | char |  | Exclude from the monthly invoice? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## RIN1

A/R credit memo: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 200 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |
| `VendorNum` | nvarchar | 50 | Manufacturer catalog number |
| `TaxStatus` | char | 1 | Taxable? (Y: Yes, N: No) |
| `Flags` | int |  | Document flags (technical) |
| `OpenCreQty` | numeric | 19,6 | Quantity open for a credit memo |
| `UseBaseUn` | char | 1 | Inventory unit of measure used? (Y: Yes, N: No) |
| `OpenSumSys` | numeric | 19,6 | Open amount (system currency) |
| `InvntSttus` | char | 1 | Warehouse status of the line (O: Open, C: Closed) |
| `Height1` | numeric | 19,6 | Height 1 |
| `Hght1Unit` | smallint |  | Unit of height 1 |
| `Height2` | numeric | 19,6 | Height 2 |
| `Hght2Unit` | smallint |  | Unit of height 2 |
| `Width1` | numeric | 19,6 | Width 1 |
| `Wdth1Unit` | smallint |  | Unit of width 1 |
| `Width2` | numeric | 19,6 | Width 2 |
| `Wdth2Unit` | smallint |  | Unit of width 2 |
| `Length1` | numeric | 19,6 | Length 1 |
| `Len1Unit` | smallint |  | Unit of length 1 |
| `length2` | numeric | 19,6 | Length 2 |
| `Len2Unit` | smallint |  | Unit of length 2 |
| `VolUnit` | smallint |  | Volume unit |
| `Wght1Unit` | smallint |  | Unit of weight 1 |
| `Weight2` | numeric | 19,6 | Weight 2 |
| `Wght2Unit` | smallint |  | Unit of weight 2 |
| `Factor1` | numeric | 19,6 | Quantity factor 1 |
| `Factor2` | numeric | 19,6 | Quantity factor 2 |
| `Factor3` | numeric | 19,6 | Quantity factor 3 |
| `Factor4` | numeric | 19,6 | Quantity factor 4 |
| `PackQty` | numeric | 19,6 | Number of packages |
| `UpdInvntry` | char | 1 | Inventory update type |
| `BaseDocNum` | int |  | Number of the source document |
| `BaseAtCard` | nvarchar | 100 | Business partner reference in the base document |
| `SWW` | nvarchar | 16 | Additional identifier |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `LogInstanc` | int |  | Change log instance number |
| `BlockNum` | nvarchar | 100 | Block number |
| `ImportLog` | nvarchar | 20 | Import entry |
| `DedVatSum` | numeric | 19,6 | Deductible tax amount |
| `DedVatSumF` | numeric | 19,6 | Deductible tax amount (foreign currency) |
| `DedVatSumS` | numeric | 19,6 | Deductible tax amount (system currency) |
| `IsAqcuistn` | char | 1 | Intra-EU acquisition? |
| `DistribSum` | numeric | 19,6 | Freight distributed to the line |
| `DstrbSumFC` | numeric | 19,6 | Freight distributed to the line (foreign currency) |
| `DstrbSumSC` | numeric | 19,6 | Freight distributed to the line (system currency) |
| `GrssProfSC` | numeric | 19,6 | Gross profit of the line (system currency) |
| `GrssProfFC` | numeric | 19,6 | Gross profit of the line (foreign currency) |
| `INMPrice` | numeric | 19,6 | Sales price of the item in the stock ledger |
| `PoTrgNum` | int |  | Number of the purchase order created |
| `PoTrgEntry` | nvarchar | 11 | Internal number of the purchase order created |
| `PoLineNum` | int |  | Line number of the purchase order created |
| `Address` | nvarchar | 254 | Address |
| `TaxType` | char | 1 | Tax type |
| `OrigItem` | nvarchar | 50 | Original item replaced by an alternative |
| `PickOty` | numeric | 19,6 | Picked quantity |
| `TrnsCode` | smallint |  | Shipping type |
| `VatAppld` | numeric | 19,6 | VAT carried to the target document |
| `VatAppldFC` | numeric | 19,6 | VAT carried to the target document (foreign currency) |
| `VatAppldSC` | numeric | 19,6 | VAT carried to the target document (system currency) |
| `BaseQty` | numeric | 19,6 | Quantity in the base document |
| `BaseOpnQty` | numeric | 19,6 | Open quantity in the base document |
| `VatDscntPr` | numeric | 19,6 | VAT discount (%) |
| `DeferrTax` | char | 1 | Deferred tax? |
| `EquVatPer` | numeric | 19,6 | Equalization tax rate (%) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `EquVatSumF` | numeric | 19,6 | Equalization tax total (Spain) (foreign currency) |
| `EquVatSumS` | numeric | 19,6 | Equalization tax total (Spain) (system currency) |
| `LineVat` | numeric | 19,6 | Net VAT of the line |
| `LineVatlF` | numeric | 19,6 | Net VAT of the line (foreign currency) |
| `LineVatS` | numeric | 19,6 | Net VAT of the line (system currency) |
| `CEECFlag` | char | 1 | Block the target correction document? |
| `ToStock` | numeric | 19,6 | Part of the correction posted to stock |
| `ToDiff` | numeric | 19,6 | Part of the correction posted to the difference account |
| `ExciseAmt` | numeric | 19,6 | Excise duty amount |
| `TaxPerUnit` | numeric | 19,6 | Tax per unit |
| `TotInclTax` | numeric | 19,6 | Total including tax |
| `StckDstSum` | numeric | 19,6 | Freight distributed to stock |
| `ReleasQtty` | numeric | 19,6 | Quantity released for picking |
| `LineType` | char | 1 | Line type |
| `TranType` | char | 1 | Transaction type |
| `OwnerCode` | int |  | Employee number of the document owner |
| `ConsumeFCT` | char | 1 | Consume the sales forecast? |
| `LstByDsSum` | numeric | 19,6 | Freight distributed in the last purchase |
| `StckINMPr` | numeric | 19,6 | Inventory price in the stock ledger |
| `LstBINMPr` | numeric | 19,6 | Last purchase price in the stock ledger |
| `StckDstFc` | numeric | 19,6 | Freight distributed to stock (foreign currency) |
| `StckDstSc` | numeric | 19,6 | Freight distributed to stock (system currency) |
| `LstByDsFc` | numeric | 19,6 | Freight distributed in the last purchase (foreign currency) |
| `LstByDsSc` | numeric | 19,6 | Freight distributed in the last purchase (system currency) |
| `StockSum` | numeric | 19,6 | Inventory amount of the line |
| `StockSumFc` | numeric | 19,6 | Inventory amount of the line (foreign currency) |
| `StockSumSc` | numeric | 19,6 | Inventory amount of the line (system currency) |
| `StckSumApp` | numeric | 19,6 | Inventory amount carried to the target document |
| `StckAppFc` | numeric | 19,6 | Inventory amount carried to the target document (foreign currency) |
| `StckAppSc` | numeric | 19,6 | Inventory amount carried to the target document (system currency) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code of the line |
| `ShipToDesc` | nvarchar | 254 | Ship-to address of the line |
| `StckAppD` | numeric | 19,6 | Distributed freight carried to the target document |
| `StckAppDFC` | numeric | 19,6 | Distributed freight carried to the target document (foreign currency) |
| `StckAppDSC` | numeric | 19,6 | Distributed freight carried to the target document (system currency) |
| `BasePrice` | char | 1 | Price from which the total is calculated |
| `GTotalFC` | numeric | 19,6 | Line total including tax (foreign currency) |
| `GTotalSC` | numeric | 19,6 | Line total including tax (system currency) |
| `DistribExp` | char | 1 | Distribute freight to this line? |
| `DescOW` | char | 1 | Description changed manually? |
| `DetailsOW` | char | 1 | Details changed manually? |
| `GrossBase` | smallint |  | Price list used to calculate the gross profit |
| `VatWoDpm` | numeric | 19,6 | VAT before the down payment is drawn |
| `VatWoDpmFc` | numeric | 19,6 | VAT before the down payment is drawn (foreign currency) |
| `VatWoDpmSc` | numeric | 19,6 | VAT before the down payment is drawn (system currency) |
| `CFOPCode` | nvarchar | 6 | Fiscal operation code (Brazil, CFOP) |
| `CSTCode` | nvarchar | 6 | ICMS tax status code (Brazil) |
| `Usage` | int |  | Usage code (Brazil) |
| `TaxOnly` | char | 1 | Tax-only line? |
| `WtCalced` | char | 1 | Withholding tax calculated? |
| `QtyToShip` | numeric | 19,6 | Quantity to be shipped |
| `OrderedQty` | numeric | 19,6 | Ordered quantity |
| `CiOppLineN` | int |  | Number of the matching line in the correction invoice |
| `ChgAsmBoMW` | char | 1 | Change the warehouse of the assembly components? |
| `TaxDistSum` | numeric | 19,6 | Distributed tax |
| `TaxDistSFC` | numeric | 19,6 | Distributed tax (foreign currency) |
| `TaxDistSSC` | numeric | 19,6 | Distributed tax (system currency) |
| `PostTax` | char | 1 | Post the tax in the price to stock? |
| `Excisable` | char | 1 | Subject to excise duty? (India) |
| `AssblValue` | numeric | 19,6 | Assessable value (India) |
| `RG23APart1` | int |  | RG23A part 1 number (India) |
| `RG23APart2` | int |  | RG23A part 2 number (India) |
| `RG23CPart1` | int |  | RG23C part 1 number (India) |
| `RG23CPart2` | int |  | RG23C part 2 number (India) |
| `CogsOcrCo2` | nvarchar | 8 | Distribution rule of the cost posting (dimension 2) |
| `CogsOcrCo3` | nvarchar | 8 | Distribution rule of the cost posting (dimension 3) |
| `CogsOcrCo4` | nvarchar | 8 | Distribution rule of the cost posting (dimension 4) |
| `CogsOcrCo5` | nvarchar | 8 | Distribution rule of the cost posting (dimension 5) |
| `LnExcised` | char | 1 | Excise duty of the line processed? (India) |
| `LocCode` | int |  | Location code |
| `GPTtlBasPr` | numeric | 19,6 | Total cost used for the gross profit |
| `unitMsr2` | nvarchar | 100 | Sales or purchasing unit when the inventory unit is used |
| `NumPerMsr2` | numeric | 19,6 | Quantity in the unit when the inventory unit is used |
| `SpecPrice` | char | 1 | Source of the price |
| `CSTfIPI` | nvarchar | 2 | IPI tax status code (Brazil) |
| `CSTfPIS` | nvarchar | 2 | PIS tax status code (Brazil) |
| `CSTfCOFINS` | nvarchar | 2 | COFINS tax status code (Brazil) |
| `ExLineNo` | nvarchar | 10 | External line number |
| `isSrvCall` | char | 1 | Created from a service call? (Y: Yes, N: No) |
| `PQTReqQty` | numeric | 19,6 | Quantity requested in the purchase quotation |
| `PQTReqDate` | datetime |  | Date requested in the purchase quotation |
| `PcDocType` | int |  | Type of the purchase confirmation document |
| `PcQuantity` | numeric | 19,6 | Quantity in the purchase confirmation |
| `LinManClsd` | char | 1 | Line closed manually? (Y: Yes, N: No) |
| `VatGrpSrc` | char | 1 | Where the tax group comes from |
| `ActBaseEnt` | int |  | Internal number of the actual base document |
| `ActBaseLn` | int |  | Line number of the actual base document |
| `ActBaseNum` | int |  | Number of the actual base document |
| `OpenRtnQty` | numeric | 19,6 | Quantity open for return |
| `CredOrigin` | char | 1 | Credit origin (Brazil) |
| `Surpluses` | numeric | 19,6 | Surplus quantity |
| `DefBreak` | numeric | 19,6 | Defective and broken quantity |
| `Shortages` | numeric | 19,6 | Shortage quantity |
| `UomEntry2` | int |  | Internal number of the unit when the inventory unit is used |
| `UomCode2` | nvarchar | 20 | Unit code when the inventory unit is used |
| `NeedQty` | char | 1 | Take the item quantity into account? |
| `PartRetire` | char | 1 | Is the fixed asset partially retired? |
| `RetireQty` | numeric | 19,6 | Retired quantity |
| `RetireAPC` | numeric | 19,6 | Retired asset cost |
| `RetirAPCFC` | numeric | 19,6 | Retired asset cost (foreign currency) |
| `RetirAPCSC` | numeric | 19,6 | Retired asset cost (system currency) |
| `EnSetCost` | char | 1 | Can the return cost be entered manually? |
| `RetCost` | numeric | 19,6 | Cost to be used in the return |
| `Incoterms` | int |  | Terms of delivery (Incoterms) |
| `TransMod` | int |  | Mode of transport |
| `DistribIS` | char | 1 | Distribute the Intrastat charge? (EU) |
| `ISDistrb` | numeric | 19,6 | Distributed Intrastat charge (EU) |
| `ISDistrbFC` | numeric | 19,6 | Distributed Intrastat charge (EU) (foreign currency) |
| `ISDistrbSC` | numeric | 19,6 | Distributed Intrastat charge (EU) (system currency) |
| `IsByPrdct` | char | 1 | By-product? (Y: Yes, N: No) |
| `ItemType` | int |  | Type of the record on the line (item or resource) |
| `PriceEdit` | char | 1 | Price changed manually? (Y: Yes, N: No) |
| `PrntLnNum` | int |  | Number of the parent line |
| `LinePoPrss` | char | 1 | Create a purchase order for the line? |
| `FreeChrgBP` | char | 1 | Free-of-charge line? |
| `TaxRelev` | char | 1 | Include the line in the tax report? |
| `LegalText` | nvarchar | 254 | Legal text |
| `ThirdParty` | char | 1 | Third-party goods? |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `InvQtyOnly` | char | 1 | Only the inventory unit quantity changed? |
| `UnencReasn` | int |  | ICMS exemption reason (Brazil) |
| `ShipFromCo` | nvarchar | 50 | Ship-from address code |
| `ShipFromDe` | nvarchar | 254 | Ship-from address |
| `FisrtBin` | nvarchar | 228 | First bin location |
| `AllocBinC` | nvarchar | 11 | Number of bin locations allocated |
| `ExpType` | nvarchar | 4 | Expense type |
| `ExpUUID` | nvarchar | 50 | Unique ID of the expense document |
| `ExpOpType` | char | 1 | Expense operation type |
| `DIOTNat` | nvarchar | 3 | DIOT nationality (Mexico) |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `GPBefDisc` | numeric | 19,6 | Price including VAT before discount |
| `ReturnRsn` | smallint |  | Return reason |
| `ReturnAct` | smallint |  | Action to take on the return |
| `StgSeqNum` | int |  | Order of the production stage |
| `StgEntry` | int |  | Internal number of the production stage |
| `StgDesc` | nvarchar | 100 | Description of the production stage |
| `ItmTaxType` | nvarchar | 2 | Tax class of the item (India) |
| `SacEntry` | int |  | Internal number of the service accounting code (India) |
| `NCMCode` | int |  | Goods classification code (Brazil, NCM) |
| `HsnEntry` | int |  | Internal number of the goods classification code (India) |
| `OriBAbsEnt` | int |  | Internal number of the original base document |
| `OriBLinNum` | int |  | Line number of the original base document |
| `OriBDocTyp` | int |  | Object type of the original base document |
| `IsPrscGood` | char | 1 | Prescribed goods? |
| `IsCstmAct` | char | 1 | Does the buyer calculate the tax? |
| `EncryptIV` | nvarchar |  | Encryption initialization vector (technical) |
| `IndEscala` | char |  | Production scale indicator (Brazil) |
| `CNJPMan` | nvarchar |  | Tax number of the manufacturer (Brazil) |
| `ListNum` | smallint |  | Price list number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | ListNum = ListNum |

## RIN2

A/R credit memo: freight distributed to the lines

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Stock` | char | 1 | Add to the inventory cost? (Y: Yes, N: No) |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RIN3

A/R credit memo: document-level freight charges (such as transport and insurance)

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Charge amount (system currency) |
| `Comments` | nvarchar | 100 | Remarks or description |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLnNum` | int |  | Number of the base freight line |
| `TrgType` | int |  | Object type of the target document |
| `TrgAbsEnt` | int |  | Internal number of the target document |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Status` | char | 1 | Status of the freight line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RIN4

A/R credit memo: tax details (amounts per tax code and tax jurisdiction)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the tax line |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `RelateType` | int |  | What the tax relates to (item, freight or document) |
| `StcCode` | nvarchar | 8 | Tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `staType` | int |  | Tax jurisdiction type |
| `TaxRate` | numeric | 19,6 | Tax rate (%) |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |
| `TaxSumSys` | numeric | 19,6 | Tax amount (system currency) |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible tax rate (%) |
| `Exempt` | char | 1 | Exempt? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## RIN5

A/R credit memo: withholding tax lines

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the document |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `TxblAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTAmntSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `ApplAmnt` | numeric | 19,6 | Applied withholding tax amount |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `Status` | char | 1 | Status of the withholding tax line (O: Open, C: Closed) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ORIN`](#orin) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## RIN6

A/R credit memo: installments

**Primary key:** `DocEntry, InstlmntID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Installment due date |
| `Status` | char | 1 | Installment status (O: Open, C: Closed) |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |
| `InsTotal` | numeric | 19,6 | Installment amount (local currency) |
| `InsTotalFC` | numeric | 19,6 | Installment amount (foreign currency) |
| `InsTotalSy` | numeric | 19,6 | Installment amount (system currency) |
| `PaidToDate` | numeric | 19,6 | Paid part of the installment |
| `PaidFC` | numeric | 19,6 | Paid part of the installment (foreign currency) |
| `PaidSys` | numeric | 19,6 | Paid part of the installment (system currency) |
| `VatSum` | numeric | 19,6 | VAT in the installment |
| `VatSumFC` | numeric | 19,6 | VAT in the installment (foreign currency) |
| `TotalExpns` | numeric | 19,6 | Freight in the installment |
| `WTSum` | numeric | 19,6 | Withholding tax in the installment |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `DunnLevel` | int |  | Dunning level |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TotalBlck` | numeric | 19,6 | Amount blocked for payment |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |

## RIN7

A/R credit memo: shipment packages

**Primary key:** `DocEntry, PackageNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `PackageTyp` | nvarchar | 30 | Package type |
| `Weight` | numeric | 19,6 | Package weight |
| `WeightUnit` | smallint |  | Weight unit |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |

## RIN8

A/R credit memo: items in the packages

**Primary key:** `DocEntry, PackageNum, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `PackageNum` | int |  | Package number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Quantity in the package |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## RIN9

A/R credit memo: down payment invoices drawn on the document

> Empty for documents without a drawn down payment.

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseDocNum` | int |  | Number of the down payment invoice |
| `BsDocDate` | datetime |  | Date of the down payment invoice |
| `BsDueDate` | datetime |  | Due date of the down payment invoice |
| `BsCardName` | nvarchar | 100 | Business partner name on the down payment invoice |
| `DrawnSum` | numeric | 19,6 | Down payment drawn, excluding VAT |
| `DrawnSumFc` | numeric | 19,6 | Down payment drawn, excluding VAT (foreign currency) |
| `Vat` | numeric | 19,6 | VAT of the down payment drawn |
| `VatFc` | numeric | 19,6 | VAT of the down payment drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Down payment drawn, including VAT |
| `GrossFc` | numeric | 19,6 | Down payment drawn, including VAT (foreign currency) |
| `Posted` | char | 1 | Posted? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |

## RIN10

A/R credit memo: text and subtotal lines

> The item lines are not here but in the document table numbered `1`.

**Primary key:** `DocEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineSeq` | int |  | Order of the special line |
| `AftLineNum` | int |  | Item line that it follows |
| `OrderNum` | int |  | Order of special lines at the same position |
| `LineType` | char | 1 | Line type (text or subtotal) |
| `LineText` | ntext |  | Line text |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |

## RIN11

A/R credit memo: drawn down payments broken down by tax group

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LineSeq` | int |  | Order of the detail line |
| `BaseAbs` | int |  | Internal number of the down payment invoice |
| `BaseType` | int |  | Object type of the down payment invoice |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `LineTotal` | numeric | 19,6 | Net amount drawn |
| `TotalFrgn` | numeric | 19,6 | Net amount drawn (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT drawn |
| `VatSumFrgn` | numeric | 19,6 | VAT drawn (foreign currency) |
| `Gross` | numeric | 19,6 | Gross amount drawn |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment invoice |
| `BaseVat` | numeric | 19,6 | VAT of the down payment invoice |
| `BaseGross` | numeric | 19,6 | Gross amount of the down payment invoice |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `IsGross` | char | 1 | Amounts entered as gross? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## RIN12

A/R credit memo: tax extension and structured address data

> The address in the header is a single text; use this table for reports by city, county or postal code. Fields ending in `S` belong to the ship-to address, those ending in `B` to the bill-to address.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `BlockS` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `BuildingS` | ntext |  | Ship-to address: building |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `BlockB` | nvarchar | 100 | Bill-to address: block (neighborhood) |
| `BuildingB` | ntext |  | Bill-to address: building |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `ZipCodeB` | nvarchar | 20 | Bill-to address: postal code |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `StateB` | nvarchar | 3 | Bill-to address: state or province |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Incoterms` | nvarchar | 3 | Terms of delivery (Incoterms) |
| `Carrier` | nvarchar | 15 | Carrier |
| `Vehicle` | nvarchar | 10 | Vehicle |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |
| `PackDesc` | nvarchar | 10 | Package description |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |

## RIN19

A/R credit memo: bin location allocation of the lines

> Filled only for warehouses with bin locations enabled.

**Primary key:** `DocEntry, BinAllocSe`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BinAllocSe` | int |  | Number of the bin allocation line |
| `LineNum` | int |  | Number of the document line |
| `SubLineNum` | int |  | Subline number |
| `SnBType` | int |  | Serial/batch type |
| `SnBMDAbs` | int |  | Internal number of the serial or batch |
| `BinAbs` | int |  | Internal number of the bin location |
| `Quantity` | numeric | 19,6 | Quantity entering or leaving the bin |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `AllowNeg` | char | 1 | Negative inventory allowed? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## RIN21

A/R credit memo: referenced documents

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar | 20 | Object type of the referenced document |
| `ExtDocNum` | nvarchar | 100 | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `RefAmount` | numeric | 19,6 | Referenced amount |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ObjectType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |

## RIN13

A/R credit memo: freight as distributed to the lines (with tax and payment data)

**Primary key:** `DocEntry, LineNum, GroupNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `GroupNum` | int |  | Order of the freight group |
| `ExpnsCode` | int |  | Freight code |
| `LineTotal` | numeric | 19,6 | Charge amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Charge amount (foreign currency) |
| `PaidToDate` | numeric | 19,6 | Cleared freight amount |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount of the freight |
| `VatSumFrgn` | numeric | 19,6 | VAT amount of the freight (foreign currency) |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## RIN14

A/R credit memo: components of the assembly BOM

> Filled only for items whose BOM type is assembly.

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Order of the component |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity per parent item |
| `TotalQty` | numeric | 19,6 | Total quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `BaseChildN` | int |  | Order of the component in the base document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## RIN15

A/R credit memo: tax details of the drawn down payment

> Empty for documents without a drawn down payment.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `VatGroup` | nvarchar | 8 | Tax group |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `BaseNet` | numeric | 19,6 | Net amount of the down payment |
| `BaseNetFc` | numeric | 19,6 | Net amount of the down payment (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT amount of the down payment |
| `VatSumFc` | numeric | 19,6 | VAT amount of the down payment (foreign currency) |
| `ApplNet` | numeric | 19,6 | Applied net amount |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## RIN25

A/R credit memo: taxable amount and tax total per tax group

> Can be used for the VAT breakdown of the document without summing the lines. It may be empty in older versions.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `Currency` | nvarchar | 3 | Currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `BaseAmnt` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseAmntFC` | numeric | 19,6 | Taxable amount (foreign currency) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `Type` | int |  | Line type |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORIN`](#orin) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## OCSI

A/R correction invoice headers

> The list of all fields is in `OINV`; document headers share the same structure.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (165) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 100 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 100 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## CSI1

A/R correction invoice: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

> The list of all fields is in `INV1`; document lines share the same structure.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 100 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OCSI`](#ocsi) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |

## OCSV

A/R correction invoice reversal headers

> The list of all fields is in `OINV`; document headers share the same structure.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Document type (I: Item, S: Service) |
| `CANCELED` | char | 1 | Cancellation status (N: Valid, Y: Canceled document, C: Cancellation document) |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `InvntSttus` | char | 1 | Warehouse status (O: Open, C: Closed) |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Print status (N: Original, Y: Copy, A: Amended) |
| `ObjType` | nvarchar | 20 | Object type (166) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Customer code |
| `CardName` | nvarchar | 100 | Customer name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 100 | Customer reference number |
| `CntctCode` | int |  | Internal number of the contact person |
| `OwnerCode` | int |  | Employee number of the document owner |
| `SlpCode` | int |  | Sales employee code |
| `Address` | nvarchar | 254 | Bill-to address (text) |
| `Address2` | nvarchar | 254 | Ship-to address (text) |
| `ShipToCode` | nvarchar | 50 | Ship-to address code |
| `PayToCode` | nvarchar | 50 | Bill-to address code |
| `TrnspCode` | smallint |  | Shipping type |
| `GroupNum` | smallint |  | Payment terms |
| `PeyMethod` | nvarchar | 15 | Payment method |
| `Installmnt` | smallint |  | Number of installments |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `CurSource` | char | 1 | Displayed currency (L: Local, S: System, C: Business partner) |
| `DiscPrcnt` | numeric | 19,6 | Document discount (%) |
| `DiscSum` | numeric | 19,6 | Document discount amount |
| `DiscSumFC` | numeric | 19,6 | Document discount amount (foreign currency) |
| `VatPercent` | numeric | 19,6 | VAT rate of the document (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `TotalExpns` | numeric | 19,6 | Freight total |
| `TotalExpFC` | numeric | 19,6 | Freight total (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `RoundDif` | numeric | 19,6 | Rounding difference |
| `Rounding` | char | 1 | Rounding applied? (Y: Yes, N: No) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `PaidToDate` | numeric | 19,6 | Amount paid or cleared to date |
| `PaidFC` | numeric | 19,6 | Amount paid to date (foreign currency) |
| `PaidSys` | numeric | 19,6 | Amount paid to date (system currency) |
| `GrosProfit` | numeric | 19,6 | Gross profit |
| `DpmAmnt` | numeric | 19,6 | Down payment amount |
| `DpmPrcnt` | numeric | 19,6 | Down payment percentage (%) |
| `DpmAppl` | numeric | 19,6 | Down payment amount applied to the document |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `TransId` | int |  | Internal number of the journal entry |
| `ReceiptNum` | int |  | Number of the payment posted together with the document |
| `CtlAccount` | nvarchar | 15 | Control account of the business partner |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `Confirmed` | char | 1 | Approved? (Y: Yes, N: No) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `draftKey` | int |  | Internal number of the source draft |
| `isIns` | char | 1 | Reserve invoice (without goods issue)? (Y: Yes, N: No) |
| `UpdInvnt` | char | 1 | Warehouse update type |
| `PartSupply` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `AgrNo` | int |  | Blanket agreement number |
| `ReqDate` | datetime |  | Required date |
| `CancelDate` | datetime |  | Cancellation date |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `LangCode` | int |  | Document language |
| `AtcEntry` | int |  | Record number of the attachments |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `EDocNum` | nvarchar | 50 | Electronic document number |
| `EDocStatus` | char | 1 | Electronic document status |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | TrnspCode = TrnspCode |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | PeyMethod = PayMethCod |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | CtlAccount = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | Indicator = Code |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | draftKey = DocEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## CSV1

A/R correction invoice reversal: item and service lines

> `LineTotal` is the amount excluding VAT, after the line discount and before the document discount.

> The list of all fields is in `INV1`; document lines share the same structure.

**Primary key:** `DocEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number (starts at 0; deleted lines leave gaps) |
| `VisOrder` | int |  | Order of the line on screen |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 100 | Item or service description |
| `SubCatNum` | nvarchar | 50 | Catalog number of the business partner |
| `CodeBars` | nvarchar | 254 | Bar code |
| `Quantity` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `DelivrdQty` | numeric | 19,6 | Delivered quantity |
| `InvQty` | numeric | 19,6 | Quantity in the inventory unit of measure |
| `OpenInvQty` | numeric | 19,6 | Open quantity in the inventory unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `unitMsr` | nvarchar | 100 | Unit of measure name |
| `NumPerMsr` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `PriceBefDi` | numeric | 19,6 | Unit price before discount |
| `DiscPrcnt` | numeric | 19,6 | Line discount (%) |
| `Price` | numeric | 19,6 | Unit price (after line discount) |
| `PriceAfVAT` | numeric | 19,6 | Unit price including VAT |
| `Currency` | nvarchar | 3 | Line currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `LineTotal` | numeric | 19,6 | Line total excluding VAT (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line total excluding VAT (foreign currency) |
| `TotalSumSy` | numeric | 19,6 | Line total excluding VAT (system currency) |
| `OpenSum` | numeric | 19,6 | Open amount (local currency) |
| `OpenSumFC` | numeric | 19,6 | Open amount (foreign currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFrgn` | numeric | 19,6 | VAT amount (foreign currency) |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `WtLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `GTotal` | numeric | 19,6 | Line total including tax |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `FromWhsCod` | nvarchar | 8 | Source warehouse code |
| `ShipDate` | datetime |  | Line delivery date |
| `ActDelDate` | datetime |  | Actual delivery date |
| `SlpCode` | int |  | Sales employee code |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `AcctCode` | nvarchar | 15 | Revenue or expense account |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `CogsOcrCod` | nvarchar | 8 | Distribution rule of the cost posting (dimension 1) |
| `Project` | nvarchar | 20 | Project code |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseRef` | nvarchar | 16 | Number of the source document |
| `TargetType` | int |  | Object type of the target document; -1 if there is none |
| `TrgetEntry` | int |  | Internal number of the target document |
| `BaseCard` | nvarchar | 15 | Business partner of the base document |
| `TreeType` | char | 1 | BOM line type (N: Not a BOM, S: Sales, I: Sales BOM component, P: Production, A: Assembly) |
| `StockPrice` | numeric | 19,6 | Inventory cost (per unit) |
| `StockValue` | numeric | 19,6 | Inventory value |
| `GrossBuyPr` | numeric | 19,6 | Cost price used for the gross profit |
| `GrssProfit` | numeric | 19,6 | Gross profit of the line |
| `NoInvtryMv` | char | 1 | Suppress the inventory posting? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop shipment? (Y: Yes, N: No) |
| `BackOrdr` | char | 1 | Keep the remainder on backorder after a partial delivery? (Y: Yes, N: No) |
| `PickStatus` | char | 1 | Picking status |
| `PickIdNo` | int |  | Pick list number |
| `FreeTxt` | nvarchar | 100 | Free text |
| `Text` | ntext |  | Line text |
| `LineVendor` | nvarchar | 15 | Vendor on the line |
| `AgrNo` | int |  | Blanket agreement number |
| `AgrLnNum` | int |  | Line number of the blanket agreement |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `Weight1` | numeric | 19,6 | Weight |
| `Volume` | numeric | 19,6 | Volume |
| `DocDate` | datetime |  | Posting date |
| `ObjType` | nvarchar | 20 | Object type code |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OCSV`](#ocsv) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | FromWhsCod = WhsCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | CogsAcct = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | CogsOcrCod = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | BaseCard = CardCode |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | LineVendor = CardCode |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | AgrNo = AbsID |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
