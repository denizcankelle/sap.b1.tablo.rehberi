# Service

[← Home](../README.md) · [Türkçe](../../moduller/13-servis.md) · 24 tables

| Table | Description |
|---|---|
| [`OSCL`](#oscl) | Service calls |
| [`SCL1`](#scl1) | Solutions linked to the service call |
| [`SCL2`](#scl2) | Inventory expenses of the service call |
| [`SCL3`](#scl3) | Travel and labor expenses of the service call |
| [`SCL4`](#scl4) | Documents linked to the service call (delivery, transfer, invoice) |
| [`SCL5`](#scl5) | Activities linked to the service call |
| [`SCL6`](#scl6) | Technician schedule of the service call |
| [`OINS`](#oins) | Customer equipment cards (serialized products sold) |
| [`OCTR`](#octr) | Service contracts |
| [`CTR1`](#ctr1) | Items covered by the service contract |
| [`OCTT`](#octt) | Service contract templates |
| [`OSLT`](#oslt) | Solutions knowledge base |
| [`OSCS`](#oscs) | Service call statuses |
| [`OSCT`](#osct) | Service call types |
| [`OSCP`](#oscp) | Service problem types |
| [`OPST`](#opst) | Service problem subtypes |
| [`OSCO`](#osco) | Service call origins (such as phone and email) |
| [`OSST`](#osst) | Solution statuses |
| [`OQUE`](#oque) | Service queues |
| [`QUE1`](#que1) | Queue members |
| [`QUE2`](#que2) | Records waiting in the queue |
| [`SCL7`](#scl7) | Structured address and shipping data of the service call |
| [`CTR2`](#ctr2) | Recurring transactions linked to the service contract |
| [`INS1`](#ins1) | Other business partners linked to the equipment card |

## OSCL

Service calls

> `callID` is the internal number, `DocNum` the call number shown on screen.

**Primary key:** `callID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `callID` | int |  | Internal number of the call |
| `DocNum` | int |  | Call number |
| `Series` | int |  | Numbering series |
| `subject` | nvarchar | 254 | Subject |
| `descrption` | ntext |  | Remarks or description |
| `customer` | nvarchar | 15 | Business partner code |
| `custmrName` | nvarchar | 200 | Business partner name |
| `contctCode` | int |  | Internal number of the contact person |
| `status` | smallint |  | Call status (-3: Open, -2: Pending, -1: Closed; your own statuses get positive numbers) |
| `priority` | char | 1 | Priority (L: Low, M: Medium, H: High) |
| `callType` | smallint |  | Call type |
| `problemTyp` | smallint |  | Problem type |
| `origin` | smallint |  | Origin of the call |
| `itemCode` | nvarchar | 50 | Item code |
| `itemName` | nvarchar | 200 | Item name |
| `itemGroup` | smallint |  | Item group |
| `manufSN` | nvarchar | 36 | Manufacturer serial number |
| `internalSN` | nvarchar | 36 | Serial number |
| `insID` | int |  | Equipment card number |
| `contractID` | int |  | Service contract number |
| `cntrctDate` | datetime |  | Contract end date |
| `assignee` | smallint |  | User handling the call |
| `technician` | int |  | Technician (employee number) |
| `Queue` | nvarchar | 20 | Queue |
| `resolution` | ntext |  | Resolution text |
| `createDate` | datetime |  | Creation date |
| `createTime` | smallint |  | Creation time |
| `StartDate` | datetime |  | Planned start date |
| `EndDate` | datetime |  | Planned end date |
| `closeDate` | datetime |  | Closing date |
| `closeTime` | smallint |  | Closing time |
| `respOnDate` | datetime |  | Date responded |
| `respByDate` | datetime |  | Response due date |
| `resolDate` | datetime |  | Resolution due date |
| `resolOnDat` | datetime |  | Date resolved |
| `responder` | smallint |  | Responder |
| `updateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `customer` | [`OCRD`](02-is-ortaklari.md#ocrd) | customer = CardCode |
| `contctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | contctCode = CntctCode |
| `status` | [`OSCS`](#oscs) | status = statusID |
| `callType` | [`OSCT`](#osct) | callType = callTypeID |
| `problemTyp` | [`OSCP`](#oscp) | problemTyp = prblmTypID |
| `origin` | [`OSCO`](#osco) | origin = originID |
| `itemCode` | [`OITM`](05-stok.md#oitm) | itemCode = ItemCode |
| `itemGroup` | [`OITB`](05-stok.md#oitb) | itemGroup = ItmsGrpCod |
| `insID` | [`OINS`](#oins) | insID = insID |
| `contractID` | [`OCTR`](#octr) | contractID = ContractID |
| `assignee` | [`OUSR`](17-yonetim.md#ousr) | assignee = USERID |
| `technician` | [`OHEM`](15-insan-kaynaklari.md#ohem) | technician = empID |
| `Queue` | [`OQUE`](#oque) | Queue = queueID |

## SCL1

Solutions linked to the service call

**Primary key:** `srvcCallID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `srvcCallID` | int |  | Internal number of the call |
| `line` | smallint |  | Line number |
| `solutionID` | int |  | Solution number |
| `createDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `srvcCallID` | [`OSCL`](#oscl) | srvcCallID = callID |
| `solutionID` | [`OSLT`](#oslt) | solutionID = SltCode |

## SCL2

Inventory expenses of the service call

> The spelling `SrcvCallID` in the field name comes from the table itself.

**Primary key:** `SrcvCallID, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SrcvCallID` | int |  | Internal number of the call |
| `Line` | smallint |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `TransToTec` | numeric | 19,6 | Quantity given to the technician |
| `Delivered` | numeric | 19,6 | Delivered quantity |
| `RetFromTec` | numeric | 19,6 | Quantity returned by the technician |
| `Returned` | numeric | 19,6 | Returned quantity |
| `Bill` | char | 1 | To be invoiced? |
| `QtyToBill` | numeric | 19,6 | Quantity to be invoiced |
| `QtyToInv` | numeric | 19,6 | Invoiced quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | SrcvCallID = callID |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## SCL3

Travel and labor expenses of the service call

**Primary key:** `SrcvCallID, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SrcvCallID` | int |  | Internal number of the call |
| `Line` | smallint |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `Quantity` | numeric | 19,6 | Quantity |
| `Bill` | char | 1 | To be invoiced? |
| `QtyToBill` | numeric | 19,6 | Quantity to be invoiced |
| `QtyToInv` | numeric | 19,6 | Invoiced quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | SrcvCallID = callID |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## SCL4

Documents linked to the service call (delivery, transfer, invoice)

**Primary key:** `SrcvCallID, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SrcvCallID` | int |  | Internal number of the call |
| `Line` | smallint |  | Line number |
| `Object` | nvarchar | 20 | Object type of the document |
| `DocAbs` | int |  | Internal number of the document |
| `DocNumber` | int |  | Document number |
| `DocPstDate` | datetime |  | Posting date of the document |
| `PartType` | char | 1 | Expense type |
| `StckTrnDir` | char | 1 | Direction of the inventory transaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | SrcvCallID = callID |

## SCL5

Activities linked to the service call

**Primary key:** `SrvcCallId, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SrvcCallId` | int |  | Internal number of the call |
| `Line` | smallint |  | Line number |
| `ClgID` | int |  | Activity number |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SrvcCallId` | [`OSCL`](#oscl) | SrvcCallId = callID |
| `ClgID` | [`OCLG`](14-crm.md#oclg) | ClgID = ClgCode |

## SCL6

Technician schedule of the service call

**Primary key:** `SrcvCallID, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SrcvCallID` | int |  | Internal number of the call |
| `Line` | smallint |  | Line number |
| `Technician` | int |  | Technician (employee number) |
| `HandledBy` | smallint |  | Handled by |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `StartTime` | int |  | Start time |
| `EndTime` | int |  | End time |
| `Duration` | numeric | 19,6 | Planned duration |
| `DurType` | char | 1 | Duration unit |
| `ActualDur` | numeric | 19,6 | Actual duration |
| `ActDurType` | char | 1 | Unit of the actual duration |
| `Address` | nvarchar | 254 | Address |
| `Street` | nvarchar | 100 | Street |
| `City` | nvarchar | 100 | City |
| `Country` | nvarchar | 3 | Country code |
| `ChkInDate` | datetime |  | Check-in date at the location |
| `ChkInTime` | int |  | Check-in time at the location |
| `ChkOutDate` | datetime |  | Check-out date from the location |
| `ChkOutTime` | int |  | Check-out time from the location |
| `Close` | char | 1 | Closed? |
| `Remark` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | SrcvCallID = callID |
| `Technician` | [`OHEM`](15-insan-kaynaklari.md#ohem) | Technician = empID |
| `HandledBy` | [`OUSR`](17-yonetim.md#ousr) | HandledBy = USERID |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## OINS

Customer equipment cards (serialized products sold)

**Primary key:** `insID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `insID` | int |  | Equipment card number |
| `status` | char | 1 | Status (A: Active, R: Returned, T: Terminated, L: Loaned, I: In repair) |
| `customer` | nvarchar | 15 | Business partner code |
| `custmrName` | nvarchar | 100 | Business partner name |
| `contactCod` | int |  | Internal number of the contact person |
| `directCsmr` | nvarchar | 15 | Business partner who bought the product directly |
| `itemCode` | nvarchar | 50 | Item code |
| `itemName` | nvarchar | 100 | Item name |
| `itemGroup` | smallint |  | Item group |
| `manufSN` | nvarchar | 36 | Manufacturer serial number |
| `internalSN` | nvarchar | 36 | Serial number |
| `wrrntyStrt` | datetime |  | Warranty start |
| `wrrntyEnd` | datetime |  | Warranty end |
| `delivery` | int |  | Internal number of the delivery |
| `deliveryNo` | int |  | Delivery number |
| `dlvryDate` | datetime |  | Delivery date |
| `invoice` | int |  | Internal number of the invoice |
| `invoiceNum` | int |  | Invoice number |
| `contract` | int |  | Service contract number |
| `cntrctStrt` | datetime |  | Contract start |
| `cntrctEnd` | datetime |  | Contract end |
| `replcIns` | int |  | Old card replaced by this card |
| `repByIns` | int |  | New card that replaces this card |
| `technician` | int |  | Default technician |
| `territory` | int |  | Territory |
| `city` | nvarchar | 100 | City |
| `country` | nvarchar | 3 | Country code |
| `instLction` | nvarchar | 254 | Installation location |
| `createDate` | datetime |  | Creation date |
| `updateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`OCRD`](02-is-ortaklari.md#ocrd) | customer = CardCode |
| `itemCode` | [`OITM`](05-stok.md#oitm) | itemCode = ItemCode |
| `delivery` | [`ODLN`](03-satis.md#odln) | delivery = DocEntry |
| `invoice` | [`OINV`](03-satis.md#oinv) | invoice = DocEntry |
| `replcIns` | [`OINS`](#oins) | replcIns = insID |
| `technician` | [`OHEM`](15-insan-kaynaklari.md#ohem) | technician = empID |
| `territory` | [`OTER`](02-is-ortaklari.md#oter) | territory = territryID |

## OCTR

Service contracts

**Primary key:** `ContractID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContractID` | int |  | Contract number |
| `CstmrCode` | nvarchar | 15 | Business partner code |
| `CstmrName` | nvarchar | 100 | Business partner name |
| `CntctCode` | int |  | Internal number of the contact person |
| `Status` | char | 1 | Status (A: Approved, F: On hold, D: Draft, T: Terminated) |
| `CntrcType` | char | 1 | Contract type (C: Customer, G: Item group, S: Serial number) |
| `CntrcTmplt` | nvarchar | 20 | Contract template |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `TermDate` | datetime |  | Termination date |
| `Renewal` | char | 1 | Renewable? |
| `RemindVal` | smallint |  | How long before renewal the reminder is sent |
| `RemindUnit` | char | 1 | Unit of the reminder time |
| `Duration` | smallint |  | Contract duration |
| `ResponseV` | smallint |  | Response time |
| `ResponseU` | char | 1 | Unit of the response time |
| `ResponsVal` | smallint |  | Resolution time |
| `ResponsUnt` | char | 1 | Unit of the resolution time |
| `InclParts` | char | 1 | Parts included? |
| `InclWork` | char | 1 | Labor included? |
| `InclTravel` | char | 1 | Travel included? |
| `Owner` | smallint |  | Owner |
| `Descriptio` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CstmrCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CstmrCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `CntrcTmplt` | [`OCTT`](#octt) | CntrcTmplt = TmpltName |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | Owner = empID |

## CTR1

Items covered by the service contract

**Primary key:** `ContractID, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContractID` | int |  | Contract number |
| `Line` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `ItemGroup` | smallint |  | Item group |
| `ItmGrpName` | nvarchar | 20 | Item group name |
| `ManufSN` | nvarchar | 36 | Manufacturer serial number |
| `InternalSN` | nvarchar | 36 | Serial number |
| `InsID` | int |  | Equipment card number |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `TermDate` | datetime |  | Termination date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ContractID` | [`OCTR`](#octr) | ContractID = ContractID |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `ItemGroup` | [`OITB`](05-stok.md#oitb) | ItemGroup = ItmsGrpCod |
| `InsID` | [`OINS`](#oins) | InsID = insID |

## OCTT

Service contract templates

**Primary key:** `TmpltName`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TmpltName` | nvarchar | 20 | Template name |
| `CntrctType` | char | 1 | Contract type (C: Customer, G: Item group, S: Serial number) |
| `Descriptio` | nvarchar | 254 | Remarks or description |
| `Duration` | smallint |  | Contract duration |
| `Renewal` | char | 1 | Renewable? |
| `PriceList` | smallint |  | Price list number |
| `ResponsVal` | smallint |  | Resolution time |
| `ResponsUnt` | char | 1 | Unit of the resolution time |
| `InclParts` | char | 1 | Parts included? |
| `InclWork` | char | 1 | Labor included? |
| `InclTravel` | char | 1 | Travel included? |
| `Deleted` | char | 1 | Deletion flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |

## OSLT

Solutions knowledge base

**Primary key:** `SltCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SltCode` | int |  | Solution number |
| `ItemCode` | nvarchar | 50 | Item code |
| `StatusNum` | int |  | Solution status |
| `Subject` | nvarchar | 254 | Subject |
| `Symptom` | nvarchar | 254 | Symptom |
| `Cause` | nvarchar | 254 | Reason |
| `Descriptio` | ntext |  | Remarks or description |
| `Owner` | int |  | Owner |
| `DateCreate` | datetime |  | Creation date |
| `DateUpdate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `StatusNum` | [`OSST`](#osst) | StatusNum = Number |

## OSCS

Service call statuses

**Primary key:** `statusID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `statusID` | smallint |  | Status number |
| `Name` | nvarchar | 20 | Status name |
| `Descriptio` | ntext |  | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OSCT

Service call types

**Primary key:** `callTypeID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `callTypeID` | smallint |  | Type number |
| `Name` | nvarchar | 20 | Type name |
| `Descriptio` | ntext |  | Remarks or description |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OSCP

Service problem types

**Primary key:** `prblmTypID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prblmTypID` | smallint |  | Problem type number |
| `Name` | nvarchar | 20 | Problem type name |
| `Descriptio` | ntext |  | Remarks or description |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OPST

Service problem subtypes

**Primary key:** `ProSubTyId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProSubTyId` | smallint |  | Subtype number |
| `Name` | nvarchar | 20 | Subtype name |
| `Descriptio` | ntext |  | Remarks or description |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OSCO

Service call origins (such as phone and email)

**Primary key:** `originID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `originID` | smallint |  | Origin number |
| `Name` | nvarchar | 20 | Origin name |
| `Descriptio` | ntext |  | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OSST

Solution statuses

**Primary key:** `Number`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Number` | int |  | Status number |
| `Name` | nvarchar | 20 | Status name |
| `Descriptio` | nvarchar | 254 | Remarks or description |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OQUE

Service queues

**Primary key:** `queueID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `queueID` | nvarchar | 20 | Queue code |
| `descript` | nvarchar | 200 | Remarks or description |
| `manager` | int |  | Queue manager |
| `email` | nvarchar | 200 | Email of the queue |
| `inactive` | char | 1 | Inactive? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `manager` | [`OUSR`](17-yonetim.md#ousr) | manager = USERID |

## QUE1

Queue members

**Primary key:** `queueID, member *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `queueID` | nvarchar | 20 | Queue code |
| `member` | int |  | Member user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `queueID` | [`OQUE`](#oque) | queueID = queueID |
| `member` | [`OUSR`](17-yonetim.md#ousr) | member = USERID |

## QUE2

Records waiting in the queue

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `queueID` | nvarchar | 20 | Queue code |
| `objType` | nvarchar | 20 | Object type of the record |
| `elementId` | int |  | Internal number of the record |
| `elementNum` | int |  | Number of the record |
| `priority` | int |  | Priority |
| `createDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `queueID` | [`OQUE`](#oque) | queueID = queueID |

## SCL7

Structured address and shipping data of the service call

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the call |
| `StreetS` | nvarchar | 100 | Ship-to address: street |
| `CityS` | nvarchar | 100 | Ship-to address: city |
| `CountyS` | nvarchar | 100 | Ship-to address: county |
| `ZipCodeS` | nvarchar | 20 | Ship-to address: postal code |
| `StateS` | nvarchar | 3 | Ship-to address: state or province |
| `CountryS` | nvarchar | 3 | Ship-to address: country |
| `StreetB` | nvarchar | 100 | Bill-to address: street |
| `CityB` | nvarchar | 100 | Bill-to address: city |
| `CountyB` | nvarchar | 100 | Bill-to address: county |
| `CountryB` | nvarchar | 3 | Bill-to address: country |
| `Carrier` | nvarchar | 15 | Carrier |
| `NetWeight` | numeric | 19,6 | Net weight |
| `GrsWeight` | numeric | 19,6 | Gross weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OSCL`](#oscl) | DocEntry = callID |

## CTR2

Recurring transactions linked to the service contract

**Primary key:** `ContractID, RcpEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContractID` | int |  | Contract number |
| `RcpEntry` | int |  | Internal number of the recurring transaction template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ContractID` | [`OCTR`](#octr) | ContractID = ContractID |
| `RcpEntry` | [`ORCP`](17-yonetim.md#orcp) | RcpEntry = AbsEntry |

## INS1

Other business partners linked to the equipment card

**Primary key:** `InsID, BpCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InsID` | int |  | Equipment card number |
| `BpCode` | nvarchar |  | Business partner code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InsID` | [`OINS`](#oins) | InsID = insID |
| `BpCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | BpCode = CardCode |
