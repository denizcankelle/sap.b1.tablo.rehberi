# Opportunities and Activities (CRM)

[← Home](../README.md) · [Türkçe](../../moduller/14-crm.md) · 20 tables

| Table | Description |
|---|---|
| [`OOPR`](#oopr) | Sales opportunities |
| [`OPR1`](#opr1) | Stages of the opportunity |
| [`OPR2`](#opr2) | Partners in the opportunity |
| [`OPR3`](#opr3) | Competitors in the opportunity |
| [`OPR4`](#opr4) | Areas of interest in the opportunity |
| [`OPR5`](#opr5) | Closing reasons of the opportunity |
| [`OOST`](#oost) | Opportunity stage definitions |
| [`OOFR`](#oofr) | Opportunity closing reason definitions |
| [`OOIN`](#ooin) | Area of interest definitions |
| [`OOIR`](#ooir) | Level of interest definitions |
| [`OOSR`](#oosr) | Information source definitions |
| [`OORL`](#oorl) | Partner relationship types |
| [`OPRT`](#oprt) | Partner definitions |
| [`OCMT`](#ocmt) | Competitor definitions |
| [`OCLG`](#oclg) | Activities: calls, meetings, tasks and notes |
| [`CLG1`](#clg1) | Location check-ins on activities |
| [`OCLT`](#oclt) | Activity types |
| [`OCLS`](#ocls) | Activity subjects |
| [`OCLA`](#ocla) | Task statuses |
| [`OCLO`](#oclo) | Meeting locations |

## OOPR

Sales opportunities

**Primary key:** `OpprId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpprId` | int |  | Opportunity number |
| `Name` | nvarchar | 100 | Opportunity name |
| `OpprType` | char | 1 | Opportunity type (R: Sales, P: Purchasing) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CprCode` | int |  | Internal number of the contact person |
| `SlpCode` | int |  | Sales employee code |
| `Status` | char | 1 | Status (O: Open, W: Won, L: Lost) |
| `OpenDate` | datetime |  | Start date |
| `PredDate` | datetime |  | Predicted closing date |
| `CloseDate` | datetime |  | Closing date |
| `MaxSumLoc` | numeric | 19,6 | Potential amount (local currency) |
| `MaxSumSys` | numeric | 19,6 | Potential amount (system currency) |
| `WtSumLoc` | numeric | 19,6 | Amount weighted by the closing percentage (local currency) |
| `PrcnProf` | numeric | 19,6 | Gross profit percentage (%) |
| `SumProfL` | numeric | 19,6 | Gross profit (local currency) |
| `CloPrcnt` | numeric | 19,6 | Closing percentage |
| `StepLast` | smallint |  | Current stage |
| `RealSumLoc` | numeric | 19,6 | Closed amount (local currency) |
| `RealProfL` | numeric | 19,6 | Closed gross profit (local currency) |
| `Source` | int |  | Information source |
| `IntRate` | int |  | Level of interest |
| `Industry` | int |  | Industry |
| `Territory` | int |  | Territory |
| `Reason` | int |  | Closing reason |
| `ChnCrdCode` | nvarchar | 15 | Channel business partner code |
| `PrjCode` | nvarchar | 20 | Project code |
| `Owner` | int |  | Owner |
| `DocType` | nvarchar | 9 | Object type of the linked document |
| `DocNum` | int |  | Number of the linked document |
| `Memo` | ntext |  | Remarks or description |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CprCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CprCode = CntctCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `StepLast` | [`OOST`](#oost) | StepLast = Num |
| `Source` | [`OOSR`](#oosr) | Source = Num |
| `IntRate` | [`OOIR`](#ooir) | IntRate = Num |
| `Industry` | [`OOND`](02-is-ortaklari.md#oond) | Industry = IndCode |
| `Territory` | [`OTER`](02-is-ortaklari.md#oter) | Territory = territryID |
| `Reason` | [`OOFR`](#oofr) | Reason = Num |
| `ChnCrdCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | ChnCrdCode = CardCode |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | PrjCode = PrjCode |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | Owner = empID |

## OPR1

Stages of the opportunity

**Primary key:** `OpprId, Line`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpprId` | int |  | Opportunity number |
| `Line` | smallint |  | Line number |
| `Step_Id` | int |  | Stage number |
| `SlpCode` | int |  | Sales employee code |
| `CntctCode` | int |  | Internal number of the contact person |
| `OpenDate` | datetime |  | Start of the stage |
| `CloseDate` | datetime |  | End of the stage |
| `ClosePrcnt` | numeric | 19,6 | Closing percentage |
| `MaxSumLoc` | numeric | 19,6 | Potential amount (local currency) |
| `WtSumLoc` | numeric | 19,6 | Amount weighted by the closing percentage (local currency) |
| `Status` | char | 1 | Stage status (O: Open, C: Closed) |
| `ObjType` | nvarchar | 9 | Object type of the linked document |
| `DocId` | int |  | Internal number of the linked document |
| `DocNumber` | int |  | Number of the linked document |
| `Memo` | ntext |  | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OpprId` | [`OOPR`](#oopr) | OpprId = OpprId |
| `Step_Id` | [`OOST`](#oost) | Step_Id = Num |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |

## OPR2

Partners in the opportunity

**Primary key:** `OpportId, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpportId` | int |  | Opportunity number |
| `Line` | smallint |  | Line number |
| `ParterId` | int |  | Partner number |
| `OrlCode` | int |  | Relationship type |
| `RelatCard` | nvarchar | 15 | Related business partner |
| `Memo` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OpportId` | [`OOPR`](#oopr) | OpportId = OpprId |
| `ParterId` | [`OPRT`](#oprt) | ParterId = PrtId |
| `OrlCode` | [`OORL`](#oorl) | OrlCode = OrlCode |
| `RelatCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | RelatCard = CardCode |

## OPR3

Competitors in the opportunity

**Primary key:** `OpportId, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpportId` | int |  | Opportunity number |
| `Line` | smallint |  | Line number |
| `CompetId` | int |  | Competitor number |
| `ThreatLevl` | smallint |  | Threat level |
| `Won` | char | 1 | Did the competitor win? |
| `Memo` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OpportId` | [`OOPR`](#oopr) | OpportId = OpprId |
| `CompetId` | [`OCMT`](#ocmt) | CompetId = CompetId |

## OPR4

Areas of interest in the opportunity

**Primary key:** `OprId, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OprId` | int |  | Opportunity number |
| `Line` | smallint |  | Line number |
| `IntId` | int |  | Area of interest number |
| `Prmry` | char | 1 | Primary area of interest? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OprId` | [`OOPR`](#oopr) | OprId = OpprId |
| `IntId` | [`OOIN`](#ooin) | IntId = Num |

## OPR5

Closing reasons of the opportunity

**Primary key:** `OpportId, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpportId` | int |  | Opportunity number |
| `Line` | smallint |  | Line number |
| `ReasondId` | int |  | Reason number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OpportId` | [`OOPR`](#oopr) | OpportId = OpprId |
| `ReasondId` | [`OOFR`](#oofr) | ReasondId = Num |

## OOST

Opportunity stage definitions

**Primary key:** `Num`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Num` | int |  | Stage number |
| `Descript` | nvarchar | 30 | Stage name |
| `StepId` | smallint |  | Order of the stage |
| `CloPrcnt` | numeric | 19,6 | Closing percentage of the stage |
| `SalesStage` | char | 1 | Used in sales? |
| `PurStage` | char | 1 | Used in purchasing? |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |

## OOFR

Opportunity closing reason definitions

**Primary key:** `Num`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Num` | int |  | Reason number |
| `Descript` | nvarchar | 30 | Remarks or description |
| `SortOrder` | smallint |  | Order |

## OOIN

Area of interest definitions

**Primary key:** `Num`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Num` | int |  | Area of interest number |
| `Descript` | nvarchar | 30 | Remarks or description |
| `SortOrder` | smallint |  | Order |

## OOIR

Level of interest definitions

**Primary key:** `Num`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Num` | int |  | Level number |
| `Descript` | nvarchar | 30 | Remarks or description |
| `SortOrder` | smallint |  | Order |

## OOSR

Information source definitions

**Primary key:** `Num`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Num` | int |  | Source number |
| `Descript` | nvarchar | 30 | Remarks or description |
| `SortOrder` | smallint |  | Order |

## OORL

Partner relationship types

**Primary key:** `OrlCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrlCode` | int |  | Relationship code |
| `OrlDesc` | nvarchar | 100 | Relationship description |

## OPRT

Partner definitions

**Primary key:** `PrtId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrtId` | int |  | Partner number |
| `Name` | nvarchar | 15 | Partner name |
| `RelatnType` | nvarchar | 20 | Relationship type |
| `RelatCard` | nvarchar | 15 | Related business partner |
| `Memo` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RelatCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | RelatCard = CardCode |

## OCMT

Competitor definitions

**Primary key:** `CompetId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CompetId` | int |  | Competitor number |
| `Name` | nvarchar | 15 | Competitor name |
| `ThreatLevl` | smallint |  | Threat level |
| `Memo` | nvarchar | 50 | Remarks or description |

## OCLG

Activities: calls, meetings, tasks and notes

**Primary key:** `ClgCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ClgCode` | int |  | Activity number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CntctCode` | int |  | Internal number of the contact person |
| `Action` | char | 1 | Activity kind (C: Phone call, M: Meeting, T: Task, E: Note, P: Campaign, N: Other) |
| `CntctType` | smallint |  | Activity type |
| `CntctSbjct` | smallint |  | Activity subject |
| `Details` | nvarchar | 100 | Short description |
| `Notes` | ntext |  | Notes |
| `Recontact` | datetime |  | Activity date (start) |
| `BeginTime` | int |  | Start time |
| `endDate` | datetime |  | End date |
| `ENDTime` | int |  | End time |
| `Duration` | numeric | 19,6 | Duration |
| `DurType` | char | 1 | Duration unit |
| `Priority` | char | 1 | Priority (0: Low, 1: Normal, 2: High) |
| `status` | int |  | Task status |
| `Closed` | char | 1 | Closed? (Y: Yes, N: No) |
| `CloseDate` | datetime |  | Closing date |
| `inactive` | char | 1 | Inactive? (Y: Yes, N: No) |
| `AttendUser` | smallint |  | Assigned user |
| `SlpCode` | int |  | Sales employee code |
| `CntctDate` | datetime |  | Date on which the record was opened |
| `Reminder` | char | 1 | Reminder set? |
| `RemDate` | datetime |  | Reminder date |
| `RemTime` | smallint |  | Reminder time |
| `DocType` | nvarchar | 20 | Object type of the linked document |
| `DocNum` | nvarchar | 50 | Number of the linked document |
| `parentType` | nvarchar | 20 | Object type of the parent record |
| `parentId` | int |  | Internal number of the parent record |
| `prevActvty` | int |  | Previous activity |
| `OprId` | int |  | Opportunity number |
| `OprLine` | smallint |  | Opportunity line number |
| `Location` | smallint |  | Meeting location |
| `AtcEntry` | int |  | Record number of the attachments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `CntctType` | [`OCLT`](#oclt) | CntctType = Code |
| `CntctSbjct` | [`OCLS`](#ocls) | CntctSbjct = Code |
| `status` | [`OCLA`](#ocla) | status = statusID |
| `AttendUser` | [`OUSR`](17-yonetim.md#ousr) | AttendUser = USERID |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |
| `prevActvty` | [`OCLG`](#oclg) | prevActvty = ClgCode |
| `OprId` | [`OOPR`](#oopr) | OprId = OpprId |
| `Location` | [`OCLO`](#oclo) | Location = Code |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## CLG1

Location check-ins on activities

**Primary key:** `ClgCode, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ClgCode` | int |  | Activity number |
| `LineNum` | int |  | Line number |
| `Date` | datetime |  | Date |
| `Time` | int |  | Time |
| `Location` | nvarchar | 254 | Location |
| `Latitude` | nvarchar | 13 | Latitude |
| `Longitude` | nvarchar | 14 | Longitude |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ClgCode` | [`OCLG`](#oclg) | ClgCode = ClgCode |

## OCLT

Activity types

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Type number |
| `Name` | nvarchar | 20 | Type name |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |

## OCLS

Activity subjects

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Subject number |
| `Name` | nvarchar | 20 | Subject name |
| `Type` | smallint |  | Activity type it belongs to |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Type` | [`OCLT`](#oclt) | Type = Code |

## OCLA

Task statuses

**Primary key:** `statusID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `statusID` | int |  | Status number |
| `name` | nvarchar | 30 | Status name |
| `descriptio` | nvarchar | 254 | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OCLO

Meeting locations

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Location number |
| `Name` | nvarchar | 50 | Location name |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
