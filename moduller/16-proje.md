# Proje Yönetimi Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OPMG`](#opmg) | Proje kartları (proje yönetimi modülü) | 23 |
| [`PMG1`](#pmg1) | Proje aşamaları | 20 |
| [`PMG4`](#pmg4) | Proje aşamalarına bağlı belgeler | 11 |
| [`PMG8`](#pmg8) | Proje özeti: bütçe, gelir, gider ve maliyet | 18 |
| [`OPHA`](#opha) | Alt projeler | 18 |
| [`PHA1`](#pha1) | Alt proje aşamaları | 20 |
| [`PHA4`](#pha4) | Alt proje aşamalarına bağlı belgeler | 11 |
| [`PHA8`](#pha8) | Alt proje özeti: bütçe, gelir, gider ve maliyet | 18 |
| [`PHA2`](#pha2) | Alt proje aşamalarının açık konuları | 12 |
| [`OTSH`](#otsh) | Zaman çizelgesi başlığı | 12 |
| [`TSH1`](#tsh1) | Zaman çizelgesi satırları | 16 |
| [`PMC1`](#pmc1) | Alt proje türü tanımları | 2 |
| [`PMC2`](#pmc2) | Aşama tanımları | 3 |
| [`PMC5`](#pmc5) | Zaman çizelgesi aktivite türleri | 5 |
| [`PMC6`](#pmc6) | Görev tanımları | 2 |
| [`PMG2`](#pmg2) | Proje aşamalarının açık konuları | 12 |
| [`PMG3`](#pmg3) | Proje aşamalarının ek dosyaları | 6 |
| [`PHA3`](#pha3) | Alt proje aşamalarının ek dosyaları | 6 |
| [`PMG5`](#pmg5) | Proje aşamalarında çalışan kişiler | 3 |
| [`PHA5`](#pha5) | Alt proje aşamalarında çalışan kişiler | 3 |
| [`PMG6`](#pmg6) | Proje aşamalarının aktiviteleri | 6 |
| [`PHA6`](#pha6) | Alt proje aşamalarının aktiviteleri | 6 |
| [`PMG7`](#pmg7) | Proje aşamalarının üretim emirleri | 7 |
| [`PHA7`](#pha7) | Alt proje aşamalarının üretim emirleri | 7 |
| [`PMC3`](#pmc3) | Açık konu alanı tanımları | 2 |
| [`PMC4`](#pmc4) | Açık konu önceliği tanımları | 2 |

## OPMG

Proje kartları (proje yönetimi modülü)

> Belge satırındaki `Project` alanı bu tabloya değil finansal proje tablosuna (`OPRJ`) bağlanır. İkisi arasındaki bağ `FIPROJECT` alanıdır.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `DocNum` | int |  | Proje numarası |
| `Series` | int |  | Numara serisi |
| `NAME` | nvarchar | 254 | Proje adı |
| `TYP` | char | 1 | Proje türü (E: Dış, I: İç) * |
| `STATUS` | char | 1 | Durum |
| `CARDCODE` | nvarchar | 15 | Muhatap kodu |
| `CARDNAME` | nvarchar | 100 | Muhatap adı |
| `CONTACT` | int |  | İlgili kişinin iç numarası |
| `EMPLOYEE` | int |  | Satış elemanı kodu |
| `OWNER` | int |  | Sahibi |
| `START` | datetime |  | Başlangıç tarihi |
| `DUEDATE` | datetime |  | Bitmesi gereken tarih |
| `CLOSING` | datetime |  | Kapanış tarihi |
| `FINISHED` | numeric | 19,6 | Tamamlanma oranı (%) |
| `FIPROJECT` | nvarchar | 20 | Finansal proje kodu |
| `WithPhases` | char | 1 | Alt projeli mi |
| `RISK` | char | 1 | Risk düzeyi |
| `TERRITORY` | int |  | Bölge |
| `BPLid` | int |  | Şube numarası |
| `Free_Text` | ntext |  | Serbest metin |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CARDCODE` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CARDCODE` = `CardCode` |
| `EMPLOYEE` | [`OSLP`](02-is-ortaklari.md#oslp) | `EMPLOYEE` = `SlpCode` |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OWNER` = `empID` |
| `FIPROJECT` | [`OPRJ`](01-finans.md#oprj) | `FIPROJECT` = `PrjCode` |
| `BPLid` | [`OBPL`](17-yonetim.md#obpl) | `BPLid` = `BPLId` |

## PMG1

Proje aşamaları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `POS` | int |  | Aşamanın sırası |
| `Task` | int |  | Görev türü |
| `DSCRIPTION` | ntext |  | Açıklama |
| `START` | datetime |  | Başlangıç tarihi |
| `CLOSE` | datetime |  | Bitmesi gereken tarih |
| `FINISHDATE` | datetime |  | Tamamlandığı tarih |
| `FINISH` | char | 1 | Tamamlandı mı |
| `PERCENT` | numeric | 19,6 | Projeye katkı oranı (%) |
| `EXPCOSTS` | numeric | 19,6 | Planlanan maliyet |
| `OpenAmtAR` | numeric | 19,6 | Açık satış tutarı |
| `InvAmtAR` | numeric | 19,6 | Faturalanan satış tutarı |
| `OpenAmtAP` | numeric | 19,6 | Açık satın alma tutarı |
| `InvAmtAP` | numeric | 19,6 | Faturalanan satın alma tutarı |
| `OWNER` | int |  | Sahibi |
| `StageDep1` | int |  | Bağlı olduğu aşama |
| `UniqueID` | nvarchar | 50 | Benzersiz kimlik |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |
| `StageID` | [`PMC2`](#pmc2) | `StageID` = `StageID` |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OWNER` = `empID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## PMG4

Proje aşamalarına bağlı belgeler

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `TYP` | int |  | Belge türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DOCNUM` | int |  | Belge numarası |
| `DocDate` | datetime |  | Belge tarihi |
| `LineNum` | int |  | Belgenin satır numarası |
| `Total` | numeric | 19,6 | Tutar |
| `Status` | char | 1 | Satır durumu |
| `Chargeable` | char | 1 | Faturalanabilir mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |

## PMG8

Proje özeti: bütçe, gelir, gider ve maliyet

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `PhBudget` | numeric | 19,6 | Bütçe |
| `OpenAmtAP` | numeric | 19,6 | Açık satın alma tutarı |
| `InvoicedAP` | numeric | 19,6 | Faturalanan satın alma tutarı |
| `TotalAP` | numeric | 19,6 | Satın alma toplamı |
| `TotVarAP` | numeric | 19,6 | Satın alma bütçe farkı |
| `PoPhAmt` | numeric | 19,6 | Olası satış tutarı |
| `OpenAmtAR` | numeric | 19,6 | Açık satış tutarı |
| `InvoicedAR` | numeric | 19,6 | Faturalanan satış tutarı |
| `TotalAR` | numeric | 19,6 | Satış toplamı |
| `ActICCost` | numeric | 19,6 | Gerçekleşen malzeme maliyeti |
| `ActRCCost` | numeric | 19,6 | Gerçekleşen kaynak maliyeti |
| `ActAddCost` | numeric | 19,6 | Gerçekleşen ek maliyet |
| `ActPrCost` | numeric | 19,6 | Gerçekleşen ürün maliyeti |
| `TotalVar` | numeric | 19,6 | Toplam fark |
| `DueDate` | datetime |  | Bitmesi gereken tarih |
| `CloseDate` | datetime |  | Kapanış tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |

## OPHA

Alt projeler

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | int |  | Alt proje numarası |
| `NAME` | nvarchar | 254 | Alt proje adı |
| `ProjectID` | int |  | Projenin iç numarası |
| `ParentID` | int |  | Üst alt projenin iç numarası |
| `Level` | int |  | Kaçıncı düzeyde olduğu |
| `TYP` | int |  | Alt proje türü |
| `STATUS` | char | 1 | Durum |
| `OWNER` | int |  | Sahibi |
| `START` | datetime |  | Başlangıç tarihi |
| `DUEDATE` | datetime |  | Bitmesi gereken tarih |
| `END` | datetime |  | Bitiş tarihi |
| `FINISHED` | numeric | 19,6 | Tamamlanma oranı (%) |
| `CONTRIB` | numeric | 19,6 | Projeye katkı oranı (%) |
| `PLANNED` | numeric | 19,6 | Planlanan maliyet |
| `COST` | numeric | 19,6 | Gerçekleşen maliyet |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ProjectID` | [`OPMG`](#opmg) | `ProjectID` = `AbsEntry` |
| `ParentID` | [`OPHA`](#opha) | `ParentID` = `AbsEntry` |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OWNER` = `empID` |

## PHA1

Alt proje aşamaları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `POS` | int |  | Aşamanın sırası |
| `Task` | int |  | Görev türü |
| `DSCRIPTION` | ntext |  | Açıklama |
| `START` | datetime |  | Başlangıç tarihi |
| `CLOSE` | datetime |  | Bitmesi gereken tarih |
| `FINISHDATE` | datetime |  | Tamamlandığı tarih |
| `FINISH` | char | 1 | Tamamlandı mı |
| `PERCENT` | numeric | 19,6 | Projeye katkı oranı (%) |
| `EXPCOSTS` | numeric | 19,6 | Planlanan maliyet |
| `OpenAmtAR` | numeric | 19,6 | Açık satış tutarı |
| `InvAmtAR` | numeric | 19,6 | Faturalanan satış tutarı |
| `OpenAmtAP` | numeric | 19,6 | Açık satın alma tutarı |
| `InvAmtAP` | numeric | 19,6 | Faturalanan satın alma tutarı |
| `OWNER` | int |  | Sahibi |
| `StageDep1` | int |  | Bağlı olduğu aşama |
| `UniqueID` | nvarchar | 50 | Benzersiz kimlik |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |
| `StageID` | [`PMC2`](#pmc2) | `StageID` = `StageID` |
| `OWNER` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OWNER` = `empID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## PHA4

Alt proje aşamalarına bağlı belgeler

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `TYP` | int |  | Belge türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DOCNUM` | int |  | Belge numarası |
| `DocDate` | datetime |  | Belge tarihi |
| `LineNum` | int |  | Belgenin satır numarası |
| `Total` | numeric | 19,6 | Tutar |
| `Status` | char | 1 | Satır durumu |
| `Chargeable` | char | 1 | Faturalanabilir mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |

## PHA8

Alt proje özeti: bütçe, gelir, gider ve maliyet

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `PhBudget` | numeric | 19,6 | Bütçe |
| `OpenAmtAP` | numeric | 19,6 | Açık satın alma tutarı |
| `InvoicedAP` | numeric | 19,6 | Faturalanan satın alma tutarı |
| `TotalAP` | numeric | 19,6 | Satın alma toplamı |
| `TotVarAP` | numeric | 19,6 | Satın alma bütçe farkı |
| `PoPhAmt` | numeric | 19,6 | Olası satış tutarı |
| `OpenAmtAR` | numeric | 19,6 | Açık satış tutarı |
| `InvoicedAR` | numeric | 19,6 | Faturalanan satış tutarı |
| `TotalAR` | numeric | 19,6 | Satış toplamı |
| `ActICCost` | numeric | 19,6 | Gerçekleşen malzeme maliyeti |
| `ActRCCost` | numeric | 19,6 | Gerçekleşen kaynak maliyeti |
| `ActAddCost` | numeric | 19,6 | Gerçekleşen ek maliyet |
| `ActPrCost` | numeric | 19,6 | Gerçekleşen ürün maliyeti |
| `TotalVar` | numeric | 19,6 | Toplam fark |
| `DueDate` | datetime |  | Bitmesi gereken tarih |
| `CloseDate` | datetime |  | Kapanış tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |

## PHA2

Alt proje aşamalarının açık konuları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `AREA` | int |  | Konu alanı |
| `PRIORITY` | int |  | Öncelik |
| `REMARKS` | ntext |  | Açıklama |
| `CLOSED` | char | 1 | Kapandı mı |
| `SOLUTION` | nvarchar | 254 | Çözüm |
| `RESPNSIBLE` | int |  | Sorumlu |
| `ENTERED` | int |  | Kaydeden |
| `DATE` | datetime |  | Kayıt tarihi |
| `EFFORT` | numeric | 19,6 | Emek maliyeti |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |

## OTSH

Zaman çizelgesi başlığı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `DocNum` | int |  | Çizelge numarası |
| `ProjectID` | int |  | Projenin iç numarası |
| `Type` | char | 1 | Çizelgeyi dolduranın türü |
| `UserID` | int |  | Dolduranın numarası |
| `FirstName` | nvarchar | 50 | Ad |
| `LastName` | nvarchar | 50 | Soyad |
| `Department` | smallint |  | Departman |
| `DateFrom` | datetime |  | Başlangıç tarihi |
| `DateTo` | datetime |  | Bitiş tarihi |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ProjectID` | [`OPMG`](#opmg) | `ProjectID` = `AbsEntry` |

## TSH1

Zaman çizelgesi satırları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Çizelgenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `Date` | datetime |  | Çalışma tarihi |
| `ActType` | int |  | Aktivite türü |
| `LaborItem` | nvarchar | 50 | İşçilik kalemi |
| `StartTime` | int |  | Başlangıç saati |
| `EndTime` | int |  | Bitiş saati |
| `Break` | int |  | Mola süresi |
| `EffectTm` | int |  | Net çalışma süresi |
| `BillableTm` | int |  | Faturalanabilir süre |
| `NonBillTm` | int |  | Faturalanmayan süre |
| `ProjectID` | int |  | Projenin veya alt projenin iç numarası |
| `StageID` | int |  | Aşama numarası |
| `FiProject` | nvarchar | 20 | Finansal proje kodu |
| `CostCenter` | nvarchar | 8 | Masraf merkezi |
| `ServCall` | int |  | Servis çağrısının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OTSH`](#otsh) | `AbsEntry` = `AbsEntry` |
| `ActType` | [`PMC5`](#pmc5) | `ActType` = `ActTypeID` |
| `LaborItem` | [`OITM`](05-stok.md#oitm) | `LaborItem` = `ItemCode` |
| `FiProject` | [`OPRJ`](01-finans.md#oprj) | `FiProject` = `PrjCode` |
| `CostCenter` | [`OPRC`](01-finans.md#oprc) | `CostCenter` = `PrcCode` |
| `ServCall` | [`OSCL`](13-servis.md#oscl) | `ServCall` = `callID` |

## PMC1

Alt proje türü tanımları

**Birincil anahtar:** `PhaseID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PhaseID` | int |  | Tür numarası |
| `Name` | nvarchar | 100 | Tür adı |

## PMC2

Aşama tanımları

**Birincil anahtar:** `StageID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `StageID` | int |  | Aşama numarası |
| `Name` | nvarchar | 100 | Aşama adı |
| `Dscription` | nvarchar | 254 | Açıklama |

## PMC5

Zaman çizelgesi aktivite türleri

**Birincil anahtar:** `ActTypeID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActTypeID` | int |  | Aktivite türü numarası |
| `ActType` | nvarchar | 100 | Aktivite türü adı |
| `LaborItem` | nvarchar | 50 | İşçilik kalemi |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Absence` | char | 1 | Devamsızlık mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `LaborItem` | [`OITM`](05-stok.md#oitm) | `LaborItem` = `ItemCode` |

## PMC6

Görev tanımları

**Birincil anahtar:** `TaskID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaskID` | int |  | Görev numarası |
| `Name` | nvarchar | 100 | Görev adı |

## PMG2

Proje aşamalarının açık konuları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `AREA` | int |  | Konu alanı |
| `PRIORITY` | int |  | Öncelik |
| `REMARKS` | ntext |  | Açıklama |
| `CLOSED` | char | 1 | Kapandı mı |
| `SOLUTION` | nvarchar | 254 | Çözüm |
| `RESPNSIBLE` | int |  | Sorumlu |
| `ENTERED` | int |  | Kaydeden |
| `DATE` | datetime |  | Kayıt tarihi |
| `EFFORT` | numeric | 19,6 | Emek maliyeti |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |

## PMG3

Proje aşamalarının ek dosyaları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `PATH` | ntext |  | Dosya klasörü |
| `FILE` | nvarchar | 100 | Dosya adı |
| `DATE` | datetime |  | Eklenme tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |

## PHA3

Alt proje aşamalarının ek dosyaları

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `PATH` | ntext |  | Dosya klasörü |
| `FILE` | nvarchar | 100 | Dosya adı |
| `DATE` | datetime |  | Eklenme tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |

## PMG5

Proje aşamalarında çalışan kişiler

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |

## PHA5

Alt proje aşamalarında çalışan kişiler

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |

## PMG6

Proje aşamalarının aktiviteleri

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `ACTIVITYID` | int |  | Aktivite numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |
| `ACTIVITYID` | [`OCLG`](14-crm.md#oclg) | `ACTIVITYID` = `ClgCode` |

## PHA6

Alt proje aşamalarının aktiviteleri

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `ACTIVITYID` | int |  | Aktivite numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |
| `ACTIVITYID` | [`OCLG`](14-crm.md#oclg) | `ACTIVITYID` = `ClgCode` |

## PMG7

Proje aşamalarının üretim emirleri

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `DocEntry` | int |  | Üretim emrinin iç numarası |
| `DOCNUM` | int |  | Üretim emrinin numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](#opmg) | `AbsEntry` = `AbsEntry` |
| `DocEntry` | [`OWOR`](09-uretim.md#owor) | `DocEntry` = `DocEntry` |

## PHA7

Alt proje aşamalarının üretim emirleri

**Birincil anahtar:** `AbsEntry`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `StageID` | int |  | Aşama numarası |
| `DocEntry` | int |  | Üretim emrinin iç numarası |
| `DOCNUM` | int |  | Üretim emrinin numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](#opha) | `AbsEntry` = `AbsEntry` |
| `DocEntry` | [`OWOR`](09-uretim.md#owor) | `DocEntry` = `DocEntry` |

## PMC3

Açık konu alanı tanımları

**Birincil anahtar:** `AreaID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AreaID` | int |  | Alan numarası |
| `Name` | nvarchar | 100 | Alan adı |

## PMC4

Açık konu önceliği tanımları

**Birincil anahtar:** `PriorityID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PriorityID` | int |  | Öncelik numarası |
| `Name` | nvarchar | 100 | Öncelik adı |
