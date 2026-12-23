# Inventory Documents

[← Home](../README.md) · [Türkçe](../../moduller/06-stok-belgeleri.md) · 60 tables

| Table | Description |
|---|---|
| [`OIGN`](#oign) | Goods receipt headers |
| [`IGN1`](#ign1) | Goods receipt: item and service lines |
| [`IGN2`](#ign2) | Goods receipt: freight distributed to the lines |
| [`IGN3`](#ign3) | Goods receipt: document-level freight charges (such as transport and insurance) |
| [`IGN4`](#ign4) | Goods receipt: tax details (amounts per tax code and tax jurisdiction) |
| [`IGN5`](#ign5) | Goods receipt: withholding tax lines |
| [`IGN6`](#ign6) | Goods receipt: installments |
| [`IGN7`](#ign7) | Goods receipt: shipment packages |
| [`IGN8`](#ign8) | Goods receipt: items in the packages |
| [`IGN9`](#ign9) | Goods receipt: down payment invoices drawn on the document |
| [`IGN10`](#ign10) | Goods receipt: text and subtotal lines |
| [`IGN11`](#ign11) | Goods receipt: drawn down payments broken down by tax group |
| [`IGN12`](#ign12) | Goods receipt: tax extension and structured address data |
| [`IGN19`](#ign19) | Goods receipt: bin location allocation of the lines |
| [`IGN21`](#ign21) | Goods receipt: referenced documents |
| [`OIGE`](#oige) | Goods issue headers |
| [`IGE1`](#ige1) | Goods issue: item and service lines |
| [`IGE2`](#ige2) | Goods issue: freight distributed to the lines |
| [`IGE3`](#ige3) | Goods issue: document-level freight charges (such as transport and insurance) |
| [`IGE4`](#ige4) | Goods issue: tax details (amounts per tax code and tax jurisdiction) |
| [`IGE5`](#ige5) | Goods issue: withholding tax lines |
| [`IGE6`](#ige6) | Goods issue: installments |
| [`IGE7`](#ige7) | Goods issue: shipment packages |
| [`IGE8`](#ige8) | Goods issue: items in the packages |
| [`IGE9`](#ige9) | Goods issue: down payment invoices drawn on the document |
| [`IGE10`](#ige10) | Goods issue: text and subtotal lines |
| [`IGE11`](#ige11) | Goods issue: drawn down payments broken down by tax group |
| [`IGE12`](#ige12) | Goods issue: tax extension and structured address data |
| [`IGE19`](#ige19) | Goods issue: bin location allocation of the lines |
| [`IGE21`](#ige21) | Goods issue: referenced documents |
| [`OWTR`](#owtr) | Inventory transfer headers |
| [`WTR1`](#wtr1) | Inventory transfer: item and service lines |
| [`WTR2`](#wtr2) | Inventory transfer: freight distributed to the lines |
| [`WTR3`](#wtr3) | Inventory transfer: document-level freight charges (such as transport and insurance) |
| [`WTR4`](#wtr4) | Inventory transfer: tax details (amounts per tax code and tax jurisdiction) |
| [`WTR5`](#wtr5) | Inventory transfer: withholding tax lines |
| [`WTR6`](#wtr6) | Inventory transfer: installments |
| [`WTR7`](#wtr7) | Inventory transfer: shipment packages |
| [`WTR8`](#wtr8) | Inventory transfer: items in the packages |
| [`WTR9`](#wtr9) | Inventory transfer: down payment invoices drawn on the document |
| [`WTR10`](#wtr10) | Inventory transfer: text and subtotal lines |
| [`WTR11`](#wtr11) | Inventory transfer: drawn down payments broken down by tax group |
| [`WTR12`](#wtr12) | Inventory transfer: tax extension and structured address data |
| [`WTR19`](#wtr19) | Inventory transfer: bin location allocation of the lines |
| [`WTR21`](#wtr21) | Inventory transfer: referenced documents |
| [`OWTQ`](#owtq) | Inventory transfer request headers |
| [`WTQ1`](#wtq1) | Inventory transfer request: item and service lines |
| [`WTQ2`](#wtq2) | Inventory transfer request: freight distributed to the lines |
| [`WTQ3`](#wtq3) | Inventory transfer request: document-level freight charges (such as transport and insurance) |
| [`WTQ4`](#wtq4) | Inventory transfer request: tax details (amounts per tax code and tax jurisdiction) |
| [`WTQ5`](#wtq5) | Inventory transfer request: withholding tax lines |
| [`WTQ6`](#wtq6) | Inventory transfer request: installments |
| [`WTQ7`](#wtq7) | Inventory transfer request: shipment packages |
| [`WTQ8`](#wtq8) | Inventory transfer request: items in the packages |
| [`WTQ9`](#wtq9) | Inventory transfer request: down payment invoices drawn on the document |
| [`WTQ10`](#wtq10) | Inventory transfer request: text and subtotal lines |
| [`WTQ11`](#wtq11) | Inventory transfer request: drawn down payments broken down by tax group |
| [`WTQ12`](#wtq12) | Inventory transfer request: tax extension and structured address data |
| [`WTQ19`](#wtq19) | Inventory transfer request: bin location allocation of the lines |
| [`WTQ21`](#wtq21) | Inventory transfer request: referenced documents |

## OIGN

Goods receipt headers

> Receipts from production are also written here; the line has `BaseType = 202`.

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
| `ObjType` | nvarchar | 20 | Object type (59) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 200 | Business partner name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Business partner reference number |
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

## IGN1

Goods receipt: item and service lines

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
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

## IGN2

Goods receipt: freight distributed to the lines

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## IGN3

Goods receipt: document-level freight charges (such as transport and insurance)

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## IGN4

Goods receipt: tax details (amounts per tax code and tax jurisdiction)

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## IGN5

Goods receipt: withholding tax lines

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
| `AbsEntry` | [`OIGN`](#oign) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## IGN6

Goods receipt: installments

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |

## IGN7

Goods receipt: shipment packages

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |

## IGN8

Goods receipt: items in the packages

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## IGN9

Goods receipt: down payment invoices drawn on the document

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |

## IGN10

Goods receipt: text and subtotal lines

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |

## IGN11

Goods receipt: drawn down payments broken down by tax group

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## IGN12

Goods receipt: tax extension and structured address data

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |

## IGN19

Goods receipt: bin location allocation of the lines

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## IGN21

Goods receipt: referenced documents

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
| `DocEntry` | [`OIGN`](#oign) | DocEntry = DocEntry |

## OIGE

Goods issue headers

> Issues for production are also written here; the line has `BaseType = 202`.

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
| `ObjType` | nvarchar | 20 | Object type (60) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 200 | Business partner name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Business partner reference number |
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

## IGE1

Goods issue: item and service lines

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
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

## IGE2

Goods issue: freight distributed to the lines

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## IGE3

Goods issue: document-level freight charges (such as transport and insurance)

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## IGE4

Goods issue: tax details (amounts per tax code and tax jurisdiction)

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## IGE5

Goods issue: withholding tax lines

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
| `AbsEntry` | [`OIGE`](#oige) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## IGE6

Goods issue: installments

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |

## IGE7

Goods issue: shipment packages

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |

## IGE8

Goods issue: items in the packages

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## IGE9

Goods issue: down payment invoices drawn on the document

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |

## IGE10

Goods issue: text and subtotal lines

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |

## IGE11

Goods issue: drawn down payments broken down by tax group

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## IGE12

Goods issue: tax extension and structured address data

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |

## IGE19

Goods issue: bin location allocation of the lines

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## IGE21

Goods issue: referenced documents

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
| `DocEntry` | [`OIGE`](#oige) | DocEntry = DocEntry |

## OWTR

Inventory transfer headers

> The source warehouse is in `FromWhsCod` on the line, the target warehouse in `WhsCode`.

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
| `ObjType` | nvarchar | 20 | Object type (67) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 200 | Business partner name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Business partner reference number |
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

## WTR1

Inventory transfer: item and service lines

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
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

## WTR2

Inventory transfer: freight distributed to the lines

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## WTR3

Inventory transfer: document-level freight charges (such as transport and insurance)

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## WTR4

Inventory transfer: tax details (amounts per tax code and tax jurisdiction)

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## WTR5

Inventory transfer: withholding tax lines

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
| `AbsEntry` | [`OWTR`](#owtr) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## WTR6

Inventory transfer: installments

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |

## WTR7

Inventory transfer: shipment packages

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |

## WTR8

Inventory transfer: items in the packages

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## WTR9

Inventory transfer: down payment invoices drawn on the document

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |

## WTR10

Inventory transfer: text and subtotal lines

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |

## WTR11

Inventory transfer: drawn down payments broken down by tax group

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## WTR12

Inventory transfer: tax extension and structured address data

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |

## WTR19

Inventory transfer: bin location allocation of the lines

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## WTR21

Inventory transfer: referenced documents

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
| `DocEntry` | [`OWTR`](#owtr) | DocEntry = DocEntry |

## OWTQ

Inventory transfer request headers

> The request does not write an inventory transaction; that happens with the transfer (`OWTR`).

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
| `ObjType` | nvarchar | 20 | Object type (1250000001) |
| `DocSubType` | nvarchar | 2 | Document subtype (such as --: No subtype, DN: Debit memo, IE: Tax-exempt invoice, RI: Reserve invoice) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 200 | Business partner name (at the time of the document) |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `NumAtCard` | nvarchar | 200 | Business partner reference number |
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

## WTQ1

Inventory transfer request: item and service lines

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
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

## WTQ2

Inventory transfer request: freight distributed to the lines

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## WTQ3

Inventory transfer request: document-level freight charges (such as transport and insurance)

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## WTQ4

Inventory transfer request: tax details (amounts per tax code and tax jurisdiction)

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | GroupNum = GroupNum |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | ExpnsCode = ExpnsCode |

## WTQ5

Inventory transfer request: withholding tax lines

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
| `AbsEntry` | [`OWTQ`](#owtq) | AbsEntry = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## WTQ6

Inventory transfer request: installments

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |

## WTQ7

Inventory transfer request: shipment packages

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |

## WTQ8

Inventory transfer request: items in the packages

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## WTQ9

Inventory transfer request: down payment invoices drawn on the document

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |

## WTQ10

Inventory transfer request: text and subtotal lines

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |

## WTQ11

Inventory transfer request: drawn down payments broken down by tax group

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## WTQ12

Inventory transfer request: tax extension and structured address data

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |

## WTQ19

Inventory transfer request: bin location allocation of the lines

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | BinAbs = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## WTQ21

Inventory transfer request: referenced documents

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
| `DocEntry` | [`OWTQ`](#owtq) | DocEntry = DocEntry |
