# Project Management

[← Home](../README.md) · [Türkçe](../../moduller/16-proje.md) · 26 tables

| Table | Description |
|---|---|
| [`OPMG`](#opmg) | Project records (project management module) |
| [`PMG1`](#pmg1) | Project stages |
| [`PMG4`](#pmg4) | Documents linked to the project stages |
| [`PMG8`](#pmg8) | Project summary: budget, income, expenses and cost |
| [`OPHA`](#opha) | Subprojects |
| [`PHA1`](#pha1) | Subproject stages |
| [`PHA4`](#pha4) | Documents linked to the subproject stages |
| [`PHA8`](#pha8) | Subproject summary: budget, income, expenses and cost |
| [`PHA2`](#pha2) | Open issues of the subproject stages |
| [`OTSH`](#otsh) | Time sheet header |
| [`TSH1`](#tsh1) | Time sheet lines |
| [`PMC1`](#pmc1) | Subproject type definitions |
| [`PMC2`](#pmc2) | Stage definitions |
| [`PMC5`](#pmc5) | Time sheet activity types |
| [`PMC6`](#pmc6) | Task definitions |
| [`PMG2`](#pmg2) | Open issues of the project stages |
| [`PMG3`](#pmg3) | Attachments of the project stages |
| [`PHA3`](#pha3) | Attachments of the subproject stages |
| [`PMG5`](#pmg5) | People working on the project stages |
| [`PHA5`](#pha5) | People working on the subproject stages |
| [`PMG6`](#pmg6) | Activities of the project stages |
| [`PHA6`](#pha6) | Activities of the subproject stages |
| [`PMG7`](#pmg7) | Production orders of the project stages |
| [`PHA7`](#pha7) | Production orders of the subproject stages |
| [`PMC3`](#pmc3) | Open issue area definitions |
| [`PMC4`](#pmc4) | Open issue priority definitions |

## OPMG

Project records (project management module)

> The `Project` field on the document line links not to this table but to the financial project table (`OPRJ`). The `FIPROJECT` field connects the two.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `DocNum` | int |  | Project number |
| `Series` | int |  | Numbering series |
| `NAME` | nvarchar | 254 | Project name |
| `TYP` | char | 1 | Project type (E: External, I: Internal) * |
| `STATUS` | char | 1 | Status |
| `CARDCODE` | nvarchar | 15 | Business partner code |
| `CARDNAME` | nvarchar | 100 | Business partner name |
| `CONTACT` | int |  | Internal number of the contact person |
| `EMPLOYEE` | int |  | Sales employee code |
| `OWNER` | int |  | Owner |
| `START` | datetime |  | Start date |
| `DUEDATE` | datetime |  | Due date for completion |
| `CLOSING` | datetime |  | Closing date |
| `FINISHED` | numeric | 19,6 | Completion rate (%) |
| `FIPROJECT` | nvarchar | 20 | Financial project code |
| `WithPhases` | char | 1 | With subprojects? |
| `RISK` | char | 1 | Risk level |
| `TERRITORY` | int |  | Territory |
| `BPLid` | int |  | Branch number |
| `Free_Text` | ntext |  | Free text |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CARDCODE` | [`OCRD`](02-is-ortaklari.md#ocrd) | CARDCODE = CardCode |
| `EMPLOYEE` | [`OSLP`](02-is-ortaklari.md#oslp) | EMPLOYEE = SlpCode |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OWNER = empID |
| `FIPROJECT` | [`OPRJ`](01-finans.md#oprj) | FIPROJECT = PrjCode |
| `BPLid` | [`OBPL`](17-yonetim.md#obpl) | BPLid = BPLId |

## PMG1

Project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `POS` | int |  | Order of the stage |
| `Task` | int |  | Task type |
| `DSCRIPTION` | ntext |  | Remarks or description |
| `START` | datetime |  | Start date |
| `CLOSE` | datetime |  | Due date for completion |
| `FINISHDATE` | datetime |  | Completion date |
| `FINISH` | char | 1 | Completed? |
| `PERCENT` | numeric | 19,6 | Contribution to the project (%) |
| `EXPCOSTS` | numeric | 19,6 | Planned cost |
| `OpenAmtAR` | numeric | 19,6 | Open sales amount |
| `InvAmtAR` | numeric | 19,6 | Invoiced sales amount |
| `OpenAmtAP` | numeric | 19,6 | Open purchasing amount |
| `InvAmtAP` | numeric | 19,6 | Invoiced purchasing amount |
| `OWNER` | int |  | Owner |
| `StageDep1` | int |  | Stage it depends on |
| `UniqueID` | nvarchar | 50 | Unique ID |
| `AtcEntry` | int |  | Record number of the attachments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |
| `StageID` | [`PMC2`](#pmc2) | StageID = StageID |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OWNER = empID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## PMG4

Documents linked to the project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `TYP` | int |  | Document type |
| `DocEntry` | int |  | Internal number of the document |
| `DOCNUM` | int |  | Document number |
| `DocDate` | datetime |  | Document date |
| `LineNum` | int |  | Line number of the document |
| `Total` | numeric | 19,6 | Amount |
| `Status` | char | 1 | Line status |
| `Chargeable` | char | 1 | Billable? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |

## PMG8

Project summary: budget, income, expenses and cost

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `PhBudget` | numeric | 19,6 | Budget |
| `OpenAmtAP` | numeric | 19,6 | Open purchasing amount |
| `InvoicedAP` | numeric | 19,6 | Invoiced purchasing amount |
| `TotalAP` | numeric | 19,6 | Purchasing total |
| `TotVarAP` | numeric | 19,6 | Purchasing budget variance |
| `PoPhAmt` | numeric | 19,6 | Potential sales amount |
| `OpenAmtAR` | numeric | 19,6 | Open sales amount |
| `InvoicedAR` | numeric | 19,6 | Invoiced sales amount |
| `TotalAR` | numeric | 19,6 | Sales total |
| `ActICCost` | numeric | 19,6 | Actual material cost |
| `ActRCCost` | numeric | 19,6 | Actual resource cost |
| `ActAddCost` | numeric | 19,6 | Actual additional cost |
| `ActPrCost` | numeric | 19,6 | Actual product cost |
| `TotalVar` | numeric | 19,6 | Total difference |
| `DueDate` | datetime |  | Due date for completion |
| `CloseDate` | datetime |  | Closing date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |

## OPHA

Subprojects

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | int |  | Subproject number |
| `NAME` | nvarchar | 254 | Subproject name |
| `ProjectID` | int |  | Internal number of the project |
| `ParentID` | int |  | Internal number of the parent subproject |
| `Level` | int |  | Depth level |
| `TYP` | int |  | Subproject type |
| `STATUS` | char | 1 | Status |
| `OWNER` | int |  | Owner |
| `START` | datetime |  | Start date |
| `DUEDATE` | datetime |  | Due date for completion |
| `END` | datetime |  | End date |
| `FINISHED` | numeric | 19,6 | Completion rate (%) |
| `CONTRIB` | numeric | 19,6 | Contribution to the project (%) |
| `PLANNED` | numeric | 19,6 | Planned cost |
| `COST` | numeric | 19,6 | Actual cost |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjectID` | [`OPMG`](#opmg) | ProjectID = AbsEntry |
| `ParentID` | [`OPHA`](#opha) | ParentID = AbsEntry |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OWNER = empID |

## PHA1

Subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `POS` | int |  | Order of the stage |
| `Task` | int |  | Task type |
| `DSCRIPTION` | ntext |  | Remarks or description |
| `START` | datetime |  | Start date |
| `CLOSE` | datetime |  | Due date for completion |
| `FINISHDATE` | datetime |  | Completion date |
| `FINISH` | char | 1 | Completed? |
| `PERCENT` | numeric | 19,6 | Contribution to the project (%) |
| `EXPCOSTS` | numeric | 19,6 | Planned cost |
| `OpenAmtAR` | numeric | 19,6 | Open sales amount |
| `InvAmtAR` | numeric | 19,6 | Invoiced sales amount |
| `OpenAmtAP` | numeric | 19,6 | Open purchasing amount |
| `InvAmtAP` | numeric | 19,6 | Invoiced purchasing amount |
| `OWNER` | int |  | Owner |
| `StageDep1` | int |  | Stage it depends on |
| `UniqueID` | nvarchar | 50 | Unique ID |
| `AtcEntry` | int |  | Record number of the attachments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |
| `StageID` | [`PMC2`](#pmc2) | StageID = StageID |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OWNER = empID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## PHA4

Documents linked to the subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `TYP` | int |  | Document type |
| `DocEntry` | int |  | Internal number of the document |
| `DOCNUM` | int |  | Document number |
| `DocDate` | datetime |  | Document date |
| `LineNum` | int |  | Line number of the document |
| `Total` | numeric | 19,6 | Amount |
| `Status` | char | 1 | Line status |
| `Chargeable` | char | 1 | Billable? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |

## PHA8

Subproject summary: budget, income, expenses and cost

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `PhBudget` | numeric | 19,6 | Budget |
| `OpenAmtAP` | numeric | 19,6 | Open purchasing amount |
| `InvoicedAP` | numeric | 19,6 | Invoiced purchasing amount |
| `TotalAP` | numeric | 19,6 | Purchasing total |
| `TotVarAP` | numeric | 19,6 | Purchasing budget variance |
| `PoPhAmt` | numeric | 19,6 | Potential sales amount |
| `OpenAmtAR` | numeric | 19,6 | Open sales amount |
| `InvoicedAR` | numeric | 19,6 | Invoiced sales amount |
| `TotalAR` | numeric | 19,6 | Sales total |
| `ActICCost` | numeric | 19,6 | Actual material cost |
| `ActRCCost` | numeric | 19,6 | Actual resource cost |
| `ActAddCost` | numeric | 19,6 | Actual additional cost |
| `ActPrCost` | numeric | 19,6 | Actual product cost |
| `TotalVar` | numeric | 19,6 | Total difference |
| `DueDate` | datetime |  | Due date for completion |
| `CloseDate` | datetime |  | Closing date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |

## PHA2

Open issues of the subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `AREA` | int |  | Issue area |
| `PRIORITY` | int |  | Priority |
| `REMARKS` | ntext |  | Remarks or description |
| `CLOSED` | char | 1 | Closed? |
| `SOLUTION` | nvarchar | 254 | Solution |
| `RESPNSIBLE` | int |  | Person responsible |
| `ENTERED` | int |  | Entered by |
| `DATE` | datetime |  | Posting date |
| `EFFORT` | numeric | 19,6 | Effort cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |

## OTSH

Time sheet header

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `DocNum` | int |  | Time sheet number |
| `ProjectID` | int |  | Internal number of the project |
| `Type` | char | 1 | Type of the person filling in the time sheet |
| `UserID` | int |  | Number of the person filling in the time sheet |
| `FirstName` | nvarchar | 50 | Name |
| `LastName` | nvarchar | 50 | Last name |
| `Department` | smallint |  | Department |
| `DateFrom` | datetime |  | Start date |
| `DateTo` | datetime |  | End date |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjectID` | [`OPMG`](#opmg) | ProjectID = AbsEntry |

## TSH1

Time sheet lines

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the time sheet |
| `LineID` | int |  | Line number |
| `Date` | datetime |  | Work date |
| `ActType` | int |  | Activity type |
| `LaborItem` | nvarchar | 50 | Labor item |
| `StartTime` | int |  | Start time |
| `EndTime` | int |  | End time |
| `Break` | int |  | Break time |
| `EffectTm` | int |  | Net working time |
| `BillableTm` | int |  | Billable time |
| `NonBillTm` | int |  | Non-billable time |
| `ProjectID` | int |  | Internal number of the project or subproject |
| `StageID` | int |  | Stage number |
| `FiProject` | nvarchar | 20 | Financial project code |
| `CostCenter` | nvarchar | 8 | Cost center |
| `ServCall` | int |  | Internal number of the service call |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OTSH`](#otsh) | AbsEntry = AbsEntry |
| `ActType` | [`PMC5`](#pmc5) | ActType = ActTypeID |
| `LaborItem` | [`OITM`](05-stok.md#oitm) | LaborItem = ItemCode |
| `FiProject` | [`OPRJ`](01-finans.md#oprj) | FiProject = PrjCode |
| `CostCenter` | [`OPRC`](01-finans.md#oprc) | CostCenter = PrcCode |
| `ServCall` | [`OSCL`](13-servis.md#oscl) | ServCall = callID |

## PMC1

Subproject type definitions

**Primary key:** `PhaseID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PhaseID` | int |  | Type number |
| `Name` | nvarchar | 100 | Type name |

## PMC2

Stage definitions

**Primary key:** `StageID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `StageID` | int |  | Stage number |
| `Name` | nvarchar | 100 | Stage name |
| `Dscription` | nvarchar | 254 | Remarks or description |

## PMC5

Time sheet activity types

**Primary key:** `ActTypeID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActTypeID` | int |  | Activity type number |
| `ActType` | nvarchar | 100 | Activity type name |
| `LaborItem` | nvarchar | 50 | Labor item |
| `Chargeable` | char | 1 | Billable? |
| `Absence` | char | 1 | Absence? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LaborItem` | [`OITM`](05-stok.md#oitm) | LaborItem = ItemCode |

## PMC6

Task definitions

**Primary key:** `TaskID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaskID` | int |  | Task number |
| `Name` | nvarchar | 100 | Task name |

## PMG2

Open issues of the project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `AREA` | int |  | Issue area |
| `PRIORITY` | int |  | Priority |
| `REMARKS` | ntext |  | Remarks or description |
| `CLOSED` | char | 1 | Closed? |
| `SOLUTION` | nvarchar | 254 | Solution |
| `RESPNSIBLE` | int |  | Person responsible |
| `ENTERED` | int |  | Entered by |
| `DATE` | datetime |  | Posting date |
| `EFFORT` | numeric | 19,6 | Effort cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |

## PMG3

Attachments of the project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `PATH` | ntext |  | File folder |
| `FILE` | nvarchar | 100 | File name |
| `DATE` | datetime |  | Date added |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |

## PHA3

Attachments of the subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `PATH` | ntext |  | File folder |
| `FILE` | nvarchar | 100 | File name |
| `DATE` | datetime |  | Date added |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |

## PMG5

People working on the project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |

## PHA5

People working on the subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |

## PMG6

Activities of the project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `ACTIVITYID` | int |  | Activity number |
| `Chargeable` | char | 1 | Billable? |
| `Charged` | numeric | 19,6 | Invoiced? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |
| `ACTIVITYID` | [`OCLG`](14-crm.md#oclg) | ACTIVITYID = ClgCode |

## PHA6

Activities of the subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `ACTIVITYID` | int |  | Activity number |
| `Chargeable` | char | 1 | Billable? |
| `Charged` | numeric | 19,6 | Invoiced? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |
| `ACTIVITYID` | [`OCLG`](14-crm.md#oclg) | ACTIVITYID = ClgCode |

## PMG7

Production orders of the project stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the project |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `DocEntry` | int |  | Internal number of the production order |
| `DOCNUM` | int |  | Production order number |
| `Chargeable` | char | 1 | Billable? |
| `Charged` | numeric | 19,6 | Invoiced? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | AbsEntry = AbsEntry |
| `DocEntry` | [`OWOR`](09-uretim.md#owor) | DocEntry = DocEntry |

## PHA7

Production orders of the subproject stages

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the subproject |
| `LineID` | int |  | Line number |
| `StageID` | int |  | Stage number |
| `DocEntry` | int |  | Internal number of the production order |
| `DOCNUM` | int |  | Production order number |
| `Chargeable` | char | 1 | Billable? |
| `Charged` | numeric | 19,6 | Invoiced? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | AbsEntry = AbsEntry |
| `DocEntry` | [`OWOR`](09-uretim.md#owor) | DocEntry = DocEntry |

## PMC3

Open issue area definitions

**Primary key:** `AreaID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AreaID` | int |  | Number of the field or area |
| `Name` | nvarchar | 100 | Name of the field or area |

## PMC4

Open issue priority definitions

**Primary key:** `PriorityID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PriorityID` | int |  | Priority number |
| `Name` | nvarchar | 100 | Priority name |
