# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/10-duran-varlik.md) · 47 tables

| Table | Description |
|---|---|
| [`OACS`](#oacs) | Asset classes |
| [`OAGS`](#oags) | Asset groups |
| [`OADG`](#oadg) | Depreciation groups |
| [`OADT`](#oadt) | Asset account determination: which transaction posts to which G/L account |
| [`ODPA`](#odpa) | Depreciation areas (separate valuation views such as statutory and IFRS) |
| [`ODTP`](#odtp) | Depreciation types: method, rate and period rules |
| [`DTP1`](#dtp1) | Levels of the depreciation type |
| [`ODPP`](#odpp) | Depreciation type pools |
| [`ITM5`](#itm5) | Project history of the fixed asset |
| [`ITM6`](#itm6) | Distribution rule history of the fixed asset |
| [`ITM7`](#itm7) | Depreciation parameters of the fixed asset: useful life and start date |
| [`ITM8`](#itm8) | Beginning-of-year values of the fixed asset: cost and accumulated depreciation |
| [`ITM13`](#itm13) | Fixed asset attributes (freely defined fields) |
| [`ODPV`](#odpv) | Planned and posted depreciation per period |
| [`ODRN`](#odrn) | Depreciation run header |
| [`DRN1`](#drn1) | Journal entries of the depreciation run |
| [`DRN2`](#drn2) | Asset details of the depreciation run |
| [`OACQ`](#oacq) | Capitalization: document header |
| [`ACQ1`](#acq1) | Capitalization: document lines |
| [`OACD`](#oacd) | Capitalization credit memo: document header |
| [`ACD1`](#acd1) | Capitalization credit memo: document lines |
| [`OFTR`](#oftr) | Fixed asset transfer: document header |
| [`FTR1`](#ftr1) | Fixed asset transfer: document lines |
| [`ORTI`](#orti) | Retirement: document header |
| [`RTI1`](#rti1) | Retirement: document lines |
| [`OMDP`](#omdp) | Manual depreciation: document header |
| [`MDP1`](#mdp1) | Manual depreciation: document lines |
| [`OFAR`](#ofar) | Revaluation header |
| [`FAR1`](#far1) | Revaluation lines |
| [`OFIX`](#ofix) | Fixed asset transaction header: which document it came from |
| [`FIX1`](#fix1) | Fixed asset transactions: cost and depreciation changes |
| [`ACS1`](#acs1) | Settings of the asset class per depreciation area |
| [`ITM11`](#itm11) | Subperiod factors and usage quantity of the fixed asset |
| [`OFAA`](#ofaa) | Fixed asset attribute groups |
| [`FAA1`](#faa1) | Fields of the attribute group |
| [`OFAC`](#ofac) | Fixed asset parameter change header |
| [`FAC1`](#fac1) | Fixed asset parameter change: useful life, type and start date |
| [`ACQ2`](#acq2) | Capitalization: journal entries created per depreciation area |
| [`ACQ3`](#acq3) | Capitalization: line amounts per depreciation area |
| [`ACD2`](#acd2) | Capitalization credit memo: journal entries created per depreciation area |
| [`ACD3`](#acd3) | Capitalization credit memo: line amounts per depreciation area |
| [`FTR2`](#ftr2) | Fixed asset transfer: journal entries created per depreciation area |
| [`FTR3`](#ftr3) | Fixed asset transfer: line amounts per depreciation area |
| [`RTI2`](#rti2) | Retirement: journal entries created per depreciation area |
| [`RTI3`](#rti3) | Retirement: line amounts per depreciation area |
| [`MDP2`](#mdp2) | Manual depreciation: journal entries created per depreciation area |
| [`MDP3`](#mdp3) | Manual depreciation: line amounts per depreciation area |

## OACS

Asset classes

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Class code |
| `Name` | nvarchar | 100 | Class name |
| `AssetType` | char | 1 | Fixed asset type |
| `AttrGrp` | int |  | Attribute group |
| `LimitFrom` | numeric | 19,6 | Lower value limit |
| `LimitTo` | numeric | 19,6 | Upper value limit |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## OAGS

Asset groups

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 15 | Group code |
| `Descr` | nvarchar | 100 | Group description |

## OADG

Depreciation groups

**Primary key:** `Code *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 15 | Depreciation group code |
| `Descr` | nvarchar | 100 | Remarks or description |
| `Group` | nvarchar | 15 | Depreciation group |

## OADT

Asset account determination: which transaction posts to which G/L account

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 15 | Account determination code |
| `Descr` | nvarchar | 100 | Remarks or description |
| `BalanceAct` | nvarchar | 15 | Balance sheet account of the fixed asset |
| `ClrAcqAct` | nvarchar | 15 | Acquisition clearing account |
| `OrdDprAct` | nvarchar | 15 | Ordinary depreciation expense account |
| `OrdDprAcc` | nvarchar | 15 | Accumulated ordinary depreciation account |
| `UnpDprAct` | nvarchar | 15 | Unplanned depreciation expense account |
| `UnpDprAcc` | nvarchar | 15 | Accumulated unplanned depreciation account |
| `SpDprAct` | nvarchar | 15 | Special depreciation expense account |
| `SpDprAcc` | nvarchar | 15 | Accumulated special depreciation account |
| `RevResvAct` | nvarchar | 15 | Revaluation reserve account |
| `RevReAct` | nvarchar | 15 | Retirement revenue account |
| `SaRevNAct` | nvarchar | 15 | Sales revenue account (net method) |
| `ReExpNAct` | nvarchar | 15 | Retirement loss account (net method) |
| `ReRevNAct` | nvarchar | 15 | Retirement gain account (net method) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BalanceAct` | [`OACT`](01-finans.md#oact) | BalanceAct = AcctCode |
| `OrdDprAct` | [`OACT`](01-finans.md#oact) | OrdDprAct = AcctCode |
| `OrdDprAcc` | [`OACT`](01-finans.md#oact) | OrdDprAcc = AcctCode |

## ODPA

Depreciation areas (separate valuation views such as statutory and IFRS)

> The same asset can have a different value and useful life in each depreciation area. Select a single area in reports, otherwise the amounts are multiplied.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 15 | Depreciation area code |
| `Descr` | nvarchar | 100 | Remarks or description |
| `AreaType` | char | 1 | Type of the field or area |
| `MainArea` | char | 1 | Main posting area? |
| `DrvdArea` | nvarchar | 15 | Area it is derived from |
| `DirectDpr` | char | 1 | Direct depreciation? |
| `RetMeth` | char | 1 | Retirement method |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

## ODTP

Depreciation types: method, rate and period rules

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 15 | Depreciation type code |
| `Descr` | nvarchar | 100 | Remarks or description |
| `DprMeth` | nvarchar | 2 | Depreciation method |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `sCalcMeth` | nvarchar | 3 | Calculation method for straight-line depreciation |
| `sPercent` | numeric | 19,6 | Straight-line depreciation rate (%) |
| `dPercent` | numeric | 19,6 | Declining balance rate (%) |
| `dFactor` | numeric | 19,6 | Declining balance factor |
| `dAltDprTyp` | nvarchar | 15 | Depreciation type it switches to automatically |
| `DprTo` | numeric | 19,6 | Lowest value that can be reached |
| `InclSalv` | char | 1 | Include the salvage value? |
| `SalvPerc` | numeric | 19,6 | Salvage value rate (%) |
| `PerAcq` | nvarchar | 2 | Period rule on acquisition |
| `PerRet` | nvarchar | 2 | Period rule on retirement |
| `PoolID` | nvarchar | 2 | Depreciation type pool |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PoolID` | [`ODPP`](#odpp) | PoolID = Code |

## DTP1

Levels of the depreciation type

**Primary key:** `Code, Level *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 15 | Depreciation type code |
| `Level` | int |  | Level number |
| `Base` | nvarchar | 3 | Calculation base |
| `Years` | int |  | Number of years |
| `Percentage` | numeric | 19,6 | Percentage (%) |
| `Amount` | numeric | 19,6 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`ODTP`](#odtp) | Code = Code |

## ODPP

Depreciation type pools

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 2 | Pool code |
| `Descr` | nvarchar | 100 | Remarks or description |

## ITM5

Project history of the fixed asset

**Primary key:** `ItemCode, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `LineNum` | int |  | Line number |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## ITM6

Distribution rule history of the fixed asset

**Primary key:** `ItemCode, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `LineNum` | int |  | Line number |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |

## ITM7

Depreciation parameters of the fixed asset: useful life and start date

> There is one row per fiscal year (`PeriodCat`) and depreciation area.

**Primary key:** `ItemCode, PeriodCat, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `VisOrder` | int |  | Order of the line on screen |
| `DprStart` | datetime |  | Depreciation start |
| `DprEnd` | datetime |  | Depreciation end |
| `UsefulLife` | int |  | Useful life (months) |
| `RemainLife` | numeric | 19,6 | Remaining life (months) |
| `RemainDays` | numeric | 19,6 | Remaining life (days) |
| `DprType` | nvarchar | 15 | Depreciation type |
| `TotalUnits` | int |  | Total units over the useful life (for units-of-production depreciation) |
| `RemainUnit` | int |  | Remaining units |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `PeriodCat` | [`OACP`](01-finans.md#oacp) | PeriodCat = PeriodCat |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `DprType` | [`ODTP`](#odtp) | DprType = Code |

## ITM8

Beginning-of-year values of the fixed asset: cost and accumulated depreciation

> Transactions during the year are in `FIX1`; you need both for the current net book value.

**Primary key:** `ItemCode, PeriodCat, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `APC` | numeric | 19,6 | Acquisition and production cost |
| `APCHist` | numeric | 19,6 | Historical acquisition and production cost |
| `Quantity` | numeric | 19,6 | Asset quantity |
| `OrDpAcc` | numeric | 19,6 | Accumulated ordinary depreciation |
| `UnDpAcc` | numeric | 19,6 | Accumulated unplanned depreciation |
| `SpDpKey1` | nvarchar | 2 | Special depreciation key 1 |
| `SpDpAcc1` | numeric | 19,6 | Accumulated special depreciation 1 |
| `SalvageVal` | numeric | 19,6 | Salvage value |
| `WriteUpAcc` | numeric | 19,6 | Accumulated write-up |
| `AppreAcc` | numeric | 19,6 | Accumulated appreciation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `PeriodCat` | [`OACP`](01-finans.md#oacp) | PeriodCat = PeriodCat |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## ITM13

Fixed asset attributes (freely defined fields)

> Field names show the type: `Txt` text, `Int` integer, `Dt` date, `Am` amount, `Pr` price, `QTY` quantity. There are 64 attributes in total.

**Primary key:** `ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `AttriTxt1` | nvarchar | 100 | Text attribute 1; continues up to 32 |
| `AttriInt33` | int |  | Integer attribute 33 |
| `AttriDt43` | datetime |  | Date attribute 43 |
| `AttriAm48` | numeric | 19,6 | Amount attribute 48 |
| `AttriPr55` | numeric | 19,6 | Price attribute 55 |
| `AttriQTY60` | numeric | 19,6 | Quantity attribute 60 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## ODPV

Planned and posted depreciation per period

> Use it for the depreciation plan report. The posted amount is empty for periods that have not been posted.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `SubPeriod` | int |  | Subperiod |
| `FromDate` | datetime |  | Period start |
| `ToDate` | datetime |  | Period end |
| `OrdDprPlan` | numeric | 19,6 | Planned ordinary depreciation |
| `OrdDprPost` | numeric | 19,6 | Posted ordinary depreciation |
| `OrdDprAct` | numeric | 19,6 | Actual ordinary depreciation |
| `SpDprKey` | nvarchar | 2 | Special depreciation key |
| `SpDprPlan` | numeric | 19,6 | Planned special depreciation |
| `SpDprPost` | numeric | 19,6 | Posted special depreciation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## ODRN

Depreciation run header

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `Status` | char | 1 | Status |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `RefDate` | datetime |  | Posting date |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `PostPeriod` | int |  | Posted subperiod |
| `KeyDate` | datetime |  | Date up to which it was calculated |
| `NumOfJEs` | int |  | Number of journal entries created |
| `SumOfDpr` | numeric | 19,6 | Total depreciation |
| `SumByPro` | char | 1 | Sum by project? |
| `SumByDistr` | char | 1 | Sum by distribution rule? |
| `Remarks` | nvarchar | 32 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## DRN1

Journal entries of the depreciation run

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `AcctDtn` | nvarchar | 15 | Account determination code |
| `AssetClass` | nvarchar | 20 | Asset class |
| `TransId` | int |  | Internal number of the journal entry |
| `OrdDprAct` | nvarchar | 15 | Ordinary depreciation expense account |
| `OrdBalAct` | nvarchar | 15 | Ordinary depreciation balance sheet account |
| `OrdDprAmt` | numeric | 19,6 | Ordinary depreciation amount |
| `SpDprAct` | nvarchar | 15 | Special depreciation expense account |
| `SpBalAct` | nvarchar | 15 | Special depreciation balance sheet account |
| `SpDprAmt` | numeric | 19,6 | Special depreciation amount |
| `CancelId` | int |  | Internal number of the cancellation entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODRN`](#odrn) | DocEntry = DocEntry |
| `AcctDtn` | [`OADT`](#oadt) | AcctDtn = Code |
| `AssetClass` | [`OACS`](#oacs) | AssetClass = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |

## DRN2

Asset details of the depreciation run

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `AcctDtn` | nvarchar | 15 | Account determination code |
| `AssetClass` | nvarchar | 20 | Asset class |
| `OrdDprAmt` | numeric | 19,6 | Ordinary depreciation amount |
| `SpDprAmt` | numeric | 19,6 | Special depreciation amount |
| `RevReserve` | numeric | 19,6 | Revaluation reserve amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ODRN`](#odrn) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `AcctDtn` | [`OADT`](#oadt) | AcctDtn = Code |
| `AssetClass` | [`OACS`](#oacs) | AssetClass = Code |

## OACQ

Capitalization: document header

> Records that put the fixed asset into use or add value to it.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `PostDate` | datetime |  | Posting date |
| `DocDate` | datetime |  | Document date |
| `AssetDate` | datetime |  | Fixed asset value date |
| `DocStatus` | char | 1 | Document status * |
| `DocType` | nvarchar | 15 | Document type |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransId` | int |  | Internal number of the journal entry |
| `TransType` | nvarchar | 20 | Object type of the source document |
| `CreatedBy` | int |  | Internal number of the base document |
| `Currency` | nvarchar | 3 | Currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `CancelDate` | datetime |  | Cancellation date |
| `Reference` | nvarchar | 32 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `ObjType` | nvarchar | 20 | Object type code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## ACQ1

Capitalization: document lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `NewItemCod` | nvarchar | 50 | New fixed asset code (in transfers) |
| `NewAstCls` | nvarchar | 20 | New asset class (in transfers) |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Quantity` | numeric | 19,6 | Quantity |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Line amount (system currency) |
| `APC` | numeric | 19,6 | Acquisition and production cost |
| `Partial` | char | 1 | Partial transaction? |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransType` | nvarchar | 4 | Transaction type |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OACQ`](#oacq) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | NewItemCod = ItemCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OACD

Capitalization credit memo: document header

> Reduces the capitalized amount.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `PostDate` | datetime |  | Posting date |
| `DocDate` | datetime |  | Document date |
| `AssetDate` | datetime |  | Fixed asset value date |
| `DocStatus` | char | 1 | Document status * |
| `DocType` | nvarchar | 15 | Document type |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransId` | int |  | Internal number of the journal entry |
| `TransType` | nvarchar | 20 | Object type of the source document |
| `CreatedBy` | int |  | Internal number of the base document |
| `Currency` | nvarchar | 3 | Currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `CancelDate` | datetime |  | Cancellation date |
| `Reference` | nvarchar | 32 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `ObjType` | nvarchar | 20 | Object type code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## ACD1

Capitalization credit memo: document lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `NewItemCod` | nvarchar | 50 | New fixed asset code (in transfers) |
| `NewAstCls` | nvarchar | 20 | New asset class (in transfers) |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Quantity` | numeric | 19,6 | Quantity |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Line amount (system currency) |
| `APC` | numeric | 19,6 | Acquisition and production cost |
| `Partial` | char | 1 | Partial transaction? |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransType` | nvarchar | 4 | Transaction type |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OACD`](#oacd) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | NewItemCod = ItemCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OFTR

Fixed asset transfer: document header

> Created when the class of the asset changes or when value moves from one asset to another.

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `PostDate` | datetime |  | Posting date |
| `DocDate` | datetime |  | Document date |
| `AssetDate` | datetime |  | Fixed asset value date |
| `DocStatus` | char | 1 | Document status * |
| `DocType` | nvarchar | 15 | Document type |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransId` | int |  | Internal number of the journal entry |
| `TransType` | nvarchar | 20 | Object type of the source document |
| `CreatedBy` | int |  | Internal number of the base document |
| `Currency` | nvarchar | 3 | Currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `CancelDate` | datetime |  | Cancellation date |
| `Reference` | nvarchar | 32 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `ObjType` | nvarchar | 20 | Object type code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## FTR1

Fixed asset transfer: document lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `NewItemCod` | nvarchar | 50 | New fixed asset code (in transfers) |
| `NewAstCls` | nvarchar | 20 | New asset class (in transfers) |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Quantity` | numeric | 19,6 | Quantity |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Line amount (system currency) |
| `APC` | numeric | 19,6 | Acquisition and production cost |
| `Partial` | char | 1 | Partial transaction? |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransType` | nvarchar | 4 | Transaction type |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OFTR`](#oftr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | NewItemCod = ItemCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## ORTI

Retirement: document header

> Assets written off by sale or scrapping.

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `PostDate` | datetime |  | Posting date |
| `DocDate` | datetime |  | Document date |
| `AssetDate` | datetime |  | Fixed asset value date |
| `DocStatus` | char | 1 | Document status * |
| `DocType` | nvarchar | 15 | Document type |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransId` | int |  | Internal number of the journal entry |
| `TransType` | nvarchar | 20 | Object type of the source document |
| `CreatedBy` | int |  | Internal number of the base document |
| `Currency` | nvarchar | 3 | Currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `CancelDate` | datetime |  | Cancellation date |
| `Reference` | nvarchar | 32 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `ObjType` | nvarchar | 20 | Object type code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## RTI1

Retirement: document lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `NewItemCod` | nvarchar | 50 | New fixed asset code (in transfers) |
| `NewAstCls` | nvarchar | 20 | New asset class (in transfers) |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Quantity` | numeric | 19,6 | Quantity |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Line amount (system currency) |
| `APC` | numeric | 19,6 | Acquisition and production cost |
| `Partial` | char | 1 | Partial transaction? |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransType` | nvarchar | 4 | Transaction type |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORTI`](#orti) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | NewItemCod = ItemCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OMDP

Manual depreciation: document header

> Unplanned or special depreciation entries.

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `PostDate` | datetime |  | Posting date |
| `DocDate` | datetime |  | Document date |
| `AssetDate` | datetime |  | Fixed asset value date |
| `DocStatus` | char | 1 | Document status * |
| `DocType` | nvarchar | 15 | Document type |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransId` | int |  | Internal number of the journal entry |
| `TransType` | nvarchar | 20 | Object type of the source document |
| `CreatedBy` | int |  | Internal number of the base document |
| `Currency` | nvarchar | 3 | Currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Document total including tax (system currency) |
| `CancelDate` | datetime |  | Cancellation date |
| `Reference` | nvarchar | 32 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `ObjType` | nvarchar | 20 | Object type code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## MDP1

Manual depreciation: document lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `NewItemCod` | nvarchar | 50 | New fixed asset code (in transfers) |
| `NewAstCls` | nvarchar | 20 | New asset class (in transfers) |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Quantity` | numeric | 19,6 | Quantity |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Line amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Line amount (system currency) |
| `APC` | numeric | 19,6 | Acquisition and production cost |
| `Partial` | char | 1 | Partial transaction? |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransType` | nvarchar | 4 | Transaction type |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OMDP`](#omdp) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | NewItemCod = ItemCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OFAR

Revaluation header

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `PostDate` | datetime |  | Posting date |
| `AssetDate` | datetime |  | Revaluation date |
| `DocDate` | datetime |  | Document date |
| `Ref` | nvarchar | 32 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransId` | int |  | Internal number of the journal entry |
| `RevalPerc` | numeric | 19,6 | Revaluation rate (%) |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## FAR1

Revaluation lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `NBV` | numeric | 19,6 | Net book value |
| `New_NBV` | numeric | 19,6 | New net book value |
| `RevalPerc` | numeric | 19,6 | Revaluation rate (%) |
| `Remarks` | nvarchar | 100 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OFAR`](#ofar) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## OFIX

Fixed asset transaction header: which document it came from

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SrcObjType` | nvarchar | 20 | Object type of the source document |
| `SrcObjAbs` | int |  | Internal number of the base document |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `CancelDate` | datetime |  | Cancellation date |

## FIX1

Fixed asset transactions: cost and depreciation changes

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `PostPeriod` | int |  | Posted subperiod |
| `RefDate` | datetime |  | Posting date |
| `TransType` | nvarchar | 4 | Transaction type (such as acquisition, depreciation, transfer or retirement) |
| `APC` | numeric | 19,6 | Change in acquisition and production cost |
| `OrdDpr` | numeric | 19,6 | Ordinary depreciation |
| `UnpDpr` | numeric | 19,6 | Unplanned depreciation |
| `SpDprKey1` | nvarchar | 2 | Special depreciation key 1 |
| `SpDpr1` | numeric | 19,6 | Special depreciation 1 |
| `Qty` | numeric | 19,6 | Quantity |
| `TransAmnt` | numeric | 19,6 | Transaction amount |
| `DprType` | nvarchar | 15 | New depreciation type |
| `DprDate` | datetime |  | New depreciation start |
| `RemLife` | int |  | New remaining life |
| `UsefulLife` | int |  | New useful life |
| `SalvageVal` | numeric | 19,6 | New salvage value |
| `RecvAsst` | nvarchar | 50 | Receiving fixed asset code (in transfers) |
| `RetirDate` | datetime |  | Retirement date |
| `NewAstCls` | nvarchar | 20 | New asset class |
| `WriteUp` | numeric | 19,6 | Write-up |
| `Appr` | numeric | 19,6 | Appreciation |
| `Remark` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OFIX`](#ofix) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `RecvAsst` | [`OITM`](05-stok.md#oitm) | RecvAsst = ItemCode |

## ACS1

Settings of the asset class per depreciation area

> When a new asset is created, the useful life and depreciation type come from here.

**Primary key:** `Code, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Class code |
| `LineNum` | int |  | Line number |
| `DprAreaID` | nvarchar | 15 | Depreciation area |
| `AcctDtn` | nvarchar | 15 | Account determination code |
| `DprTypID` | nvarchar | 15 | Depreciation type |
| `UseLife` | int |  | Useful life (months) |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OACS`](#oacs) | Code = Code |
| `DprAreaID` | [`ODPA`](#odpa) | DprAreaID = Code |
| `AcctDtn` | [`OADT`](#oadt) | AcctDtn = Code |
| `DprTypID` | [`ODTP`](#odtp) | DprTypID = Code |

## ITM11

Subperiod factors and usage quantity of the fixed asset

**Primary key:** `ItemCode, PeriodCat, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `VisOrder` | int |  | Order of the line on screen |
| `DprSt` | char | 1 | Depreciation status |
| `factor` | numeric | 19,6 | Period factor |
| `ActualUnit` | int |  | Actual units produced |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## OFAA

Fixed asset attribute groups

**Primary key:** `Code *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Group code |
| `Name` | nvarchar | 100 | Group name |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

## FAA1

Fields of the attribute group

**Primary key:** `Code, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Group code |
| `LineNum` | int |  | Line number |
| `AttrID` | int |  | Attribute number (order of the field in the `ITM13` table) |
| `AttrName` | nvarchar | 100 | Attribute name |
| `FieldType` | char | 1 | Type of the field or area |
| `DefaultVal` | nvarchar | 100 | Default value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OFAA`](#ofaa) | Code = Code |

## OFAC

Fixed asset parameter change header

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Fixed asset code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## FAC1

Fixed asset parameter change: useful life, type and start date

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `LineNum` | int |  | Line number |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransType` | nvarchar | 4 | Transaction type |
| `OldDprType` | nvarchar | 15 | Old depreciation type |
| `NewDprType` | nvarchar | 15 | New depreciation type |
| `OldUsfLife` | int |  | Old useful life |
| `NewUsfLife` | int |  | New useful life |
| `OldDprDate` | datetime |  | Old depreciation start |
| `NewDprDate` | datetime |  | New depreciation start |
| `OldSalVal` | numeric | 19,6 | Old salvage value |
| `NewSalVal` | numeric | 19,6 | New salvage value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OFAC`](#ofac) | AbsEntry = AbsEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `OldDprType` | [`ODTP`](#odtp) | OldDprType = Code |
| `NewDprType` | [`ODTP`](#odtp) | NewDprType = Code |

## ACQ2

Capitalization: journal entries created per depreciation area

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransNum` | int |  | Internal number of the journal entry created |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransNum1` | int |  | Internal number of the cancellation entry |
| `JrnlMemo1` | nvarchar | 50 | Cancellation entry remarks |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OACQ`](#oacq) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | TransNum1 = TransId |

## ACQ3

Capitalization: line amounts per depreciation area

**Primary key:** `DocEntry, ItemLine, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemLine` | int |  | Number of the document line |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `Total` | numeric | 19,6 | Amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Amount (system currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OACQ`](#oacq) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## ACD2

Capitalization credit memo: journal entries created per depreciation area

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransNum` | int |  | Internal number of the journal entry created |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransNum1` | int |  | Internal number of the cancellation entry |
| `JrnlMemo1` | nvarchar | 50 | Cancellation entry remarks |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OACD`](#oacd) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | TransNum1 = TransId |

## ACD3

Capitalization credit memo: line amounts per depreciation area

**Primary key:** `DocEntry, ItemLine, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemLine` | int |  | Number of the document line |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `Total` | numeric | 19,6 | Amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Amount (system currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OACD`](#oacd) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## FTR2

Fixed asset transfer: journal entries created per depreciation area

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransNum` | int |  | Internal number of the journal entry created |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransNum1` | int |  | Internal number of the cancellation entry |
| `JrnlMemo1` | nvarchar | 50 | Cancellation entry remarks |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OFTR`](#oftr) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | TransNum1 = TransId |

## FTR3

Fixed asset transfer: line amounts per depreciation area

**Primary key:** `DocEntry, ItemLine, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemLine` | int |  | Number of the document line |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `Total` | numeric | 19,6 | Amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Amount (system currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OFTR`](#oftr) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## RTI2

Retirement: journal entries created per depreciation area

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransNum` | int |  | Internal number of the journal entry created |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransNum1` | int |  | Internal number of the cancellation entry |
| `JrnlMemo1` | nvarchar | 50 | Cancellation entry remarks |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORTI`](#orti) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | TransNum1 = TransId |

## RTI3

Retirement: line amounts per depreciation area

**Primary key:** `DocEntry, ItemLine, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemLine` | int |  | Number of the document line |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `Total` | numeric | 19,6 | Amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Amount (system currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`ORTI`](#orti) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |

## MDP2

Manual depreciation: journal entries created per depreciation area

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `TransNum` | int |  | Internal number of the journal entry created |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransNum1` | int |  | Internal number of the cancellation entry |
| `JrnlMemo1` | nvarchar | 50 | Cancellation entry remarks |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OMDP`](#omdp) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | TransNum1 = TransId |

## MDP3

Manual depreciation: line amounts per depreciation area

**Primary key:** `DocEntry, ItemLine, DprArea *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemLine` | int |  | Number of the document line |
| `DprArea` | nvarchar | 15 | Depreciation area |
| `Total` | numeric | 19,6 | Amount (local currency) |
| `TotalFrgn` | numeric | 19,6 | Amount (foreign currency) |
| `TotalSys` | numeric | 19,6 | Amount (system currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OMDP`](#omdp) | DocEntry = DocEntry |
| `DprArea` | [`ODPA`](#odpa) | DprArea = Code |
