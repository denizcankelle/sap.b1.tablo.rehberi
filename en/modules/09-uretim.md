# Production and MRP

[← Home](../README.md) · [Türkçe](../../moduller/09-uretim.md) · 36 tables

| Table | Description |
|---|---|
| [`OITT`](#oitt) | Bill of materials (BOM) header |
| [`ITT1`](#itt1) | BOM components |
| [`ITT2`](#itt2) | Route stages of the BOM |
| [`OWOR`](#owor) | Production order header |
| [`WOR1`](#wor1) | Components and resources of the production order |
| [`WOR2`](#wor2) | Sales orders linked to the production order |
| [`WOR4`](#wor4) | Route stages of the production order |
| [`WOR5`](#wor5) | Related documents of the production order |
| [`ORST`](#orst) | Route stage definitions |
| [`ORSC`](#orsc) | Resources: machines, labor and other production resources |
| [`RSC1`](#rsc1) | Warehouses of the resource |
| [`RSC2`](#rsc2) | Prices of the resource |
| [`RSC4`](#rsc4) | Employees linked to the resource |
| [`RSC6`](#rsc6) | Daily capacity of the resource |
| [`ORSB`](#orsb) | Resource groups |
| [`ORSG`](#orsg) | Names of the resource properties |
| [`ORCJ`](#orcj) | Resource capacity transactions |
| [`OWKO`](#owko) | Work instructions (old production structure) |
| [`WKO1`](#wko1) | Items of the work instruction |
| [`OMSN`](#omsn) | MRP scenarios |
| [`MSN1`](#msn1) | Warehouses of the MRP scenario |
| [`MSN2`](#msn2) | Period totals of the MRP result |
| [`MSN3`](#msn3) | Source documents of the MRP result (pegging) |
| [`MSN4`](#msn4) | Planning data of the items in the MRP scenario |
| [`MSN5`](#msn5) | Documents selected in the MRP scenario |
| [`ORCM`](#orcm) | MRP order recommendations |
| [`OFCT`](#ofct) | Sales forecast header |
| [`FCT1`](#fct1) | Sales forecast lines |
| [`WOR3`](#wor3) | Distribution of variances to stock at production order closing |
| [`RSC3`](#rsc3) | Fixed assets linked to the resource |
| [`RSC5`](#rsc5) | Preferred vendors of the resource |
| [`ORTL`](#ortl) | Transactions of production resources (machines, labor) |
| [`RTL1`](#rtl1) | Cost components of the resource transaction |
| [`ODRC`](#odrc) | Advanced account determination criteria for resources |
| [`OGRS`](#ogrs) | Advanced account determination rules for resources |
| [`ODPH`](#odph) | Demand planning templates |

## OITT

Bill of materials (BOM) header

> The BOM code is the code of the parent item. The quantity field in the header is spelled `Qauntity`; the typo is in SAP's own table.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 50 | Parent item code |
| `Name` | nvarchar | 100 | BOM name |
| `TreeType` | char | 1 | BOM type (P: Production, S: Sales, A: Assembly, T: Template) |
| `Qauntity` | numeric | 19,6 | Parent item quantity of the BOM |
| `ToWH` | nvarchar | 8 | Warehouse that receives the product |
| `PriceList` | smallint |  | Price list number |
| `PlAvgSize` | numeric | 19,6 | Planned average production size |
| `HideComp` | char | 1 | Hide the components on the document? (Y: Yes, N: No) |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OITM`](05-stok.md#oitm) | Code = ItemCode |
| `ToWH` | [`OWHS`](05-stok.md#owhs) | ToWH = WhsCode |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## ITT1

BOM components

> Requirement per unit: `ITT1.Quantity / OITT.Qauntity`.

**Primary key:** `Father, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Father` | nvarchar | 50 | Parent item code |
| `ChildNum` | int |  | Number of the component line |
| `VisOrder` | int |  | Order of the line on screen |
| `Type` | int |  | Component type (4: Item, 290: Resource, -18: Text) * |
| `Code` | nvarchar | 50 | Component code |
| `ItemName` | nvarchar |  | Component name |
| `Quantity` | numeric | 19,6 | Component quantity |
| `AddQuantit` | numeric | 19,6 | Additional quantity |
| `Uom` | nvarchar | 100 | Unit of measure |
| `Warehouse` | nvarchar | 8 | Warehouse code |
| `IssueMthd` | char | 1 | Issue method (M: Manual, B: Backflush) |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `PriceList` | smallint |  | Price list number |
| `WipActCode` | nvarchar | 15 | WIP account |
| `StageId` | int |  | Route stage |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `LineText` | ntext |  | Line text |
| `Comment` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Father` | [`OITT`](#oitt) | Father = Code |
| `Code` | [`OITM`](05-stok.md#oitm) | Code = ItemCode, Type = 4 |
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | Warehouse = WhsCode |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |
| `WipActCode` | [`OACT`](01-finans.md#oact) | WipActCode = AcctCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## ITT2

Route stages of the BOM

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Father` | nvarchar | 50 | Parent item code |
| `StageId` | int |  | Stage number |
| `SeqNum` | int |  | Stage order |
| `StgEntry` | int |  | Internal number of the route stage definition |
| `Name` | nvarchar | 100 | Stage name |
| `WaitDays` | numeric | 19,6 | Waiting time (days) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Father` | [`OITT`](#oitt) | Father = Code |
| `StgEntry` | [`ORST`](#orst) | StgEntry = AbsEntry |

## OWOR

Production order header

> Issues for production are made with `OIGE`/`IGE1` and receipts from production with `OIGN`/`IGN1`; in both, `BaseType = 202` and `BaseEntry` is the internal number of the production order.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `ItemCode` | nvarchar | 50 | Code of the item produced |
| `ProdName` | nvarchar | 100 | Name of the item produced |
| `Type` | char | 1 | Order type (S: Standard, P: Special, D: Disassembly) |
| `Status` | char | 1 | Status (P: Planned, R: Released, L: Closed, C: Canceled) |
| `PlannedQty` | numeric | 19,6 | Planned quantity |
| `CmpltQty` | numeric | 19,6 | Completed quantity |
| `RjctQty` | numeric | 19,6 | Rejected quantity |
| `PostDate` | datetime |  | Order date |
| `StartDate` | datetime |  | Start date |
| `DueDate` | datetime |  | End (due) date |
| `RlsDate` | datetime |  | Release date |
| `CloseDate` | datetime |  | Closing date |
| `Warehouse` | nvarchar | 8 | Warehouse that receives the product |
| `Uom` | nvarchar | 100 | Unit of measure |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `OriginType` | char | 1 | Origin of the order (M: Manual, R: MRP, S: Sales order, U: Upgrade, P: Production order) |
| `OriginAbs` | int |  | Internal number of the base document |
| `OriginNum` | int |  | Number of the source document |
| `CardCode` | nvarchar | 15 | Customer code |
| `Priority` | smallint |  | Priority |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransId` | int |  | Internal number of the journal entry |
| `PickRmrk` | nvarchar | 254 | Picking remarks |
| `CreateDate` | datetime |  | Creation date |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `LineDirty` | int |  | Lines changed? |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `LogInstanc` | int |  | Change log instance number |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `UpdateDate` | datetime |  | Date of the last change |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `SysCloseDt` | datetime |  | Date closed by the system |
| `SysCloseTm` | smallint |  | Time closed by the system |
| `CloseVerNm` | nvarchar | 11 | Program version that closed it |
| `ObjType` | nvarchar | 20 | Object type code |
| `RouDatCalc` | char | 1 | Method of calculating the route dates |
| `UpdAlloc` | char | 1 | Update the resource allocation? |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `SAPPassprt` | ntext |  | Technical tracing data (SAP Passport) |
| `AtcEntry` | int |  | Record number of the attachments |
| `Attachment` | ntext |  | Attachment path |
| `ReopOriDoc` | char |  | Should the return reopen the source order? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | Warehouse = WhsCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `OriginAbs` | [`ORDR`](03-satis.md#ordr) | OriginAbs = DocEntry, OriginType = 'S' |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## WOR1

Components and resources of the production order

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `VisOrder` | int |  | Order of the line on screen |
| `ItemType` | int |  | Line type (4: Item, 290: Resource, -18: Text) * |
| `ItemCode` | nvarchar | 50 | Component or resource code |
| `ItemName` | nvarchar |  | Component name |
| `BaseQty` | numeric | 19,6 | Quantity per unit of product |
| `PlannedQty` | numeric | 19,6 | Planned quantity |
| `IssuedQty` | numeric | 19,6 | Issued quantity |
| `AdditQty` | numeric | 19,6 | Additional quantity |
| `IssueType` | char | 1 | Issue method (M: Manual, B: Backflush) |
| `wareHouse` | nvarchar | 8 | Warehouse code |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `StageId` | int |  | Route stage |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `Status` | char | 1 | Line status |
| `WipActCode` | nvarchar | 15 | WIP account |
| `CompTotal` | numeric | 19,6 | Total cost of the component |
| `PickStatus` | char | 1 | Picking status |
| `ReleaseQty` | numeric | 19,6 | Quantity released for picking |
| `PickQty` | numeric | 19,6 | Picked quantity |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `LineText` | ntext |  | Line text |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `LocCode` | int |  | Location code |
| `LogInstanc` | int |  | Change log instance number |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `PickIdNo` | int |  | Pick list number |
| `ResAlloc` | char | 1 | Resource allocation method (such as S: On the start date, D: On the end date, F: Forward from the start date) |
| `BaseQtyNum` | numeric | 19,6 | Numerator of the base quantity |
| `BaseQtyDen` | numeric | 19,6 | Denominator of the base quantity |
| `ReqDays` | numeric | 19,6 | Number of days required |
| `RtCalcProp` | numeric | 19,6 | Route calculation ratio |
| `PoDocType` | int |  | Type of the linked purchasing document |
| `PoDocNum` | int |  | Number of the linked purchasing document |
| `PoDocEntry` | int |  | Internal number of the linked purchasing document |
| `PoLineNum` | int |  | Line number of the purchase order created |
| `PoQuantity` | numeric |  | Quantity in the linked purchasing document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode, ItemType = 4 |
| `wareHouse` | [`OWHS`](05-stok.md#owhs) | wareHouse = WhsCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | OcrCode5 = OcrCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## WOR2

Sales orders linked to the production order

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BaseEntry` | int |  | Internal number of the sales order |
| `BaseNum` | int |  | Sales order number |
| `BaseLine` | int |  | Line number of the sales order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | DocEntry = DocEntry |
| `BaseEntry` | [`ORDR`](03-satis.md#ordr) | BaseEntry = DocEntry |

## WOR4

Route stages of the production order

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `StageId` | int |  | Stage number |
| `SeqNum` | int |  | Stage order |
| `StgEntry` | int |  | Internal number of the route stage definition |
| `Name` | nvarchar | 100 | Stage name |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `Status` | char | 1 | Stage status |
| `ReqDays` | numeric | 19,6 | Days required |
| `WaitDays` | numeric | 19,6 | Waiting time (days) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | DocEntry = DocEntry |
| `StgEntry` | [`ORST`](#orst) | StgEntry = AbsEntry |

## WOR5

Related documents of the production order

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
| `Remark` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | DocEntry = DocEntry |

## ORST

Route stage definitions

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 50 | Code |
| `Desc` | nvarchar | 100 | Remarks or description |

## ORSC

Resources: machines, labor and other production resources

**Primary key:** `ResCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `VisResCode` | nvarchar | 50 | Resource code shown on screen |
| `ResName` | nvarchar | 100 | Resource name |
| `FrgnName` | nvarchar | 100 | Name in the foreign language |
| `ResType` | char | 1 | Resource type (M: Machine, L: Labor, O: Other) * |
| `ResGrpCod` | smallint |  | Resource group number |
| `UnitOfMsr` | nvarchar | 100 | Unit of measure |
| `CodeBars` | nvarchar | 254 | Bar code |
| `IssueMthd` | char | 1 | Issue method (M: Manual, B: Backflush) |
| `StdCost1` | numeric | 19,6 | Standard cost 1 |
| `StdCost2` | numeric | 19,6 | Standard cost 2 |
| `StdCost3` | numeric | 19,6 | Standard cost 3 |
| `DfltWH` | nvarchar | 8 | Default warehouse |
| `CardCode` | nvarchar | 15 | Preferred vendor |
| `validFor` | char | 1 | Active? (Y: Yes, N: No) |
| `frozenFor` | char | 1 | Inactive? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResGrpCod` | [`ORSB`](#orsb) | ResGrpCod = ResGrpCod |
| `DfltWH` | [`OWHS`](05-stok.md#owhs) | DfltWH = WhsCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## RSC1

Warehouses of the resource

**Primary key:** `ResCode, WhsCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## RSC2

Prices of the resource

**Primary key:** `ResCode, PriceList *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `PriceList` | int |  | Price list number |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |

## RSC4

Employees linked to the resource

**Primary key:** `ResCode, EmpID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `EmpID` | nvarchar | 11 | Employee number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `EmpID` | [`OHEM`](15-insan-kaynaklari.md#ohem) | EmpID = empID |

## RSC6

Daily capacity of the resource

**Primary key:** `ResCode, WeekDay *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `WeekDay` | int |  | Day of the week |
| `CapFactor1` | numeric | 19,6 | Capacity factor 1 |
| `CapFactor2` | numeric | 19,6 | Capacity factor 2 |
| `CapFactor3` | numeric | 19,6 | Capacity factor 3 |
| `CapFactor4` | numeric | 19,6 | Capacity factor 4 |
| `CapTotal` | numeric | 19,6 | Total daily capacity |
| `SngRunCap` | numeric | 19,6 | Capacity of a single run |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |

## ORSB

Resource groups

**Primary key:** `ResGrpCod`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResGrpCod` | smallint |  | Resource group number |
| `ResGrpNam` | nvarchar | 20 | Resource group name |
| `ResType` | char | 1 | Resource type (M: Machine, L: Labor, O: Other) * |
| `CostName1` | nvarchar | 254 | Name of standard cost 1 |
| `CostVal1` | numeric | 19,6 | Amount of standard cost 1 |
| `CostName2` | nvarchar | 254 | Name of standard cost 2 |
| `CostVal2` | numeric | 19,6 | Amount of standard cost 2 |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## ORSG

Names of the resource properties

**Primary key:** `ResTypCod`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResTypCod` | smallint |  | Property number |
| `ResGrpNam` | nvarchar | 50 | Property name |

## ORCJ

Resource capacity transactions

**Primary key:** `Id *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | int |  | Internal number of the transaction |
| `ResCode` | nvarchar | 50 | Resource code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `CapDate` | datetime |  | Capacity date |
| `CapType` | char | 1 | Capacity type (such as internal, ordered, committed or consumed) |
| `Capacity` | numeric | 19,6 | Capacity quantity |
| `SrcObjType` | int |  | Object type of the source document |
| `SrcAbsEnt` | int |  | Internal number of the base document |
| `SrcLine` | int |  | Line number of the base document |
| `Memo` | ntext |  | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## OWKO

Work instructions (old production structure)

> This is the old structure used before production orders. New records are in `OWOR`.

**Primary key:** `OrderNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderNum` | int |  | Work instruction number |
| `Status` | char | 1 | Status |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `OrderDate` | datetime |  | Instruction date |
| `ProdctDate` | datetime |  | Manufacturing date |
| `ExpFinishD` | datetime |  | Expected end date |
| `FinishDate` | datetime |  | End date |
| `CardCode` | nvarchar | 15 | Business partner code |
| `Memo` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## WKO1

Items of the work instruction

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderNum` | int |  | Work instruction number |
| `LineID` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Descript` | nvarchar | 100 | Remarks or description |
| `Quantity` | numeric | 19,6 | Quantity |
| `Price` | numeric | 19,6 | Unit price |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `ProdUpgNum` | int |  | Production order it was converted to * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderNum` | [`OWKO`](#owko) | OrderNum = OrderNum |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## OMSN

MRP scenarios

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `MsnCode` | nvarchar | 30 | Scenario code |
| `Descr` | nvarchar | 100 | Scenario name |
| `StartDate` | datetime |  | Planning start |
| `EndDate` | datetime |  | Planning end |
| `GrpPeriods` | char | 1 | Planning period (day, week, month) |
| `PeriodsLen` | int |  | Period length |
| `MaxLdTime` | int |  | Longest lead time |
| `ExistStock` | char | 1 | Include existing stock? (Y: Yes, N: No) |
| `PurchOrder` | char | 1 | Include purchase orders? (Y: Yes, N: No) |
| `SalesOrder` | char | 1 | Include sales orders? (Y: Yes, N: No) |
| `WorkOrder` | char | 1 | Include production orders? (Y: Yes, N: No) |
| `MinStckLvl` | char | 1 | Include the minimum inventory level? (Y: Yes, N: No) |
| `FCTAbs` | int |  | Internal number of the forecast |
| `Simulation` | char | 1 | Simulation? (Y: Yes, N: No) |
| `LastExecDa` | datetime |  | Date of the last run |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FCTAbs` | [`OFCT`](#ofct) | FCTAbs = AbsID |

## MSN1

Warehouses of the MRP scenario

**Primary key:** `AbsEntry, WhsCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the scenario |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `ReqSel` | char | 1 | Selected for requirements? (Y: Yes, N: No) |
| `InvtSel` | char | 1 | Selected for inventory? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | AbsEntry = AbsEntry |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## MSN2

Period totals of the MRP result

**Primary key:** `AbsEntry, ItemCode, PeriodID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the scenario |
| `ItemCode` | nvarchar | 50 | Item code |
| `PeriodID` | int |  | Period number |
| `Initial` | numeric | 19,6 | Stock at the start of the period |
| `InStock` | numeric | 19,6 | Receipts in the period |
| `OutStock` | numeric | 19,6 | Issues in the period |
| `Requests` | numeric | 19,6 | Recommended quantity |
| `Final` | numeric | 19,6 | Stock at the end of the period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## MSN3

Source documents of the MRP result (pegging)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the scenario |
| `ItemCode` | nvarchar | 50 | Item code |
| `PeriodID` | int |  | Period number |
| `LineID` | int |  | Line number |
| `Quantity` | numeric | 19,6 | Quantity |
| `BaseObj` | nvarchar | 20 | Object type of the source document |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `BaseDocNum` | nvarchar | 16 | Number of the source document |
| `BaseDue` | datetime |  | Date of the source document |
| `ParentCode` | nvarchar | 50 | Parent item code |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `WhsCode` | nvarchar | 8 | Warehouse code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## MSN4

Planning data of the items in the MRP scenario

**Primary key:** `AbsEntry, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the scenario |
| `ItemCode` | nvarchar | 50 | Item code |
| `Selected` | char | 1 | Selected? (Y: Yes, N: No) |
| `Interval` | smallint |  | Order interval |
| `Multiple` | numeric | 19,6 | Order multiple |
| `MinORdrQty` | numeric | 19,6 | Minimum order quantity |
| `LeadTime` | int |  | Lead time (days) |
| `prcrmntMtd` | char | 1 | Procurement method (B: Buy, M: Make) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## MSN5

Documents selected in the MRP scenario

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the scenario |
| `DocType` | nvarchar | 20 | Object type of the document |
| `DocEntry` | int |  | Internal number of the document (record key) |
| `Selected` | char | 1 | Selected? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | AbsEntry = AbsEntry |

## ORCM

MRP order recommendations

> Recommendations saved in the MRP wizard. The `Status` field shows which ones were converted to orders.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `Quantity` | numeric | 19,6 | Recommended quantity |
| `Warehouse` | nvarchar | 8 | Warehouse code |
| `OrderType` | char | 1 | Recommended document type (such as P: Purchase order, R: Production order) * |
| `ReleasDate` | datetime |  | Order release date |
| `DueDate` | datetime |  | Requirement date |
| `Status` | char | 1 | Status |
| `CardCode` | nvarchar | 15 | Vendor code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | Warehouse = WhsCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## OFCT

Sales forecast header

**Primary key:** `AbsID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsID` | int |  | Internal number of the forecast |
| `Code` | nvarchar | 16 | Forecast code |
| `Name` | nvarchar | 100 | Forecast name |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `FormView` | char | 1 | View (daily, weekly, monthly) |

## FCT1

Sales forecast lines

**Primary key:** `AbsID, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsID` | int |  | Internal number of the forecast |
| `LineID` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Date` | datetime |  | Forecast date |
| `Quantity` | numeric | 19,6 | Forecast quantity |
| `WhsCode` | nvarchar | 8 | Warehouse code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsID` | [`OFCT`](#ofct) | AbsID = AbsID |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |

## WOR3

Distribution of variances to stock at production order closing

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `LayerID` | int |  | Inventory layer number |
| `Quantity` | numeric | 19,6 | Quantity |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `RToStock` | numeric | 19,6 | Amount posted to stock |
| `RToStockSc` | numeric | 19,6 | Amount posted to stock (system currency) |
| `IVLTransSe` | int |  | Number of the inventory valuation transaction |
| `SnbAbsEnt` | int |  | Internal number of the serial or batch record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | DocEntry = DocEntry |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `IVLTransSe` | [`OIVL`](05-stok.md#oivl) | IVLTransSe = TransSeq |

## RSC3

Fixed assets linked to the resource

**Primary key:** `ResCode, ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `ItemCode` | nvarchar | 50 | Fixed asset code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## RSC5

Preferred vendors of the resource

**Primary key:** `ResCode, VendorCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Resource code |
| `VendorCode` | nvarchar | 15 | Vendor code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | VendorCode = CardCode |

## ORTL

Transactions of production resources (machines, labor)

> It is the resource counterpart of the inventory transactions of items.

**Primary key:** `LogEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LogEntry` | int |  | Transaction number |
| `ResCode` | nvarchar | 50 | Resource code |
| `DocType` | int |  | Object type of the document |
| `DocEntry` | int |  | Internal number of the document |
| `DocNum` | nvarchar | 11 | Document number |
| `DocLine` | int |  | Line number of the document |
| `BaseType` | int |  | Object type of the source document |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `LocCode` | nvarchar | 8 | Warehouse code |
| `PostDate` | datetime |  | Posting date |
| `DocQty` | numeric | 19,6 | Quantity |
| `OpenQty` | numeric | 19,6 | Open quantity |
| `Price` | numeric | 19,6 | Unit cost |
| `LineTotal` | numeric | 19,6 | Line amount (local currency) |
| `StgSeqNum` | int |  | Order of the production stage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `LocCode` | [`OWHS`](05-stok.md#owhs) | LocCode = WhsCode |

## RTL1

Cost components of the resource transaction

**Primary key:** `LogEntry, StdCostNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LogEntry` | int |  | Transaction number |
| `StdCostNum` | int |  | Standard cost component number |
| `BaseLogEnt` | int |  | Number of the source transaction |
| `DocQty` | numeric | 19,6 | Quantity |
| `Price` | numeric | 19,6 | Unit cost |
| `Total` | numeric | 19,6 | Amount |
| `OpenTotal` | numeric | 19,6 | Open amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LogEntry` | [`ORTL`](#ortl) | LogEntry = LogEntry |

## ODRC

Advanced account determination criteria for resources

**Primary key:** `DmcId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DmcId` | int |  | Criterion number |
| `DmcAlias` | nvarchar | 100 | Criterion field |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Priority` | smallint |  | Priority order |
| `AdvRulCol` | smallint |  | Corresponding field in the rule table |
| `UpdateDate` | datetime |  | Date of the last change |

## OGRS

Advanced account determination rules for resources

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `RuleCode` | nvarchar | 20 | Rule code |
| `PeriodCat` | nvarchar | 10 | Fiscal year (period category) |
| `ResCode` | nvarchar | 50 | Resource code |
| `ResGrpCod` | smallint |  | Resource group number |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BPGrpCod` | smallint |  | Business partner group |
| `ShipCountr` | nvarchar | 3 | Ship-to country |
| `GLMethod` | char | 1 | Where the account comes from |
| `Comments` | nvarchar | 254 | Remarks or description |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | ResCode = ResCode |
| `ResGrpCod` | [`ORSB`](#orsb) | ResGrpCod = ResGrpCod |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `BPGrpCod` | [`OCRG`](02-is-ortaklari.md#ocrg) | BPGrpCod = GroupCode |

## ODPH

Demand planning templates

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `TmpltName` | nvarchar | 100 | Template name |
| `TmpltCnt` | ntext |  | Template content |
| `CrtDate` | datetime |  | Creation date |
