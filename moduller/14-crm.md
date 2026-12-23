# Fırsat ve Aktivite (CRM) Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OOPR`](#oopr) | Satış fırsatları | 33 |
| [`OPR1`](#opr1) | Fırsatın aşamaları | 15 |
| [`OPR2`](#opr2) | Fırsattaki iş ortakları (partnerler) | 6 |
| [`OPR3`](#opr3) | Fırsattaki rakipler | 6 |
| [`OPR4`](#opr4) | Fırsattaki ilgi alanları | 4 |
| [`OPR5`](#opr5) | Fırsatın kapanma nedenleri | 3 |
| [`OOST`](#oost) | Fırsat aşamaları tanımı | 7 |
| [`OOFR`](#oofr) | Fırsatın kapanma nedeni tanımları | 3 |
| [`OOIN`](#ooin) | İlgi alanı tanımları | 3 |
| [`OOIR`](#ooir) | İlgi düzeyi tanımları | 3 |
| [`OOSR`](#oosr) | Bilgi kaynağı tanımları | 3 |
| [`OORL`](#oorl) | İş ortağı ilişki türleri | 2 |
| [`OPRT`](#oprt) | Partner tanımları | 5 |
| [`OCMT`](#ocmt) | Rakip tanımları | 4 |
| [`OCLG`](#oclg) | Aktiviteler: telefon, toplantı, görev ve notlar | 34 |
| [`CLG1`](#clg1) | Aktivitelerde yer bildirimi (check-in) | 7 |
| [`OCLT`](#oclt) | Aktivite türleri | 3 |
| [`OCLS`](#ocls) | Aktivite konuları | 4 |
| [`OCLA`](#ocla) | Görev durumları | 4 |
| [`OCLO`](#oclo) | Toplantı yerleri | 3 |

## OOPR

Satış fırsatları

**Birincil anahtar:** `OpprId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpprId` | int |  | Fırsat numarası |
| `Name` | nvarchar | 100 | Fırsat adı |
| `OpprType` | char | 1 | Fırsat türü (R: Satış, P: Satın alma) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CprCode` | int |  | İlgili kişinin iç numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Status` | char | 1 | Durum (O: Açık, W: Kazanıldı, L: Kaybedildi) |
| `OpenDate` | datetime |  | Başlangıç tarihi |
| `PredDate` | datetime |  | Tahmini kapanış tarihi |
| `CloseDate` | datetime |  | Kapanış tarihi |
| `MaxSumLoc` | numeric | 19,6 | Olası tutar (yerel para birimi) |
| `MaxSumSys` | numeric | 19,6 | Olası tutar (sistem para birimi) |
| `WtSumLoc` | numeric | 19,6 | Kapanma yüzdesiyle çarpılmış tutar (yerel para birimi) |
| `PrcnProf` | numeric | 19,6 | Brüt kâr oranı (%) |
| `SumProfL` | numeric | 19,6 | Brüt kâr (yerel para birimi) |
| `CloPrcnt` | numeric | 19,6 | Kapanma yüzdesi |
| `StepLast` | smallint |  | Bulunduğu aşama |
| `RealSumLoc` | numeric | 19,6 | Kapanan tutar (yerel para birimi) |
| `RealProfL` | numeric | 19,6 | Kapanan brüt kâr (yerel para birimi) |
| `Source` | int |  | Bilgi kaynağı |
| `IntRate` | int |  | İlgi düzeyi |
| `Industry` | int |  | Sektör |
| `Territory` | int |  | Bölge |
| `Reason` | int |  | Kapanma nedeni |
| `ChnCrdCode` | nvarchar | 15 | Aracı muhatap kodu |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `Owner` | int |  | Sahibi |
| `DocType` | nvarchar | 9 | Bağlı belgenin nesne türü |
| `DocNum` | int |  | Bağlı belgenin numarası |
| `Memo` | ntext |  | Açıklama |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CprCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CprCode` = `CntctCode` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `StepLast` | [`OOST`](#oost) | `StepLast` = `Num` |
| `Source` | [`OOSR`](#oosr) | `Source` = `Num` |
| `IntRate` | [`OOIR`](#ooir) | `IntRate` = `Num` |
| `Industry` | [`OOND`](02-is-ortaklari.md#oond) | `Industry` = `IndCode` |
| `Territory` | [`OTER`](02-is-ortaklari.md#oter) | `Territory` = `territryID` |
| `Reason` | [`OOFR`](#oofr) | `Reason` = `Num` |
| `ChnCrdCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `ChnCrdCode` = `CardCode` |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `Owner` = `empID` |

## OPR1

Fırsatın aşamaları

**Birincil anahtar:** `OpprId`, `Line`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpprId` | int |  | Fırsat numarası |
| `Line` | smallint |  | Satır numarası |
| `Step_Id` | int |  | Aşama numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `OpenDate` | datetime |  | Aşamanın başlangıcı |
| `CloseDate` | datetime |  | Aşamanın bitişi |
| `ClosePrcnt` | numeric | 19,6 | Kapanma yüzdesi |
| `MaxSumLoc` | numeric | 19,6 | Olası tutar (yerel para birimi) |
| `WtSumLoc` | numeric | 19,6 | Kapanma yüzdesiyle çarpılmış tutar (yerel para birimi) |
| `Status` | char | 1 | Aşama durumu (O: Açık, C: Kapalı) |
| `ObjType` | nvarchar | 9 | Bağlı belgenin nesne türü |
| `DocId` | int |  | Bağlı belgenin iç numarası |
| `DocNumber` | int |  | Bağlı belgenin numarası |
| `Memo` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OpprId` | [`OOPR`](#oopr) | `OpprId` = `OpprId` |
| `Step_Id` | [`OOST`](#oost) | `Step_Id` = `Num` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |

## OPR2

Fırsattaki iş ortakları (partnerler)

**Birincil anahtar:** `OpportId`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpportId` | int |  | Fırsat numarası |
| `Line` | smallint |  | Satır numarası |
| `ParterId` | int |  | Partner numarası |
| `OrlCode` | int |  | İlişki türü |
| `RelatCard` | nvarchar | 15 | İlişkili muhatap |
| `Memo` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OpportId` | [`OOPR`](#oopr) | `OpportId` = `OpprId` |
| `ParterId` | [`OPRT`](#oprt) | `ParterId` = `PrtId` |
| `OrlCode` | [`OORL`](#oorl) | `OrlCode` = `OrlCode` |
| `RelatCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `RelatCard` = `CardCode` |

## OPR3

Fırsattaki rakipler

**Birincil anahtar:** `OpportId`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpportId` | int |  | Fırsat numarası |
| `Line` | smallint |  | Satır numarası |
| `CompetId` | int |  | Rakip numarası |
| `ThreatLevl` | smallint |  | Tehdit düzeyi |
| `Won` | char | 1 | Rakip kazandı mı |
| `Memo` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OpportId` | [`OOPR`](#oopr) | `OpportId` = `OpprId` |
| `CompetId` | [`OCMT`](#ocmt) | `CompetId` = `CompetId` |

## OPR4

Fırsattaki ilgi alanları

**Birincil anahtar:** `OprId`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OprId` | int |  | Fırsat numarası |
| `Line` | smallint |  | Satır numarası |
| `IntId` | int |  | İlgi alanı numarası |
| `Prmry` | char | 1 | Birincil ilgi alanı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OprId` | [`OOPR`](#oopr) | `OprId` = `OpprId` |
| `IntId` | [`OOIN`](#ooin) | `IntId` = `Num` |

## OPR5

Fırsatın kapanma nedenleri

**Birincil anahtar:** `OpportId`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpportId` | int |  | Fırsat numarası |
| `Line` | smallint |  | Satır numarası |
| `ReasondId` | int |  | Neden numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OpportId` | [`OOPR`](#oopr) | `OpportId` = `OpprId` |
| `ReasondId` | [`OOFR`](#oofr) | `ReasondId` = `Num` |

## OOST

Fırsat aşamaları tanımı

**Birincil anahtar:** `Num`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Num` | int |  | Aşama numarası |
| `Descript` | nvarchar | 30 | Aşama adı |
| `StepId` | smallint |  | Aşamanın sırası |
| `CloPrcnt` | numeric | 19,6 | Aşamanın kapanma yüzdesi |
| `SalesStage` | char | 1 | Satışta kullanılır mı |
| `PurStage` | char | 1 | Satın almada kullanılır mı |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |

## OOFR

Fırsatın kapanma nedeni tanımları

**Birincil anahtar:** `Num`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Num` | int |  | Neden numarası |
| `Descript` | nvarchar | 30 | Açıklama |
| `SortOrder` | smallint |  | Sıra |

## OOIN

İlgi alanı tanımları

**Birincil anahtar:** `Num`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Num` | int |  | İlgi alanı numarası |
| `Descript` | nvarchar | 30 | Açıklama |
| `SortOrder` | smallint |  | Sıra |

## OOIR

İlgi düzeyi tanımları

**Birincil anahtar:** `Num`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Num` | int |  | Düzey numarası |
| `Descript` | nvarchar | 30 | Açıklama |
| `SortOrder` | smallint |  | Sıra |

## OOSR

Bilgi kaynağı tanımları

**Birincil anahtar:** `Num`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Num` | int |  | Kaynak numarası |
| `Descript` | nvarchar | 30 | Açıklama |
| `SortOrder` | smallint |  | Sıra |

## OORL

İş ortağı ilişki türleri

**Birincil anahtar:** `OrlCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrlCode` | int |  | İlişki kodu |
| `OrlDesc` | nvarchar | 100 | İlişki açıklaması |

## OPRT

Partner tanımları

**Birincil anahtar:** `PrtId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrtId` | int |  | Partner numarası |
| `Name` | nvarchar | 15 | Partner adı |
| `RelatnType` | nvarchar | 20 | İlişki türü |
| `RelatCard` | nvarchar | 15 | İlişkili muhatap |
| `Memo` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RelatCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `RelatCard` = `CardCode` |

## OCMT

Rakip tanımları

**Birincil anahtar:** `CompetId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CompetId` | int |  | Rakip numarası |
| `Name` | nvarchar | 15 | Rakip adı |
| `ThreatLevl` | smallint |  | Tehdit düzeyi |
| `Memo` | nvarchar | 50 | Açıklama |

## OCLG

Aktiviteler: telefon, toplantı, görev ve notlar

**Birincil anahtar:** `ClgCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClgCode` | int |  | Aktivite numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `Action` | char | 1 | Aktivite çeşidi (C: Telefon, M: Toplantı, T: Görev, E: Not, P: Kampanya, N: Diğer) |
| `CntctType` | smallint |  | Aktivite türü |
| `CntctSbjct` | smallint |  | Aktivite konusu |
| `Details` | nvarchar | 100 | Kısa açıklama |
| `Notes` | ntext |  | Notlar |
| `Recontact` | datetime |  | Aktivite tarihi (başlangıç) |
| `BeginTime` | int |  | Başlangıç saati |
| `endDate` | datetime |  | Bitiş tarihi |
| `ENDTime` | int |  | Bitiş saati |
| `Duration` | numeric | 19,6 | Süre |
| `DurType` | char | 1 | Süre birimi |
| `Priority` | char | 1 | Öncelik (0: Düşük, 1: Normal, 2: Yüksek) |
| `status` | int |  | Görev durumu |
| `Closed` | char | 1 | Kapandı mı (Y: Evet, N: Hayır) |
| `CloseDate` | datetime |  | Kapanış tarihi |
| `inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `AttendUser` | smallint |  | Sorumlu kullanıcı |
| `SlpCode` | int |  | Satış elemanı kodu |
| `CntctDate` | datetime |  | Kaydın açıldığı tarih |
| `Reminder` | char | 1 | Hatırlatma var mı |
| `RemDate` | datetime |  | Hatırlatma tarihi |
| `RemTime` | smallint |  | Hatırlatma saati |
| `DocType` | nvarchar | 20 | Bağlı belgenin nesne türü |
| `DocNum` | nvarchar | 50 | Bağlı belgenin numarası |
| `parentType` | nvarchar | 20 | Üst kaydın nesne türü |
| `parentId` | int |  | Üst kaydın iç numarası |
| `prevActvty` | int |  | Önceki aktivite |
| `OprId` | int |  | Fırsat numarası |
| `OprLine` | smallint |  | Fırsat satır numarası |
| `Location` | smallint |  | Toplantı yeri |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `CntctType` | [`OCLT`](#oclt) | `CntctType` = `Code` |
| `CntctSbjct` | [`OCLS`](#ocls) | `CntctSbjct` = `Code` |
| `status` | [`OCLA`](#ocla) | `status` = `statusID` |
| `AttendUser` | [`OUSR`](17-yonetim.md#ousr) | `AttendUser` = `USERID` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `prevActvty` | [`OCLG`](#oclg) | `prevActvty` = `ClgCode` |
| `OprId` | [`OOPR`](#oopr) | `OprId` = `OpprId` |
| `Location` | [`OCLO`](#oclo) | `Location` = `Code` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## CLG1

Aktivitelerde yer bildirimi (check-in)

**Birincil anahtar:** `ClgCode`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClgCode` | int |  | Aktivite numarası |
| `LineNum` | int |  | Satır numarası |
| `Date` | datetime |  | Tarih |
| `Time` | int |  | Saat |
| `Location` | nvarchar | 254 | Yer |
| `Latitude` | nvarchar | 13 | Enlem |
| `Longitude` | nvarchar | 14 | Boylam |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ClgCode` | [`OCLG`](#oclg) | `ClgCode` = `ClgCode` |

## OCLT

Aktivite türleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Tür numarası |
| `Name` | nvarchar | 20 | Tür adı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

## OCLS

Aktivite konuları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Konu numarası |
| `Name` | nvarchar | 20 | Konu adı |
| `Type` | smallint |  | Bağlı olduğu aktivite türü |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Type` | [`OCLT`](#oclt) | `Type` = `Code` |

## OCLA

Görev durumları

**Birincil anahtar:** `statusID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `statusID` | int |  | Durum numarası |
| `name` | nvarchar | 30 | Durum adı |
| `descriptio` | nvarchar | 254 | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OCLO

Toplantı yerleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Yer numarası |
| `Name` | nvarchar | 50 | Yer adı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
