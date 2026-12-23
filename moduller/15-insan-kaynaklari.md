# İnsan Kaynakları Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OHEM`](#ohem) | Çalışan kartları | 35 |
| [`HEM1`](#hem1) | Çalışanın izin ve devamsızlıkları | 7 |
| [`HEM2`](#hem2) | Çalışanın eğitim bilgileri | 8 |
| [`HEM3`](#hem3) | Çalışan değerlendirmeleri | 7 |
| [`HEM4`](#hem4) | Çalışanın önceki işleri | 7 |
| [`HEM5`](#hem5) | Çalışanın veri sahipliği yetkileri | 8 |
| [`HEM6`](#hem6) | Çalışan rolleri | 3 |
| [`OHPS`](#ohps) | Pozisyonlar | 3 |
| [`OHST`](#ohst) | Çalışan durumları | 3 |
| [`OHTY`](#ohty) | Çalışan türleri (roller) | 4 |
| [`OHTR`](#ohtr) | İşten ayrılma nedenleri | 3 |
| [`OHTM`](#ohtm) | Ekipler | 3 |
| [`HTM1`](#htm1) | Ekip üyeleri | 4 |
| [`OUDP`](#oudp) | Departmanlar | 4 |
| [`OUBR`](#oubr) | Çalışan ve kullanıcı şubeleri | 3 |
| [`OHED`](#ohed) | Eğitim türleri | 4 |
| [`HEM10`](#hem10) | Çalışanın atandığı şubeler | 2 |
| [`HEM7`](#hem7) | Çalışan tasarruf sözleşmesi ödemeleri | 9 |
| [`OIDT`](#oidt) | Çalışan kimlik belgesi türleri | 2 |

## OHEM

Çalışan kartları

> Satış elemanı (`OSLP`) ve program kullanıcısı (`OUSR`) ayrı kayıtlardır; çalışana `salesPrson` ve `userId` ile bağlanır.

> Doğum tarihi, maaş ve kimlik numarası kişisel veridir. Raporlarda yalnızca gereken alanları çekin.

**Birincil anahtar:** `empID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `firstName` | nvarchar | 50 | Ad |
| `middleName` | nvarchar | 50 | İkinci ad |
| `lastName` | nvarchar | 50 | Soyad |
| `sex` | char | 1 | Cinsiyet (M: Erkek, F: Kadın) |
| `jobTitle` | nvarchar | 20 | Unvan |
| `position` | int |  | Pozisyon |
| `dept` | smallint |  | Departman |
| `branch` | smallint |  | Çalışan şubesi |
| `manager` | int |  | Yöneticinin çalışan numarası |
| `userId` | int |  | Program kullanıcısının iç numarası |
| `salesPrson` | int |  | Satış elemanı kodu |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `status` | int |  | Çalışan durumu |
| `type` | int |  | Çalışan türü |
| `startDate` | datetime |  | İşe giriş tarihi |
| `termDate` | datetime |  | İşten ayrılış tarihi |
| `termReason` | int |  | Ayrılma nedeni |
| `officeTel` | nvarchar | 20 | İş telefonu |
| `mobile` | nvarchar | 20 | Cep telefonu |
| `email` | nvarchar | 100 | E-posta |
| `birthDate` | datetime |  | Doğum tarihi |
| `martStatus` | char | 1 | Medeni durum (S: Bekâr, M: Evli, D: Boşanmış, W: Dul) |
| `nChildren` | smallint |  | Çocuk sayısı |
| `govID` | nvarchar | 64 | Kimlik numarası |
| `salary` | numeric | 19,6 | Maaş |
| `salaryUnit` | char | 1 | Maaşın dönemi |
| `salaryCurr` | nvarchar | 3 | Maaş para birimi |
| `emplCost` | numeric | 19,6 | Çalışan maliyeti |
| `bankCode` | nvarchar | 30 | Banka kodu |
| `bankAcount` | nvarchar | 100 | Banka hesap numarası |
| `homeStreet` | nvarchar | 100 | Ev adresi: sokak |
| `homeCity` | nvarchar | 100 | Ev adresi: şehir |
| `workCity` | nvarchar | 100 | İş adresi: şehir |
| `CostCenter` | nvarchar | 8 | Masraf merkezi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `position` | [`OHPS`](#ohps) | `position` = `posID` |
| `dept` | [`OUDP`](#oudp) | `dept` = `Code` |
| `branch` | [`OUBR`](#oubr) | `branch` = `Code` |
| `manager` | [`OHEM`](#ohem) | `manager` = `empID` |
| `userId` | [`OUSR`](17-yonetim.md#ousr) | `userId` = `USERID` |
| `salesPrson` | [`OSLP`](02-is-ortaklari.md#oslp) | `salesPrson` = `SlpCode` |
| `status` | [`OHST`](#ohst) | `status` = `statusID` |
| `type` | [`OHTY`](#ohty) | `type` = `typeID` |
| `termReason` | [`OHTR`](#ohtr) | `termReason` = `reasonID` |
| `CostCenter` | [`OPRC`](01-finans.md#oprc) | `CostCenter` = `PrcCode` |

## HEM1

Çalışanın izin ve devamsızlıkları

> Hak edilen izin gün sayısı burada yoktur; yalnızca devamsızlık tarihleri tutulur.

**Birincil anahtar:** `empID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `fromDate` | datetime |  | Başlangıç tarihi |
| `toDate` | datetime |  | Bitiş tarihi |
| `type` | int |  | Devamsızlık türü |
| `reason` | nvarchar | 20 | Neden |
| `approvedBy` | nvarchar | 20 | Onaylayan |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |

## HEM2

Çalışanın eğitim bilgileri

**Birincil anahtar:** `empID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `fromDate` | datetime |  | Başlangıç tarihi |
| `toDate` | datetime |  | Bitiş tarihi |
| `type` | int |  | Eğitim türü |
| `institute` | nvarchar | 100 | Okul veya kurum |
| `major` | nvarchar | 50 | Bölüm |
| `diploma` | nvarchar | 50 | Diploma |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |
| `type` | [`OHED`](#ohed) | `type` = `edType` |

## HEM3

Çalışan değerlendirmeleri

**Birincil anahtar:** `empID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `date` | datetime |  | Değerlendirme tarihi |
| `reviewDesc` | nvarchar | 100 | Değerlendirme açıklaması |
| `manager` | int |  | Değerlendiren yönetici |
| `grade` | nvarchar | 50 | Not |
| `remarks` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |
| `manager` | [`OHEM`](#ohem) | `manager` = `empID` |

## HEM4

Çalışanın önceki işleri

**Birincil anahtar:** `empID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `fromDate` | datetime |  | Başlangıç tarihi |
| `toDate` | datetime |  | Bitiş tarihi |
| `employer` | nvarchar | 50 | İşveren |
| `position` | nvarchar | 50 | Görevi |
| `remarks` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |

## HEM5

Çalışanın veri sahipliği yetkileri

**Birincil anahtar:** `empID`, `Object` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `Object` | nvarchar | 20 | Nesne türü kodu |
| `Peer` | char | 1 | Aynı düzeydekilerin kayıtlarına yetki |
| `Manager` | char | 1 | Yöneticisinin kayıtlarına yetki |
| `Subord` | char | 1 | Astlarının kayıtlarına yetki |
| `Dept` | char | 1 | Departmanının kayıtlarına yetki |
| `Branch` | char | 1 | Şubesinin kayıtlarına yetki |
| `Team` | char | 1 | Ekibinin kayıtlarına yetki |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |

## HEM6

Çalışan rolleri

**Birincil anahtar:** `empID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `roleID` | int |  | Rol numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |
| `roleID` | [`OHTY`](#ohty) | `roleID` = `typeID` |

## OHPS

Pozisyonlar

**Birincil anahtar:** `posID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `posID` | int |  | Pozisyon numarası |
| `name` | nvarchar | 20 | Pozisyon adı |
| `descriptio` | ntext |  | Açıklama |

## OHST

Çalışan durumları

**Birincil anahtar:** `statusID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `statusID` | int |  | Durum numarası |
| `name` | nvarchar | 20 | Durum adı |
| `descriptio` | ntext |  | Açıklama |

## OHTY

Çalışan türleri (roller)

**Birincil anahtar:** `typeID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `typeID` | int |  | Tür numarası |
| `name` | nvarchar | 20 | Tür adı |
| `descriptio` | ntext |  | Açıklama |
| `locked` | char | 1 | Kilitli mi |

## OHTR

İşten ayrılma nedenleri

**Birincil anahtar:** `reasonID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reasonID` | int |  | Neden numarası |
| `name` | nvarchar | 20 | Neden adı |
| `descriptio` | ntext |  | Açıklama |

## OHTM

Ekipler

**Birincil anahtar:** `teamID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `teamID` | int |  | Ekip numarası |
| `name` | nvarchar | 20 | Ekip adı |
| `descriptio` | ntext |  | Açıklama |

## HTM1

Ekip üyeleri

**Birincil anahtar:** `teamID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `teamID` | int |  | Ekip numarası |
| `line` | smallint |  | Satır numarası |
| `empID` | int |  | Çalışan numarası |
| `role` | char | 1 | Ekipteki rolü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `teamID` | [`OHTM`](#ohtm) | `teamID` = `teamID` |
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |

## OUDP

Departmanlar

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Departman numarası |
| `Name` | nvarchar | 20 | Departman adı |
| `Remarks` | nvarchar | 100 | Açıklama |
| `Father` | nvarchar | 20 | Üst departman |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Father` | [`OUDP`](#oudp) | `Father` = `Code` |

## OUBR

Çalışan ve kullanıcı şubeleri

> Belgelerdeki şube değildir. Belge şubeleri `OBPL` tablosundadır.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Şube numarası |
| `Name` | nvarchar | 20 | Şube adı |
| `Remarks` | nvarchar | 100 | Açıklama |

## OHED

Eğitim türleri

**Birincil anahtar:** `edType`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `edType` | int |  | Eğitim türü numarası |
| `name` | nvarchar | 20 | Eğitim türü adı |
| `descriptio` | ntext |  | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## HEM10

Çalışanın atandığı şubeler

**Birincil anahtar:** `empID`, `BPLId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## HEM7

Çalışan tasarruf sözleşmesi ödemeleri

**Birincil anahtar:** `empID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `ConName` | nvarchar | 50 | Sözleşme adı |
| `AN` | numeric | 19,6 | Çalışan payı |
| `AG` | numeric | 19,6 | İşveren payı |
| `ANCurrency` | nvarchar | 3 | Çalışan payının para birimi |
| `AGCurrency` | nvarchar | 3 | İşveren payının para birimi |
| `BankName` | nvarchar | 50 | Banka adı |
| `Sequence` | char | 1 | Ödeme sıklığı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](#ohem) | `empID` = `empID` |

## OIDT

Çalışan kimlik belgesi türleri

**Birincil anahtar:** `IDType` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IDType` | nvarchar | 30 | Kimlik belgesi türü |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
