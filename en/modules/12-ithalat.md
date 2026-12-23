# Imports and Landed Costs

[← Home](../README.md) · [Türkçe](../../moduller/12-ithalat.md) · 7 tables

| Table | Description |
|---|---|
| [`OIPF`](#oipf) | Landed costs header |
| [`IPF1`](#ipf1) | Landed costs lines: distribution of the cost to the items |
| [`IPF2`](#ipf2) | Landed cost types and amounts (such as freight and insurance) |
| [`IPF3`](#ipf3) | Customs summary of the landed costs document |
| [`OALC`](#oalc) | Landed cost types |
| [`OARG`](#oarg) | Customs groups |
| [`OEXD`](#oexd) | Freight types used in documents (such as transport and packaging) |

## OIPF

Landed costs header

> Distributes costs such as freight, customs and insurance to the cost of goods receipts.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Vendor code |
| `SuppName` | nvarchar | 100 | Vendor name |
| `AgentCode` | nvarchar | 15 | Broker (customs broker) code |
| `AgentName` | nvarchar | 100 | Agent name |
| `AgentNum` | nvarchar | 16 | File number |
| `DocStatus` | char | 1 | Document status (O: Open, C: Closed) |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `OpenForLaC` | char | 1 | Open for further cost distribution? |
| `DocCur` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `ExpCustom` | numeric | 19,6 | Projected customs duty |
| `ActCustom` | numeric | 19,6 | Actual customs duty |
| `ExCustomFC` | numeric | 19,6 | Projected customs duty (foreign currency) |
| `incCustom` | char | 1 | Add customs duty to the cost? |
| `CostSum` | numeric | 19,6 | Total costs (local currency) |
| `CostSumFC` | numeric | 19,6 | Total costs (foreign currency) |
| `BeforeVat` | numeric | 19,6 | Total before tax |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `BillOfLad` | nvarchar | 20 | Bill of lading number |
| `JdtNum` | int |  | Internal number of the journal entry |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `Descr` | nvarchar | 250 | Remarks or description |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `AgentCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | AgentCode = CardCode |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |
| `JdtNum` | [`OJDT`](01-finans.md#ojdt) | JdtNum = TransId |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## IPF1

Landed costs lines: distribution of the cost to the items

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 100 | Item or service description |
| `Quantity` | numeric | 19,6 | Quantity |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `OrigLine` | int |  | Line number of the base document |
| `PriceFOB` | numeric | 19,6 | Unit price in the base document |
| `Currency` | nvarchar | 3 | Currency of the price |
| `Rate` | numeric | 19,6 | Exchange rate |
| `FobValue` | numeric | 19,6 | Line amount in the base document (local currency) |
| `Custom` | numeric | 19,6 | Projected customs duty |
| `Cost` | numeric | 19,6 | Cost allocated to the line (local currency) |
| `CostFC` | numeric | 19,6 | Cost allocated to the line (foreign currency) |
| `PriceAtWH` | numeric | 19,6 | Unit price on entry to the warehouse (including costs) |
| `PricAtWHFC` | numeric | 19,6 | Unit price on entry to the warehouse (foreign currency) |
| `TtlExpndLC` | numeric | 19,6 | Cost allocated per unit (local currency) |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line amount (foreign currency) |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Volume` | numeric | 19,6 | Volume |
| `Weight1` | numeric | 19,6 | Weight |
| `VarCosts` | numeric | 19,6 | Variable costs |
| `ConstCosts` | numeric | 19,6 | Fixed costs |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIPF`](#oipf) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## IPF2

Landed cost types and amounts (such as freight and insurance)

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `AlcCode` | nvarchar | 2 | Cost type code |
| `OhType` | char | 1 | Allocation basis (such as quantity, amount, weight or volume) |
| `CostSum` | numeric | 19,6 | Charge amount (local currency) |
| `CostSumFC` | numeric | 19,6 | Charge amount (foreign currency) |
| `Factor` | numeric | 19,6 | Allocation factor |
| `CostType` | char | 1 | Kind of cost |
| `LaCAllcAcc` | nvarchar | 15 | Landed costs clearing account |
| `OpenCost` | numeric | 19,6 | Open cost amount |
| `OpenCostFC` | numeric | 19,6 | Open cost amount (foreign currency) |
| `InCustCalc` | char | 1 | Include in the customs calculation? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIPF`](#oipf) | DocEntry = DocEntry |
| `LaCAllcAcc` | [`OACT`](01-finans.md#oact) | LaCAllcAcc = AcctCode |

## IPF3

Customs summary of the landed costs document

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `Dscription` | nvarchar | 100 | Remarks or description |
| `CustSum` | numeric | 19,6 | Customs amount (local currency) |
| `CustSumFC` | numeric | 19,6 | Customs amount (foreign currency) |
| `OpenSum` | numeric | 19,6 | Open customs amount |
| `LaCAllcAcc` | nvarchar | 15 | Landed costs clearing account |
| `VatGroup` | nvarchar | 8 | Tax group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIPF`](#oipf) | DocEntry = DocEntry |
| `LaCAllcAcc` | [`OACT`](01-finans.md#oact) | LaCAllcAcc = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## OALC

Landed cost types

**Primary key:** `AlcCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AlcCode` | nvarchar | 2 | Cost type code |
| `AlcName` | nvarchar | 30 | Cost type name |
| `OhType` | char | 1 | Allocation basis (such as quantity, amount, weight or volume) |
| `AcctCode` | nvarchar | 15 | Charges account |
| `LaCAllcAcc` | nvarchar | 15 | Landed costs clearing account |
| `CostCateg` | char | 1 | Cost class |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `LaCAllcAcc` | [`OACT`](01-finans.md#oact) | LaCAllcAcc = AcctCode |

## OARG

Customs groups

**Primary key:** `CstGrpCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CstGrpCode` | smallint |  | Customs group number |
| `CstGrpName` | nvarchar | 20 | Customs group name |
| `GroupNum` | nvarchar | 20 | Customs tariff number |
| `Custom` | numeric | 19,6 | Customs duty rate (%) |
| `BuyTax` | numeric | 19,6 | Purchase tax rate (%) |
| `OtherTax` | numeric | 19,6 | Other tax rate (%) |
| `TotalTax` | numeric | 19,6 | Total rate (%) |
| `cstAllcAcc` | nvarchar | 15 | Customs clearing account |
| `cstExpAcc` | nvarchar | 15 | Customs expense account |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cstAllcAcc` | [`OACT`](01-finans.md#oact) | cstAllcAcc = AcctCode |
| `cstExpAcc` | [`OACT`](01-finans.md#oact) | cstExpAcc = AcctCode |

## OEXD

Freight types used in documents (such as transport and packaging)

> Types of freight added to sales and purchasing documents. The amounts in the document are in child tables 2 and 3.

**Primary key:** `ExpnsCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExpnsCode` | int |  | Freight number |
| `ExpnsName` | nvarchar | 20 | Freight name |
| `RevAcct` | nvarchar | 15 | Revenue account |
| `ExpnsAcct` | nvarchar | 15 | Expense account |
| `TaxLiable` | char | 1 | Taxable? (Y: Yes, N: No) |
| `VatGroupI` | nvarchar | 8 | Output tax group |
| `VatGroupO` | nvarchar | 8 | Input tax group |
| `DistrbMthd` | char | 1 | Method of distribution to the lines |
| `BaseMethod` | char | 1 | Method of carrying over to the target document |
| `Stock` | char | 1 | Add to the inventory cost? |
| `RevFixSum` | numeric | 19,6 | Fixed revenue amount |
| `ExpFixSum` | numeric | 19,6 | Fixed expense amount |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RevAcct` | [`OACT`](01-finans.md#oact) | RevAcct = AcctCode |
| `ExpnsAcct` | [`OACT`](01-finans.md#oact) | ExpnsAcct = AcctCode |
| `VatGroupI` | [`OVTG`](11-vergi.md#ovtg) | VatGroupI = Code |
| `VatGroupO` | [`OVTG`](11-vergi.md#ovtg) | VatGroupO = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
