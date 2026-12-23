# Rapor, Sorgu ve Entegrasyon Modülü

[← Ana sayfa](../README.md) · 37 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OQWZ`](#oqwz) | Sorgu sihirbazıyla hazırlanan sorgular | 2 |
| [`QWZ1`](#qwz1) | Sihirbaz sorgusunun tabloları | 6 |
| [`QWZ2`](#qwz2) | Sihirbaz sorgusunun sonuç alanları | 9 |
| [`QWZ3`](#qwz3) | Sihirbaz sorgusunun koşulları | 8 |
| [`OSQR`](#osqr) | Programla gelen sistem sorguları | 5 |
| [`OSRA`](#osra) | Zamanlanmış raporlar | 12 |
| [`SRA1`](#sra1) | Zamanlanmış raporun parametreleri | 6 |
| [`SRA2`](#sra2) | Zamanlanmış raporun çalışma sonuçları | 7 |
| [`SRA3`](#sra3) | Zamanlanmış raporun alıcıları | 9 |
| [`RITM`](#ritm) | Yazdırma tasarımının (PLD) öğeleri | 10 |
| [`RDC1`](#rdc1) | Yazdırma tasarımının diğer dillerdeki sürümleri | 6 |
| [`RPRS`](#rprs) | Yazdırma sıraları: bir belgede birden çok tasarımı birlikte basma | 5 |
| [`PRS1`](#prs1) | Yazdırma sırasındaki tasarımlar | 6 |
| [`OFLT`](#oflt) | Kullanıcıların rapor seçim ölçütleri | 10 |
| [`OKPI`](#okpi) | Performans göstergeleri (KPI) | 13 |
| [`OWPK`](#owpk) | Pano paketleri | 9 |
| [`ODAB`](#odab) | Panolar | 8 |
| [`CPRF`](#cprf) | Kullanıcıların ekran sütun ayarları | 9 |
| [`OGFL`](#ogfl) | Kullanıcıların ekran tablosu süzgeçleri | 4 |
| [`GFL1`](#gfl1) | Ekran tablosu süzgecinin kuralları | 8 |
| [`CUMI`](#cumi) | Kullanıcı menüsündeki öğeler | 9 |
| [`ORLD`](#orld) | Belge akışında otomatik referans alanlarının kuralları | 4 |
| [`RLD1`](#rld1) | Referans kuralının kaynak ve hedef alanları | 6 |
| [`CTNS`](#ctns) | Hangi nesnelerde işlem bildirimi (transaction notification) çalıştığı | 5 |
| [`ECM1`](#ecm1) | Elektronik belge iletişim türlerinin ayarları | 7 |
| [`ECM3`](#ecm3) | Elektronik belge gönderimlerinin durum ve hata kayıtları | 8 |
| [`ECM4`](#ecm4) | Gelen elektronik belgelerin eşleştirme kuralları | 8 |
| [`ECM5`](#ecm5) | Elektronik gönderime bağlı belgeler | 6 |
| [`EML1`](#eml1) | Gönderilen e-postaya eklenen belgeler | 5 |
| [`OFRM`](#ofrm) | Elektronik dosya biçimleri (banka ve e-belge dosyaları) | 8 |
| [`OSVM`](#osvm) | Kod eşleştirmesi yapılan dış sistemler | 3 |
| [`OMPO`](#ompo) | Dış sistemle kodu eşlenen kayıtlar | 3 |
| [`MPO1`](#mpo1) | Kaydın dış sistemlerdeki kodları | 4 |
| [`OCIP`](#ocip) | Entegrasyon paketleri | 4 |
| [`OBSJ`](#obsj) | Arka planda çalışan zamanlanmış işler | 8 |
| [`BSJ1`](#bsj1) | Arka plan işinin adımları | 8 |
| [`ODMW`](#odmw) | Veri aktarma (dışa verme) paketleri | 4 |

## OQWZ

Sorgu sihirbazıyla hazırlanan sorgular

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Sorgu numarası |
| `Name` | nvarchar | 50 | Sorgu adı |

## QWZ1

Sihirbaz sorgusunun tabloları

**Birincil anahtar:** `Code`, `Numerator` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Sorgu numarası |
| `Numerator` | int |  | Tablonun sırası |
| `FileCode` | nvarchar | 20 | Tablo adı |
| `DoJoin` | char | 1 | Birleştirme yapılsın mı |
| `JoinToTbl` | int |  | Birleştirildiği tablonun sırası |
| `OuterJoin` | char | 1 | Dış birleştirme mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OQWZ`](#oqwz) | `Code` = `Code` |

## QWZ2

Sihirbaz sorgusunun sonuç alanları

**Birincil anahtar:** `Code`, `Numerator` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Sorgu numarası |
| `Numerator` | int |  | Alanın sırası |
| `FileCode` | nvarchar | 20 | Tablo adı |
| `FieldAlias` | nvarchar | 10 | Alan adı |
| `Title` | nvarchar | 30 | Başlık |
| `SortOrder` | int |  | Sıralama düzeyi |
| `SortType` | char | 1 | Sıralama yönü |
| `GroupBy` | char | 1 | Gruplama yapılsın mı |
| `AgregType` | int |  | Toplama işlevi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OQWZ`](#oqwz) | `Code` = `Code` |

## QWZ3

Sihirbaz sorgusunun koşulları

**Birincil anahtar:** `Code`, `Numerator` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Sorgu numarası |
| `Numerator` | int |  | Koşulun sırası |
| `FileCode` | nvarchar | 20 | Tablo adı |
| `FieldAlias` | nvarchar | 30 | Alan adı |
| `Operation` | int |  | Karşılaştırma işlemi |
| `CondVal` | nvarchar | 254 | Değer |
| `CondEndVal` | nvarchar | 254 | Bitiş değeri |
| `Relatship` | int |  | Sonraki koşulla ilişkisi (ve, veya) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OQWZ`](#oqwz) | `Code` = `Code` |

## OSQR

Programla gelen sistem sorguları

**Birincil anahtar:** `IntrnalKey`, `QCategory` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IntrnalKey` | int |  | Sorgu numarası |
| `QCategory` | int |  | Kategori numarası |
| `QName` | nvarchar | 100 | Sorgu adı |
| `QString` | ntext |  | Sorgunun metni |
| `QType` | char | 1 | Sorgu türü |

## OSRA

Zamanlanmış raporlar

**Birincil anahtar:** `ActionCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActionCode` | int |  | Zamanlama kodu |
| `Title` | nvarchar | 100 | Başlık |
| `ReportType` | int |  | Rapor türü |
| `UserKey` | int |  | Çalıştıran kullanıcı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `RunDate` | datetime |  | Sıradaki çalışma tarihi |
| `RunTime` | int |  | Sıradaki çalışma saati |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `RcrType` | char | 1 | Yinelenme türü |
| `RcrIntervl` | int |  | Yinelenme aralığı |
| `Notes` | ntext |  | Notlar |

## SRA1

Zamanlanmış raporun parametreleri

**Birincil anahtar:** `ActionCode`, `ParamCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActionCode` | int |  | Zamanlama kodu |
| `ParamCode` | int |  | Parametre kodu |
| `KeyString` | nvarchar | 32 | Parametre anahtarı |
| `ValString` | ntext |  | Değer (metin) |
| `ValNumber` | int |  | Değer (sayı) |
| `ValMoney` | numeric | 19,6 | Değer (tutar) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActionCode` | [`OSRA`](#osra) | `ActionCode` = `ActionCode` |

## SRA2

Zamanlanmış raporun çalışma sonuçları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActionCode` | int |  | Zamanlama kodu |
| `Date` | datetime |  | Çalışma tarihi |
| `Time` | int |  | Çalışma saati |
| `Status` | char | 1 | Durum |
| `ReturnCode` | int |  | Dönüş kodu |
| `ReturnStr` | nvarchar | 250 | Dönüş mesajı |
| `ResLog` | image |  | Çalışma kaydı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActionCode` | [`OSRA`](#osra) | `ActionCode` = `ActionCode` |

## SRA3

Zamanlanmış raporun alıcıları

**Birincil anahtar:** `ActionCode`, `RecipCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActionCode` | int |  | Zamanlama kodu |
| `RecipCode` | int |  | Alıcı numarası |
| `ObjType` | nvarchar | 20 | Alıcının nesne türü |
| `ObjCode` | nvarchar | 50 | Alıcının kodu |
| `Name` | nvarchar | 155 | Alıcının adı |
| `SendInter` | char | 1 | Program içinden gönderilsin mi |
| `SendEmail` | char | 1 | E-posta gönderilsin mi |
| `Email` | nvarchar | 100 | E-posta adresi |
| `AttachPDF` | char | 1 | PDF eklensin mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActionCode` | [`OSRA`](#osra) | `ActionCode` = `ActionCode` |

## RITM

Yazdırma tasarımının (PLD) öğeleri

> Bir tasarımda hangi alanın basıldığını bulmak için kullanılır.

**Birincil anahtar:** `DocCode`, `ItemId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocCode` | nvarchar | 8 | Tasarım kodu |
| `ItemId` | smallint |  | Öğe numarası |
| `Type` | smallint |  | Öğe türü |
| `Container` | smallint |  | Üst öğe türü |
| `VISIBLE` | char | 1 | Görünür mü |
| `ItemLeft` | smallint |  | Sol konum |
| `ItemTop` | smallint |  | Üst konum |
| `Width` | smallint |  | Genişlik |
| `Height` | smallint |  | Yükseklik |
| `SupZeros` | char | 1 | Sıfırlar gizlensin mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocCode` | [`RDOC`](17-yonetim.md#rdoc) | `DocCode` = `DocCode` |

## RDC1

Yazdırma tasarımının diğer dillerdeki sürümleri

**Birincil anahtar:** `DocCode`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocCode` | nvarchar | 8 | Tasarım kodu |
| `LineNum` | int |  | Satır numarası |
| `LangCode` | int |  | Dil |
| `DocName` | nvarchar | 64 | Tasarım adı |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocCode` | [`RDOC`](17-yonetim.md#rdoc) | `DocCode` = `DocCode` |
| `LangCode` | [`OLNG`](17-yonetim.md#olng) | `LangCode` = `Code` |

## RPRS

Yazdırma sıraları: bir belgede birden çok tasarımı birlikte basma

**Birincil anahtar:** `SeqID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SeqID` | int |  | Sıra tanımı numarası |
| `SeqName` | nvarchar | 254 | Sıra tanımı adı |
| `ObjectID` | int |  | Belgenin nesne türü |
| `SubDocType` | smallint |  | Belge alt türü |
| `LineNum` | smallint |  | Ekrandaki sıra |

## PRS1

Yazdırma sırasındaki tasarımlar

**Birincil anahtar:** `SeqID`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SeqID` | int |  | Sıra tanımı numarası |
| `LineNum` | smallint |  | Satır numarası |
| `LaytCode` | nvarchar | 8 | Tasarım kodu |
| `NumCopy` | smallint |  | Kopya sayısı |
| `Printer` | nvarchar | 100 | Yazıcı |
| `UsrQuery` | int |  | Basılma koşulunu belirleyen sorgu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SeqID` | [`RPRS`](#rprs) | `SeqID` = `SeqID` |
| `LaytCode` | [`RDOC`](17-yonetim.md#rdoc) | `LaytCode` = `DocCode` |

## OFLT

Kullanıcıların rapor seçim ölçütleri

> Rapor ekranlarında kaydedilen süzgeçlerdir. 292 alanın yalnızca başlıcaları yazıldı.

**Birincil anahtar:** `FormNum`, `UserSign`, `FilterName`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FormNum` | nvarchar | 20 | Rapor ekranının numarası |
| `UserSign` | smallint |  | Kullanıcının iç numarası |
| `FilterName` | nvarchar | 30 | Süzgeç adı |
| `CardFrom1` | nvarchar | 15 | Muhatap başlangıcı |
| `CardTo1` | nvarchar | 15 | Muhatap bitişi |
| `ItmFrom1` | nvarchar | 50 | Kalem başlangıcı |
| `ItmTo1` | nvarchar | 50 | Kalem bitişi |
| `ItmGroup` | smallint |  | Kalem grubu |
| `ClienGroup` | smallint |  | Müşteri grubu |
| `VendGroup` | smallint |  | Satıcı grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## OKPI

Performans göstergeleri (KPI)

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 250 | Gösterge kodu |
| `Name` | nvarchar | 250 | Gösterge adı |
| `Desc` | nvarchar | 254 | Açıklama |
| `ValueQid` | int |  | Değer sorgusu |
| `GoalQid` | nvarchar | 11 | Hedef sorgusu |
| `TrendQid` | int |  | Eğilim sorgusu |
| `GoalValue` | numeric | 19,6 | Hedef değer |
| `SBetter` | char | 1 | Küçük değer mi daha iyi |
| `MeasUnit` | nvarchar | 50 | Ölçü birimi |
| `IsSystem` | char | 1 | Sistem göstergesi mi |
| `Author` | nvarchar | 32 | Hazırlayan |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

## OWPK

Pano paketleri

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PackagCode` | nvarchar | 32 | Paket kodu |
| `PackagName` | nvarchar | 100 | Paket adı |
| `Note` | ntext |  | Açıklama |
| `PackagType` | char | 1 | Paket türü |
| `SourceType` | nvarchar | 20 | Sorgu kaynağının türü |
| `Author` | nvarchar | 32 | Hazırlayan |
| `IsSystem` | char | 1 | Sistem paketi mi |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

## ODAB

Panolar

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PackEntry` | int |  | Paketin iç numarası |
| `DashbdCode` | nvarchar | 32 | Pano kodu |
| `DashbdName` | nvarchar | 100 | Pano adı |
| `Status` | char | 1 | Durum |
| `JobFlag` | char | 1 | Zamanlanmış mı |
| `RenewDate` | datetime |  | Son yenilenme tarihi |
| `RenewTime` | smallint |  | Son yenilenme saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PackEntry` | [`OWPK`](#owpk) | `PackEntry` = `AbsEntry` |

## CPRF

Kullanıcıların ekran sütun ayarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Ekran numarası |
| `ItemID` | nvarchar | 50 | Ekrandaki öğe |
| `ColID` | nvarchar | 60 | Sütun |
| `UserSign` | smallint |  | Kullanıcının iç numarası |
| `Width` | int |  | Genişlik |
| `VisInForm` | char | 1 | Görünür mü |
| `EditInForm` | char | 1 | Düzenlenebilir mi |
| `VisualIndx` | int |  | Sütun sırası |
| `TPLId` | smallint |  | Ekran şablonu numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## OGFL

Kullanıcıların ekran tablosu süzgeçleri

**Birincil anahtar:** `FormID`, `GridID`, `UserCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Ekran numarası |
| `GridID` | nvarchar | 11 | Tablo öğesi |
| `UserCode` | smallint |  | Kullanıcı kodu |
| `DefFilter` | int |  | Varsayılan süzgeç |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserCode` | [`OUSR`](17-yonetim.md#ousr) | `UserCode` = `USER_CODE` |

## GFL1

Ekran tablosu süzgecinin kuralları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Ekran numarası |
| `GridID` | nvarchar | 11 | Tablo öğesi |
| `UserCode` | smallint |  | Kullanıcı kodu |
| `FilterID` | int |  | Süzgeç numarası |
| `GridColumn` | smallint |  | Sütun |
| `FilterRule` | smallint |  | Kural |
| `Value` | nvarchar | 254 | Değer |
| `ValueTo` | nvarchar | 254 | Bitiş değeri |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserCode` | [`OUSR`](17-yonetim.md#ousr) | `UserCode` = `USER_CODE` |

## CUMI

Kullanıcı menüsündeki öğeler

**Birincil anahtar:** `UserSign`, `Id_` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserSign` | smallint |  | Kullanıcının iç numarası |
| `Id_` | int |  | Öğe numarası |
| `Name_` | nvarchar | 100 | Öğe adı |
| `Type_` | char | 1 | Öğe türü |
| `FatherId` | int |  | Üst öğe |
| `SortNum` | int |  | Sıra |
| `ObjType` | nvarchar | 20 | Açtığı kaydın nesne türü |
| `Key_` | nvarchar | 50 | Açtığı kaydın anahtarı |
| `RepPath` | ntext |  | Rapor yolu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## ORLD

Belge akışında otomatik referans alanlarının kuralları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ObjectCode` | nvarchar | 20 | Belgenin nesne türü |
| `DocSubType` | nvarchar | 2 | Belge alt türü |
| `Status` | char | 1 | Durum |

## RLD1

Referans kuralının kaynak ve hedef alanları

**Birincil anahtar:** `AbsEntry`, `OrderNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Kuralın iç numarası |
| `OrderNum` | int |  | Sıra |
| `SourceType` | char | 1 | Kaynak türü |
| `SourceFld` | nvarchar | 50 | Kaynak alan |
| `TargetType` | char | 1 | Hedef türü |
| `TargetFld` | nvarchar | 50 | Hedef alan |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ORLD`](#orld) | `AbsEntry` = `AbsEntry` |

## CTNS

Hangi nesnelerde işlem bildirimi (transaction notification) çalıştığı

> `SBO_SP_TransactionNotification` ve `SBO_SP_PostTransactionNotice` yordamlarının nesne bazında açık olup olmadığını gösterir.

**Birincil anahtar:** `AbsId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Kayıt numarası |
| `ObjectId` | nvarchar | 30 | Nesne türü |
| `EnableTn` | char | 1 | İşlem bildirimi açık mı |
| `EnablePTn` | char | 1 | İşlem sonrası bildirim açık mı |
| `EnableAsyN` | char | 1 | Eş zamansız bildirim açık mı |

## ECM1

Elektronik belge iletişim türlerinin ayarları

**Birincil anahtar:** `Code`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | İletişim türü |
| `LineNum` | int |  | Satır numarası |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `ParamName` | nvarchar | 100 | Parametre adı |
| `ParamValue` | ntext |  | Parametre değeri |
| `ParamType` | nvarchar | 2 | Parametre türü |
| `ParamVisib` | char | 1 | Ekranda görünür mü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OECM`](17-yonetim.md#oecm) | `Code` = `Code` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ECM3

Elektronik belge gönderimlerinin durum ve hata kayıtları

**Birincil anahtar:** `AbsEntry`, `LogNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Gönderimin iç numarası |
| `LogNum` | int |  | Kayıt numarası |
| `LogType` | char | 1 | Kayıt türü |
| `LogMessage` | ntext |  | Mesaj |
| `LogData` | ntext |  | Ayrıntı verisi |
| `LogOpDate` | datetime |  | İşlem tarihi |
| `LogOpTS` | int |  | İşlem saati |
| `ExportFmt` | int |  | Dosya biçimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ECM2`](17-yonetim.md#ecm2) | `AbsEntry` = `AbsEntry` |

## ECM4

Gelen elektronik belgelerin eşleştirme kuralları

**Birincil anahtar:** `AbsEntry`, `Code`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 8 | İletişim türü |
| `LineNum` | int |  | Satır numarası |
| `ObjType` | nvarchar | 20 | Oluşturulacak belgenin nesne türü |
| `ObjXPath` | nvarchar | 254 | Belge türünün XML yolu |
| `FieldType` | char | 1 | Alan türü |
| `FieldXPath` | nvarchar | 254 | Alanın XML yolu |
| `ImportFmt` | int |  | Dosya biçimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OECM`](17-yonetim.md#oecm) | `Code` = `Code` |

## ECM5

Elektronik gönderime bağlı belgeler

**Birincil anahtar:** `AbsEntry`, `LogNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Gönderimin iç numarası |
| `LogNum` | int |  | Kayıt numarası |
| `DocType` | int |  | Belgenin nesne türü |
| `DocAbs` | int |  | Belgenin iç numarası |
| `DocNum` | int |  | Belge numarası |
| `UUID` | nvarchar | 50 | Belgenin tekil kimliği |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ECM2`](17-yonetim.md#ecm2) | `AbsEntry` = `AbsEntry` |

## EML1

Gönderilen e-postaya eklenen belgeler

**Birincil anahtar:** `AbsEntry`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | E-posta kaydının iç numarası |
| `Line` | int |  | Satır numarası |
| `ObjectID` | int |  | Belgenin nesne türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OEML`](17-yonetim.md#oeml) | `AbsEntry` = `AbsEntry` |

## OFRM

Elektronik dosya biçimleri (banka ve e-belge dosyaları)

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Name` | nvarchar | 100 | Biçim adı |
| `FrmatType` | char | 1 | Biçim türü |
| `Encoding` | nvarchar | 100 | Karakter kodlaması |
| `FilePath` | ntext |  | Biçim projesinin yolu |
| `IsSystem` | char | 1 | Sistem biçimi mi |
| `FrmatStats` | char | 1 | Durum |
| `PaymType` | char | 1 | Ödeme türü |

## OSVM

Kod eşleştirmesi yapılan dış sistemler

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `SysType` | char | 1 | Sistem türü |
| `SysDsc` | nvarchar | 50 | Sistem açıklaması |

## OMPO

Dış sistemle kodu eşlenen kayıtlar

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ObjectId` | int |  | Kaydın nesne türü |
| `ObAbsEntry` | nvarchar | 100 | Kaydın iç numarası |

## MPO1

Kaydın dış sistemlerdeki kodları

**Birincil anahtar:** `AbsEntry`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Eşlemenin iç numarası |
| `LineId` | int |  | Satır numarası |
| `ThirdPID` | int |  | Dış sistemin iç numarası |
| `ThirdPVal` | nvarchar | 100 | Dış sistemdeki kod |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OMPO`](#ompo) | `AbsEntry` = `AbsEntry` |
| `ThirdPID` | [`OSVM`](#osvm) | `ThirdPID` = `AbsEntry` |

## OCIP

Entegrasyon paketleri

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 10 | Paket kodu |
| `Name` | nvarchar | 254 | Paket adı |
| `IsEnable` | char | 1 | Etkin mi |

## OBSJ

Arka planda çalışan zamanlanmış işler

**Birincil anahtar:** `ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ID` | int |  | İş numarası |
| `Type` | nvarchar | 100 | İş türü |
| `Desc` | nvarchar | 100 | Açıklama |
| `Status` | char | 1 | Durum |
| `Schedule` | char | 1 | Zamanlama türü |
| `NextDate` | datetime |  | Sıradaki çalışma tarihi |
| `NextTime` | smallint |  | Sıradaki çalışma saati |
| `Message` | nvarchar | 200 | Durum mesajı |

## BSJ1

Arka plan işinin adımları

**Birincil anahtar:** `ID`, `TaskID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ID` | int |  | İş numarası |
| `TaskID` | int |  | Adım numarası |
| `Type` | nvarchar | 50 | Adım türü |
| `Status` | char | 1 | Durum |
| `LastDate` | datetime |  | Son çalışma tarihi |
| `LastTime` | smallint |  | Son çalışma saati |
| `Retry` | int |  | Yeniden deneme sayısı |
| `Message` | nvarchar | 200 | Durum mesajı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ID` | [`OBSJ`](#obsj) | `ID` = `ID` |

## ODMW

Veri aktarma (dışa verme) paketleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Paket kodu |
| `Name` | nvarchar | 20 | Paket adı |
| `CategoryId` | int |  | Kategori |
| `DestPath` | ntext |  | Hedef klasör |
