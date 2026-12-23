# Human Resources

[← Home](../README.md) · [Türkçe](../../moduller/15-insan-kaynaklari.md) · 19 tables

| Table | Description |
|---|---|
| [`OHEM`](#ohem) | Employee master data |
| [`HEM1`](#hem1) | Absences and leave of the employee |
| [`HEM2`](#hem2) | Education of the employee |
| [`HEM3`](#hem3) | Employee reviews |
| [`HEM4`](#hem4) | Previous employment of the employee |
| [`HEM5`](#hem5) | Data ownership authorizations of the employee |
| [`HEM6`](#hem6) | Roles of the employee |
| [`OHPS`](#ohps) | Positions |
| [`OHST`](#ohst) | Employee statuses |
| [`OHTY`](#ohty) | Employee types (roles) |
| [`OHTR`](#ohtr) | Termination reasons |
| [`OHTM`](#ohtm) | Teams |
| [`HTM1`](#htm1) | Team members |
| [`OUDP`](#oudp) | Departments |
| [`OUBR`](#oubr) | Branches of employees and users |
| [`OHED`](#ohed) | Education types |
| [`HEM10`](#hem10) | Branches the employee is assigned to |
| [`HEM7`](#hem7) | Savings agreement payments of the employee |
| [`OIDT`](#oidt) | Employee ID document types |

## OHEM

Employee master data

> The sales employee (`OSLP`) and the program user (`OUSR`) are separate records; they are linked to the employee by `salesPrson` and `userId`.

> Date of birth, salary and ID number are personal data. Select only the fields you need in reports.

**Primary key:** `empID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `firstName` | nvarchar | 50 | Name |
| `middleName` | nvarchar | 50 | Middle name |
| `lastName` | nvarchar | 50 | Last name |
| `sex` | char | 1 | Gender (M: Male, F: Female) |
| `jobTitle` | nvarchar | 20 | Title |
| `position` | int |  | Position |
| `dept` | smallint |  | Department |
| `branch` | smallint |  | Employee branch |
| `manager` | int |  | Employee number of the manager |
| `userId` | int |  | Internal number of the program user |
| `salesPrson` | int |  | Sales employee code |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `status` | int |  | Employee status |
| `type` | int |  | Employee type |
| `startDate` | datetime |  | Hire date |
| `termDate` | datetime |  | Termination date |
| `termReason` | int |  | Termination reason |
| `officeTel` | nvarchar | 20 | Office phone |
| `mobile` | nvarchar | 20 | Mobile phone |
| `email` | nvarchar | 100 | Email |
| `birthDate` | datetime |  | Date of birth |
| `martStatus` | char | 1 | Marital status (S: Single, M: Married, D: Divorced, W: Widowed) |
| `nChildren` | smallint |  | Number of children |
| `govID` | nvarchar | 64 | ID number |
| `salary` | numeric | 19,6 | Salary |
| `salaryUnit` | char | 1 | Salary period |
| `salaryCurr` | nvarchar | 3 | Salary currency |
| `emplCost` | numeric | 19,6 | Employee cost |
| `bankCode` | nvarchar | 30 | Bank code |
| `bankAcount` | nvarchar | 100 | Bank account number |
| `homeStreet` | nvarchar | 100 | Home address: street |
| `homeCity` | nvarchar | 100 | Home address: city |
| `workCity` | nvarchar | 100 | Work address: city |
| `CostCenter` | nvarchar | 8 | Cost center |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `position` | [`OHPS`](#ohps) | position = posID |
| `dept` | [`OUDP`](#oudp) | dept = Code |
| `branch` | [`OUBR`](#oubr) | branch = Code |
| `manager` | [`OHEM`](#ohem) | manager = empID |
| `userId` | [`OUSR`](17-yonetim.md#ousr) | userId = USERID |
| `salesPrson` | [`OSLP`](02-is-ortaklari.md#oslp) | salesPrson = SlpCode |
| `status` | [`OHST`](#ohst) | status = statusID |
| `type` | [`OHTY`](#ohty) | type = typeID |
| `termReason` | [`OHTR`](#ohtr) | termReason = reasonID |
| `CostCenter` | [`OPRC`](01-finans.md#oprc) | CostCenter = PrcCode |

## HEM1

Absences and leave of the employee

> The number of leave days earned is not here; only absence dates are kept.

**Primary key:** `empID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `line` | smallint |  | Line number |
| `fromDate` | datetime |  | Start date |
| `toDate` | datetime |  | End date |
| `type` | int |  | Absence type |
| `reason` | nvarchar | 20 | Reason |
| `approvedBy` | nvarchar | 20 | Approved by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |

## HEM2

Education of the employee

**Primary key:** `empID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `line` | smallint |  | Line number |
| `fromDate` | datetime |  | Start date |
| `toDate` | datetime |  | End date |
| `type` | int |  | Education type |
| `institute` | nvarchar | 100 | School or institution |
| `major` | nvarchar | 50 | Major |
| `diploma` | nvarchar | 50 | Diploma |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |
| `type` | [`OHED`](#ohed) | type = edType |

## HEM3

Employee reviews

**Primary key:** `empID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `line` | smallint |  | Line number |
| `date` | datetime |  | Review date |
| `reviewDesc` | nvarchar | 100 | Review description |
| `manager` | int |  | Reviewing manager |
| `grade` | nvarchar | 50 | Grade |
| `remarks` | ntext |  | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |
| `manager` | [`OHEM`](#ohem) | manager = empID |

## HEM4

Previous employment of the employee

**Primary key:** `empID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `line` | smallint |  | Line number |
| `fromDate` | datetime |  | Start date |
| `toDate` | datetime |  | End date |
| `employer` | nvarchar | 50 | Employer |
| `position` | nvarchar | 50 | Position |
| `remarks` | ntext |  | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |

## HEM5

Data ownership authorizations of the employee

**Primary key:** `empID, Object *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `Object` | nvarchar | 20 | Object type code |
| `Peer` | char | 1 | Authorization to records of peers |
| `Manager` | char | 1 | Authorization to records of the manager |
| `Subord` | char | 1 | Authorization to records of subordinates |
| `Dept` | char | 1 | Authorization to records of the department |
| `Branch` | char | 1 | Authorization to records of the branch |
| `Team` | char | 1 | Authorization to records of the team |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |

## HEM6

Roles of the employee

**Primary key:** `empID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `line` | smallint |  | Line number |
| `roleID` | int |  | Role number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |
| `roleID` | [`OHTY`](#ohty) | roleID = typeID |

## OHPS

Positions

**Primary key:** `posID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `posID` | int |  | Position number |
| `name` | nvarchar | 20 | Position name |
| `descriptio` | ntext |  | Remarks or description |

## OHST

Employee statuses

**Primary key:** `statusID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `statusID` | int |  | Status number |
| `name` | nvarchar | 20 | Status name |
| `descriptio` | ntext |  | Remarks or description |

## OHTY

Employee types (roles)

**Primary key:** `typeID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `typeID` | int |  | Type number |
| `name` | nvarchar | 20 | Type name |
| `descriptio` | ntext |  | Remarks or description |
| `locked` | char | 1 | Locked? |

## OHTR

Termination reasons

**Primary key:** `reasonID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reasonID` | int |  | Reason number |
| `name` | nvarchar | 20 | Reason name |
| `descriptio` | ntext |  | Remarks or description |

## OHTM

Teams

**Primary key:** `teamID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `teamID` | int |  | Team number |
| `name` | nvarchar | 20 | Team name |
| `descriptio` | ntext |  | Remarks or description |

## HTM1

Team members

**Primary key:** `teamID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `teamID` | int |  | Team number |
| `line` | smallint |  | Line number |
| `empID` | int |  | Employee number |
| `role` | char | 1 | Role in the team |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `teamID` | [`OHTM`](#ohtm) | teamID = teamID |
| `empID` | [`OHEM`](#ohem) | empID = empID |

## OUDP

Departments

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Department number |
| `Name` | nvarchar | 20 | Department name |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `Father` | nvarchar | 20 | Parent department |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Father` | [`OUDP`](#oudp) | Father = Code |

## OUBR

Branches of employees and users

> This is not the branch used in documents. Document branches are in `OBPL`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Branch number |
| `Name` | nvarchar | 20 | Branch name |
| `Remarks` | nvarchar | 100 | Remarks or description |

## OHED

Education types

**Primary key:** `edType`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edType` | int |  | Education type number |
| `name` | nvarchar | 20 | Education type name |
| `descriptio` | ntext |  | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## HEM10

Branches the employee is assigned to

**Primary key:** `empID, BPLId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## HEM7

Savings agreement payments of the employee

**Primary key:** `empID, line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `empID` | int |  | Employee number |
| `line` | smallint |  | Line number |
| `ConName` | nvarchar | 50 | Contract name |
| `AN` | numeric | 19,6 | Employee share |
| `AG` | numeric | 19,6 | Employer share |
| `ANCurrency` | nvarchar | 3 | Currency of the employee share |
| `AGCurrency` | nvarchar | 3 | Currency of the employer share |
| `BankName` | nvarchar | 50 | Bank name |
| `Sequence` | char | 1 | Payment frequency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | empID = empID |

## OIDT

Employee ID document types

**Primary key:** `IDType *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IDType` | nvarchar | 30 | ID document type |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
