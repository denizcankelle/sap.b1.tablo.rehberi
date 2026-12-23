# Yönetim, Kullanıcı Alanları ve Onay Modülü

[← Ana sayfa](../README.md) · 52 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OADM`](#oadm) | Şirket ayarları: ad, para birimi, ondalık sayıları | 22 |
| [`ADM1`](#adm1) | Şirket ayarları eki: parçalı adres bilgileri | 10 |
| [`CINF`](#cinf) | Şirket veritabanının sürümü ve yerelleştirmesi | 6 |
| [`OBPL`](#obpl) | Şubeler (iş yerleri) | 15 |
| [`OUSR`](#ousr) | Program kullanıcıları | 15 |
| [`USR3`](#usr3) | Kullanıcı yetkileri | 3 |
| [`USR5`](#usr5) | Kullanıcı giriş kayıtları | 10 |
| [`USR6`](#usr6) | Kullanıcının çalışabildiği şubeler | 2 |
| [`USR7`](#usr7) | Kullanıcının yetki grupları | 4 |
| [`OUGR`](#ougr) | Yetki grupları | 6 |
| [`OUPT`](#oupt) | Yetki ağacı: yetki adları | 5 |
| [`OUDG`](#oudg) | Kullanıcı varsayılan değer grupları | 9 |
| [`ONNM`](#onnm) | Belge numaralama başlığı | 5 |
| [`NNM1`](#nnm1) | Numara serileri | 16 |
| [`NNM2`](#nnm2) | Kullanıcı bazında varsayılan seriler | 4 |
| [`CUFD`](#cufd) | Kullanıcı tanımlı alanlar (UDF) | 12 |
| [`UFD1`](#ufd1) | Kullanıcı tanımlı alanların seçenek listesi | 6 |
| [`OUTB`](#outb) | Kullanıcı tanımlı tablolar (UDT) | 7 |
| [`OUDO`](#oudo) | Kullanıcı tanımlı nesneler (UDO) | 14 |
| [`UDO1`](#udo1) | Kullanıcı nesnesinin alt tabloları | 5 |
| [`UDO2`](#udo2) | Kullanıcı nesnesinin arama alanları | 4 |
| [`UDO3`](#udo3) | Kullanıcı nesnesinin form alanları | 6 |
| [`OALT`](#oalt) | Uyarı (alarm) tanımları | 15 |
| [`OALR`](#oalr) | Gönderilen iç mesajlar ve uyarılar | 8 |
| [`OAIB`](#oaib) | Kullanıcıların gelen kutusu | 7 |
| [`OAOB`](#oaob) | Kullanıcıların giden kutusu | 5 |
| [`OWDD`](#owdd) | Onay bekleyen ve onaylanan belgeler | 16 |
| [`WDD1`](#wdd1) | Onay kaydındaki onaylayanlar ve kararları | 8 |
| [`WDD2`](#wdd2) | Onay kaydını başlatan koşullar | 4 |
| [`OWTM`](#owtm) | Onay şablonları | 6 |
| [`WTM1`](#wtm1) | Onay şablonunun geçerli olduğu kullanıcılar | 2 |
| [`WTM2`](#wtm2) | Onay şablonunun aşamaları | 4 |
| [`WTM3`](#wtm3) | Onay şablonunun geçerli olduğu belge türleri | 2 |
| [`WTM4`](#wtm4) | Onay şablonunun koşulları | 4 |
| [`WTM5`](#wtm5) | Onay şablonunu başlatan sorgular | 2 |
| [`OWST`](#owst) | Onay aşamaları | 5 |
| [`WST1`](#wst1) | Onay aşamasındaki onaylayanlar | 2 |
| [`OUQR`](#ouqr) | Kayıtlı kullanıcı sorguları | 5 |
| [`OQCN`](#oqcn) | Sorgu kategorileri | 3 |
| [`CSHS`](#cshs) | Biçimlendirilmiş aramalar: ekran alanına bağlanan sorgular | 9 |
| [`RDOC`](#rdoc) | Yazdırma tasarımları (PLD ve Crystal Reports) | 6 |
| [`RTYP`](#rtyp) | Yazdırma tasarımlarının belge türleri | 5 |
| [`OATC`](#oatc) | Ek dosya kaydı başlığı | 1 |
| [`ATC1`](#atc1) | Ek dosyalar | 9 |
| [`OEML`](#oeml) | Gönderilen e-postaların kaydı | 11 |
| [`ORCP`](#orcp) | Yinelenen işlem şablonları (abonelik faturası gibi) | 9 |
| [`ORCL`](#orcl) | Yinelenen işlemlerin planlanan tarihleri | 6 |
| [`OMLT`](#omlt) | Çok dilli alan çevirileri başlığı | 4 |
| [`MLT1`](#mlt1) | Çok dilli alan çevirileri | 3 |
| [`OLNG`](#olng) | Diller | 5 |
| [`OECM`](#oecm) | Elektronik belge iletişim türleri | 3 |
| [`ECM2`](#ecm2) | Elektronik belge gönderim kayıtları | 15 |

## OADM

Şirket ayarları: ad, para birimi, ondalık sayıları

> Tek satırlıdır.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Kayıt kodu |
| `CompnyName` | nvarchar | 100 | Şirket adı |
| `CompnyAddr` | nvarchar | 254 | Şirket adresi |
| `Country` | nvarchar | 3 | Ülke kodu |
| `MainCurncy` | nvarchar | 3 | Yerel para birimi |
| `SysCurrncy` | nvarchar | 3 | Sistem para birimi |
| `DirectRate` | char | 1 | Kurun yönü (doğrudan veya dolaylı) |
| `TaxIdNum` | nvarchar | 32 | Vergi numarası |
| `RevOffice` | nvarchar | 100 | Vergi dairesi |
| `SumDec` | smallint |  | Tutarlardaki ondalık sayısı |
| `PriceDec` | smallint |  | Fiyatlardaki ondalık sayısı |
| `QtyDec` | smallint |  | Miktarlardaki ondalık sayısı |
| `RateDec` | smallint |  | Kurlardaki ondalık sayısı |
| `PercentDec` | smallint |  | Yüzdelerdeki ondalık sayısı |
| `DecSep` | char | 1 | Ondalık ayırıcı |
| `ThousSep` | char | 1 | Binlik ayırıcı |
| `DateFormat` | char | 1 | Tarih biçimi |
| `DfltWhs` | nvarchar | 8 | Varsayılan depo |
| `DfltSlp` | smallint |  | Varsayılan satış elemanı |
| `ContInvnt` | char | 1 | Sürekli envanter kullanılıyor mu (Y: Evet, N: Hayır) |
| `MltpBrnchs` | char | 1 | Çok şubeli çalışma açık mı (Y: Evet, N: Hayır) |
| `CurrPeriod` | nvarchar | 10 | Geçerli dönem |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |
| `MainCurncy` | [`OCRN`](01-finans.md#ocrn) | `MainCurncy` = `CurrCode` |
| `SysCurrncy` | [`OCRN`](01-finans.md#ocrn) | `SysCurrncy` = `CurrCode` |
| `DfltWhs` | [`OWHS`](05-stok.md#owhs) | `DfltWhs` = `WhsCode` |

## ADM1

Şirket ayarları eki: parçalı adres bilgileri

**Birincil anahtar:** `Code` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Kayıt kodu |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `Block` | nvarchar | 100 | Mahalle |
| `Building` | nvarchar | 100 | Bina bilgisi |
| `City` | nvarchar | 100 | Şehir |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `County` | nvarchar | 100 | İlçe |
| `State` | nvarchar | 3 | İl veya eyalet kodu |
| `Country` | nvarchar | 3 | Ülke kodu |
| `IntrntAdrs` | nvarchar | 50 | İnternet adresi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## CINF

Şirket veritabanının sürümü ve yerelleştirmesi

> Tek satırlıdır. Şirketin hangi ülke yerelleştirmesiyle açıldığını buradan görürsünüz.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Version` | int |  | Veritabanı sürümü |
| `CompnyName` | nvarchar | 100 | Şirket adı |
| `LawsSet` | nvarchar | 3 | Yerelleştirme (ülke) kodu |
| `EnblVatGrp` | char | 1 | Vergi sistemi (KDV grubu kullanılıyor mu) |
| `EnblExpns` | char | 1 | Ek masraf yönetimi açık mı |
| `EnblRsvINV` | char | 1 | Ayrılmış fatura açık mı |

## OBPL

Şubeler (iş yerleri)

> Çok şubeli çalışma açıksa belgelerdeki `BPLId` buraya bağlanır.

**Birincil anahtar:** `BPLId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `BPLFrName` | nvarchar | 100 | Yabancı dildeki şube adı |
| `VATRegNum` | nvarchar | 12 | Şubenin vergi numarası |
| `TaxIdNum` | nvarchar | 32 | Şubenin vergi kayıt numarası |
| `MainBPL` | char | 1 | Ana şube mi |
| `Disabled` | char | 1 | Kapalı mı (Y: Evet, N: Hayır) |
| `DflCust` | nvarchar | 15 | Varsayılan müşteri |
| `DflVendor` | nvarchar | 15 | Varsayılan satıcı |
| `DflWhs` | nvarchar | 8 | Varsayılan depo |
| `Address` | nvarchar | 254 | Adres |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `City` | nvarchar | 100 | Şehir |
| `County` | nvarchar | 100 | İlçe |
| `Country` | nvarchar | 3 | Ülke kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DflCust` | [`OCRD`](02-is-ortaklari.md#ocrd) | `DflCust` = `CardCode` |
| `DflVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `DflVendor` = `CardCode` |
| `DflWhs` | [`OWHS`](05-stok.md#owhs) | `DflWhs` = `WhsCode` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## OUSR

Program kullanıcıları

> Şifre alanları bu rehbere alınmadı. Raporlarda yalnızca `USER_CODE` ve `U_NAME` alanlarını kullanın.

**Birincil anahtar:** `USERID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USERID` | smallint |  | Kullanıcının iç numarası |
| `USER_CODE` | nvarchar | 25 | Kullanıcı kodu (girişte yazılan) |
| `U_NAME` | nvarchar | 155 | Kullanıcı adı |
| `SUPERUSER` | char | 1 | Süper kullanıcı mı (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `GROUPS` | smallint |  | Kullanıcı grubu |
| `E_Mail` | nvarchar | 100 | E-posta |
| `PortNum` | nvarchar | 50 | Cep telefonu |
| `Department` | smallint |  | Departman |
| `Branch` | smallint |  | Kullanıcı şubesi |
| `DfltsGroup` | nvarchar | 8 | Varsayılan değer grubu |
| `DISCOUNT` | numeric | 19,6 | Verebileceği en yüksek indirim (%) |
| `CashLimit` | char | 1 | Kasa tutarı sınırı var mı |
| `MaxCashSum` | numeric | 19,6 | En yüksek kasa tutarı |
| `Language` | int |  | Dil |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Department` | [`OUDP`](15-insan-kaynaklari.md#oudp) | `Department` = `Code` |
| `Branch` | [`OUBR`](15-insan-kaynaklari.md#oubr) | `Branch` = `Code` |
| `DfltsGroup` | [`OUDG`](#oudg) | `DfltsGroup` = `Code` |
| `Language` | [`OLNG`](#olng) | `Language` = `Code` |

## USR3

Kullanıcı yetkileri

**Birincil anahtar:** `UserLink`, `PermId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserLink` | smallint |  | Kullanıcının iç numarası |
| `PermId` | nvarchar | 20 | Yetki kodu |
| `Permission` | char | 1 | Yetki düzeyi (F: Tam, R: Salt okunur, N: Yok) * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserLink` | [`OUSR`](#ousr) | `UserLink` = `USERID` |
| `PermId` | [`OUPT`](#oupt) | `PermId` = `AbsId` |

## USR5

Kullanıcı giriş kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserCode` | nvarchar | 25 | Kullanıcı kodu |
| `Action` | char | 1 | Yapılan işlem (giriş, çıkış gibi) |
| `ActionBy` | nvarchar | 25 | İşlemi yapan kullanıcı |
| `Date` | datetime |  | Tarih |
| `Time` | int |  | Saat |
| `ClientIP` | nvarchar | 200 | Bilgisayarın IP adresi |
| `ClientName` | nvarchar | 32 | Bilgisayar adı |
| `ProcName` | nvarchar | 80 | Giriş yapan program |
| `ReasonDesc` | nvarchar | 250 | Neden açıklaması |
| `LogoutTime` | int |  | Çıkış saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserCode` | [`OUSR`](#ousr) | `UserCode` = `USER_CODE` |

## USR6

Kullanıcının çalışabildiği şubeler

**Birincil anahtar:** `UserCode`, `BPLId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserCode` | nvarchar | 25 | Kullanıcı kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserCode` | [`OUSR`](#ousr) | `UserCode` = `USER_CODE` |
| `BPLId` | [`OBPL`](#obpl) | `BPLId` = `BPLId` |

## USR7

Kullanıcının yetki grupları

**Birincil anahtar:** `UserId`, `GroupId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserId` | smallint |  | Kullanıcının iç numarası |
| `GroupId` | smallint |  | Yetki grubu numarası |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `DueDate` | datetime |  | Bitiş tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserId` | [`OUSR`](#ousr) | `UserId` = `USERID` |
| `GroupId` | [`OUGR`](#ougr) | `GroupId` = `GroupId` |

## OUGR

Yetki grupları

**Birincil anahtar:** `GroupId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | smallint |  | Grup numarası |
| `GroupName` | nvarchar | 155 | Grup adı |
| `GroupDec` | nvarchar | 155 | Grup açıklaması |
| `GroupType` | char | 1 | Grup türü |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `DueDate` | datetime |  | Bitiş tarihi |

## OUPT

Yetki ağacı: yetki adları

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | nvarchar | 20 | Yetki kodu |
| `Name` | nvarchar | 64 | Yetki adı |
| `FathId` | nvarchar | 20 | Üst yetki kodu |
| `Levels` | smallint |  | Ağaçtaki düzey |
| `VisOrder` | smallint |  | Sıra |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FathId` | [`OUPT`](#oupt) | `FathId` = `AbsId` |

## OUDG

Kullanıcı varsayılan değer grupları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Grup kodu |
| `Name` | nvarchar | 20 | Grup adı |
| `Warehouse` | nvarchar | 8 | Varsayılan depo |
| `SalePerson` | int |  | Varsayılan satış elemanı |
| `CashAcct` | nvarchar | 15 | Varsayılan kasa hesabı |
| `CheckAcct` | nvarchar | 15 | Varsayılan çek hesabı |
| `DflTaxCode` | nvarchar | 8 | Varsayılan vergi kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `Language` | int |  | Dil |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | `Warehouse` = `WhsCode` |
| `SalePerson` | [`OSLP`](02-is-ortaklari.md#oslp) | `SalePerson` = `SlpCode` |
| `CashAcct` | [`OACT`](01-finans.md#oact) | `CashAcct` = `AcctCode` |
| `BPLId` | [`OBPL`](#obpl) | `BPLId` = `BPLId` |

## ONNM

Belge numaralama başlığı

**Birincil anahtar:** `ObjectCode`, `DocSubType`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ObjectCode` | nvarchar | 20 | Belgenin nesne türü |
| `DocSubType` | nvarchar | 2 | Belge alt türü |
| `DfltSeries` | int |  | Varsayılan seri |
| `AutoKey` | int |  | Sıradaki iç numara |
| `DocAlias` | nvarchar | 20 | Belgenin diğer adı |

## NNM1

Numara serileri

> Belge numarası (`DocNum`) ancak seriyle birlikte benzersizdir.

**Birincil anahtar:** `Series` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Series` | int |  | Seri numarası |
| `ObjectCode` | nvarchar | 20 | Belgenin nesne türü |
| `DocSubType` | nvarchar | 2 | Belge alt türü |
| `SeriesName` | nvarchar | 8 | Seri adı |
| `InitialNum` | int |  | İlk numara |
| `NextNumber` | int |  | Sıradaki numara |
| `LastNum` | int |  | Son numara |
| `BeginStr` | nvarchar | 20 | Numaranın ön eki |
| `EndStr` | nvarchar | 20 | Numaranın son eki |
| `NumSize` | int |  | Numara uzunluğu |
| `Indicator` | nvarchar | 10 | Dönem göstergesi |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `IsManual` | char | 1 | Elle numara serisi mi |
| `IsForCncl` | char | 1 | İptal belgeleri serisi mi |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `Remark` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Indicator` | [`OPID`](01-finans.md#opid) | `Indicator` = `Indicator` |
| `BPLId` | [`OBPL`](#obpl) | `BPLId` = `BPLId` |

## NNM2

Kullanıcı bazında varsayılan seriler

**Birincil anahtar:** `ObjectCode`, `DocSubType`, `UserSign` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ObjectCode` | nvarchar | 20 | Belgenin nesne türü |
| `DocSubType` | nvarchar | 2 | Belge alt türü |
| `UserSign` | smallint |  | Kullanıcının iç numarası |
| `Series` | int |  | Varsayılan seri |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserSign` | [`OUSR`](#ousr) | `UserSign` = `USERID` |
| `Series` | [`NNM1`](#nnm1) | `Series` = `Series` |

## CUFD

Kullanıcı tanımlı alanlar (UDF)

> Veritabanındaki alan adı `U_` ve `AliasID` birleşimidir. `AliasID` değeri `Plaka` ise alan `U_Plaka` olur.

> Kullanıcı tablolarında `TableID` başında `@` bulunur.

**Birincil anahtar:** `TableID`, `FieldID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableID` | nvarchar | 21 | Alanın eklendiği tablo |
| `FieldID` | smallint |  | Alan numarası |
| `AliasID` | nvarchar | 50 | Alan adı (başında `U_` olmadan) |
| `Descr` | nvarchar | 80 | Açıklama |
| `TypeID` | char | 1 | Alan tipi (A: Metin, N: Tam sayı, B: Tutar, miktar veya oran, D: Tarih veya saat, M: Uzun metin) |
| `EditType` | char | 1 | Alt tip (S: Tutar, P: Fiyat, Q: Miktar, R: Kur, %: Yüzde, M: Ölçü, T: Saat gibi) * |
| `SizeID` | smallint |  | Veritabanındaki uzunluk |
| `EditSize` | smallint |  | Ekrandaki uzunluk |
| `Dflt` | nvarchar | 254 | Varsayılan değer |
| `NotNull` | char | 1 | Zorunlu mu (Y: Evet, N: Hayır) |
| `RTable` | nvarchar | 21 | Bağlı kullanıcı tablosu |
| `RelUDO` | nvarchar | 20 | Bağlı kullanıcı nesnesi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RTable` | [`OUTB`](#outb) | `RTable` = `TableName` |
| `RelUDO` | [`OUDO`](#oudo) | `RelUDO` = `Code` |

## UFD1

Kullanıcı tanımlı alanların seçenek listesi

**Birincil anahtar:** `TableID`, `FieldID`, `IndexID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableID` | nvarchar | 21 | Alanın eklendiği tablo |
| `FieldID` | smallint |  | Alan numarası |
| `IndexID` | smallint |  | Seçenek sırası |
| `FldValue` | nvarchar | 254 | Kaydedilen değer |
| `Descr` | nvarchar | 254 | Ekranda görünen açıklama |
| `FldDate` | datetime |  | Tarih değeri |

## OUTB

Kullanıcı tanımlı tablolar (UDT)

> Veritabanındaki tablo adı `@` ile başlar: `TableName` değeri `ARACLAR` ise tablo `[@ARACLAR]` (SQL Server) veya `"@ARACLAR"` (HANA) olarak yazılır.

**Birincil anahtar:** `TableName`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableName` | nvarchar | 20 | Tablo adı (başında `@` olmadan) |
| `Descr` | nvarchar | 30 | Açıklama |
| `TblNum` | int |  | Tablo numarası |
| `ObjectType` | nvarchar | 20 | Tablo türü (0: Nesnesiz, 1: Ana veri, 2: Ana veri satırı, 3: Belge, 4: Belge satırı, 5: Nesnesiz, numarası kendiliğinden artan) * |
| `UsedInObj` | nvarchar | 20 | Kullanıldığı nesne |
| `LogTable` | nvarchar | 20 | Geçmiş tablosu |
| `Archivable` | char | 1 | Arşivlenebilir mi |

## OUDO

Kullanıcı tanımlı nesneler (UDO)

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Nesne kodu |
| `Name` | nvarchar | 100 | Nesne adı |
| `TableName` | nvarchar | 19 | Başlık tablosu |
| `LogTable` | nvarchar | 20 | Geçmiş tablosu |
| `TYPE` | char | 1 | Nesne türü (1: Ana veri, 3: Belge) |
| `MngSeries` | char | 1 | Seri kullanıyor mu (Y: Evet, N: Hayır) |
| `CanDelete` | char | 1 | Silinebilir mi (Y: Evet, N: Hayır) |
| `CanCancel` | char | 1 | İptal edilebilir mi (Y: Evet, N: Hayır) |
| `CanClose` | char | 1 | Kapatılabilir mi (Y: Evet, N: Hayır) |
| `CanFind` | char | 1 | Aranabilir mi (Y: Evet, N: Hayır) |
| `CanLog` | char | 1 | Geçmişi tutuluyor mu (Y: Evet, N: Hayır) |
| `CanApprove` | char | 1 | Onaya girebilir mi (Y: Evet, N: Hayır) |
| `MenuItem` | char | 1 | Menüde görünsün mü |
| `MenuCapt` | nvarchar | 254 | Menü adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TableName` | [`OUTB`](#outb) | `TableName` = `TableName` |

## UDO1

Kullanıcı nesnesinin alt tabloları

**Birincil anahtar:** `Code`, `SonNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Nesne kodu |
| `SonNum` | int |  | Alt tablo sırası |
| `TableName` | nvarchar | 19 | Alt tablo adı |
| `LogName` | nvarchar | 20 | Geçmiş tablosu |
| `SonName` | nvarchar | 100 | Alt tablonun nesne adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OUDO`](#oudo) | `Code` = `Code` |
| `TableName` | [`OUTB`](#outb) | `TableName` = `TableName` |

## UDO2

Kullanıcı nesnesinin arama alanları

**Birincil anahtar:** `Code`, `ColumnNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Nesne kodu |
| `ColumnNum` | int |  | Alan sırası |
| `ColAlias` | nvarchar | 52 | Alan adı |
| `ColumnDesc` | nvarchar | 80 | Alan açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OUDO`](#oudo) | `Code` = `Code` |

## UDO3

Kullanıcı nesnesinin form alanları

**Birincil anahtar:** `Code`, `ColumnNum`, `SonNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Nesne kodu |
| `ColumnNum` | int |  | Alan sırası |
| `SonNum` | int |  | Alt tablo sırası |
| `ColAlias` | nvarchar | 52 | Alan adı |
| `ColDesc` | nvarchar | 80 | Alan açıklaması |
| `ColEdit` | char | 1 | Düzenlenebilir mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OUDO`](#oudo) | `Code` = `Code` |

## OALT

Uyarı (alarm) tanımları

> Bir sorguya bağlı uyarılar `QueryId` ile `OUQR` tablosuna bağlanır.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Uyarı tanımı numarası |
| `Name` | nvarchar | 254 | Uyarı adı |
| `Type` | char | 1 | Uyarı türü |
| `Priority` | char | 1 | Öncelik |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `QueryId` | int |  | Uyarının sorgusu |
| `QCategory` | int |  | Sorgu kategorisi |
| `FrqncyType` | char | 1 | Sıklık birimi |
| `FrqncyIntr` | int |  | Sıklık |
| `ExecTime` | int |  | Çalışma saati |
| `LastDate` | datetime |  | Son çalışma tarihi |
| `NextDate` | datetime |  | Sonraki çalışma tarihi |
| `NextTime` | smallint |  | Sonraki çalışma saati |
| `History` | char | 1 | Geçmişi saklansın mı |
| `UserText` | ntext |  | Mesaj metni |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `QueryId` | [`OUQR`](#ouqr) | `QueryId` = `IntrnalKey` |

## OALR

Gönderilen iç mesajlar ve uyarılar

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Mesaj numarası |
| `Type` | char | 1 | Mesaj türü |
| `TCode` | int |  | Uyarı tanımı numarası |
| `Priority` | char | 1 | Öncelik |
| `Subject` | nvarchar | 254 | Konu |
| `UserText` | ntext |  | Mesaj metni |
| `UserSign` | smallint |  | Gönderen kullanıcının iç numarası |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TCode` | [`OALT`](#oalt) | `TCode` = `Code` |
| `UserSign` | [`OUSR`](#ousr) | `UserSign` = `USERID` |
| `AtcEntry` | [`OATC`](#oatc) | `AtcEntry` = `AbsEntry` |

## OAIB

Kullanıcıların gelen kutusu

**Birincil anahtar:** `AlertCode`, `UserSign`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AlertCode` | int |  | Mesaj numarası |
| `UserSign` | smallint |  | Alıcı kullanıcının iç numarası |
| `RecDate` | datetime |  | Alındığı tarih |
| `RecTime` | smallint |  | Alındığı saat |
| `WasRead` | char | 1 | Okundu mu (Y: Evet, N: Hayır) |
| `Opened` | char | 1 | Açıldı mı |
| `Deleted` | char | 1 | Silindi mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AlertCode` | [`OALR`](#oalr) | `AlertCode` = `Code` |
| `UserSign` | [`OUSR`](#ousr) | `UserSign` = `USERID` |

## OAOB

Kullanıcıların giden kutusu

**Birincil anahtar:** `AlertCode`, `UserSign`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AlertCode` | int |  | Mesaj numarası |
| `UserSign` | smallint |  | Gönderen kullanıcının iç numarası |
| `SendDate` | datetime |  | Gönderme tarihi |
| `SendTime` | smallint |  | Gönderme saati |
| `WasSent` | char | 1 | Gönderildi mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AlertCode` | [`OALR`](#oalr) | `AlertCode` = `Code` |
| `UserSign` | [`OUSR`](#ousr) | `UserSign` = `USERID` |

## OWDD

Onay bekleyen ve onaylanan belgeler

> Belge henüz oluşmadıysa `DocEntry` taslağı (`ODRF`) gösterir. `IsDraft` alanına bakın.

**Birincil anahtar:** `WddCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WddCode` | int |  | Onay kaydı numarası |
| `WtmCode` | int |  | Onay şablonu |
| `ObjType` | nvarchar | 20 | Onaya giren belgenin nesne türü |
| `DocEntry` | int |  | Belgenin veya taslağın iç numarası |
| `DraftEntry` | int |  | Taslağın iç numarası |
| `IsDraft` | char | 1 | Taslak mı (Y: Evet, N: Hayır) |
| `Status` | char | 1 | Durum (W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `ProcesStat` | char | 1 | Onay sürecinin durumu |
| `CurrStep` | int |  | Bulunduğu onay aşaması |
| `OwnerID` | int |  | Belgeyi hazırlayan kullanıcı |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `MaxReqr` | smallint |  | Gereken onay sayısı |
| `MaxRejReqr` | smallint |  | Reddetmek için gereken ret sayısı |
| `Remarks` | nvarchar | 254 | Açıklama |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTime` | smallint |  | Oluşturulma saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | `WtmCode` = `WtmCode` |
| `DraftEntry` | [`ODRF`](18-taslak.md#odrf) | `DraftEntry` = `DocEntry` |
| `CurrStep` | [`OWST`](#owst) | `CurrStep` = `WstCode` |
| `OwnerID` | [`OUSR`](#ousr) | `OwnerID` = `USERID` |

## WDD1

Onay kaydındaki onaylayanlar ve kararları

**Birincil anahtar:** `WddCode`, `StepCode`, `UserID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WddCode` | int |  | Onay kaydı numarası |
| `StepCode` | int |  | Onay aşaması |
| `UserID` | int |  | Onaylayan kullanıcı |
| `Status` | char | 1 | Karar (W: Bekliyor, Y: Onayladı, N: Reddetti) |
| `Remarks` | nvarchar | 254 | Açıklama |
| `CreateDate` | datetime |  | İsteğin geldiği tarih |
| `UpdateDate` | datetime |  | Karar tarihi |
| `SortId` | smallint |  | Sıra |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WddCode` | [`OWDD`](#owdd) | `WddCode` = `WddCode` |
| `StepCode` | [`OWST`](#owst) | `StepCode` = `WstCode` |
| `UserID` | [`OUSR`](#ousr) | `UserID` = `USERID` |

## WDD2

Onay kaydını başlatan koşullar

**Birincil anahtar:** `WddCode`, `CondId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WddCode` | int |  | Onay kaydı numarası |
| `CondId` | int |  | Koşul numarası |
| `opCode` | smallint |  | Karşılaştırma işlemi |
| `opValue` | nvarchar | 40 | Karşılaştırılan değer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WddCode` | [`OWDD`](#owdd) | `WddCode` = `WddCode` |

## OWTM

Onay şablonları

**Birincil anahtar:** `WtmCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WtmCode` | int |  | Şablon numarası |
| `Name` | nvarchar | 20 | Şablon adı |
| `Remarks` | nvarchar | 100 | Açıklama |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Conds` | char | 1 | Koşula bağlı mı |
| `AppOnUpd` | char | 1 | Güncellemede de uygulansın mı |

## WTM1

Onay şablonunun geçerli olduğu kullanıcılar

**Birincil anahtar:** `WtmCode`, `UserID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WtmCode` | int |  | Şablon numarası |
| `UserID` | int |  | Belgeyi hazırlayan kullanıcı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | `WtmCode` = `WtmCode` |
| `UserID` | [`OUSR`](#ousr) | `UserID` = `USERID` |

## WTM2

Onay şablonunun aşamaları

**Birincil anahtar:** `WtmCode`, `WstCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WtmCode` | int |  | Şablon numarası |
| `WstCode` | int |  | Onay aşaması |
| `SortId` | smallint |  | Sıra |
| `Remarks` | nvarchar | 100 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | `WtmCode` = `WtmCode` |
| `WstCode` | [`OWST`](#owst) | `WstCode` = `WstCode` |

## WTM3

Onay şablonunun geçerli olduğu belge türleri

**Birincil anahtar:** `WtmCode`, `TransType` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WtmCode` | int |  | Şablon numarası |
| `TransType` | nvarchar | 20 | Belgenin nesne türü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | `WtmCode` = `WtmCode` |

## WTM4

Onay şablonunun koşulları

**Birincil anahtar:** `WtmCode`, `CondId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WtmCode` | int |  | Şablon numarası |
| `CondId` | int |  | Koşul numarası |
| `opCode` | smallint |  | Karşılaştırma işlemi |
| `opValue` | nvarchar | 90 | Karşılaştırılan değer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | `WtmCode` = `WtmCode` |

## WTM5

Onay şablonunu başlatan sorgular

**Birincil anahtar:** `WtmCode`, `QueryId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WtmCode` | int |  | Şablon numarası |
| `QueryId` | int |  | Sorgu numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | `WtmCode` = `WtmCode` |
| `QueryId` | [`OUQR`](#ouqr) | `QueryId` = `IntrnalKey` |

## OWST

Onay aşamaları

**Birincil anahtar:** `WstCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WstCode` | int |  | Aşama numarası |
| `Name` | nvarchar | 20 | Aşama adı |
| `Remarks` | nvarchar | 100 | Açıklama |
| `MaxReqr` | smallint |  | Gereken onay sayısı |
| `MaxRejReqr` | smallint |  | Reddetmek için gereken ret sayısı |

## WST1

Onay aşamasındaki onaylayanlar

**Birincil anahtar:** `WstCode`, `UserID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WstCode` | int |  | Aşama numarası |
| `UserID` | int |  | Onaylayan kullanıcı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WstCode` | [`OWST`](#owst) | `WstCode` = `WstCode` |
| `UserID` | [`OUSR`](#ousr) | `UserID` = `USERID` |

## OUQR

Kayıtlı kullanıcı sorguları

**Birincil anahtar:** `IntrnalKey`, `QCategory`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IntrnalKey` | int |  | Sorgu numarası |
| `QCategory` | int |  | Kategori numarası |
| `QName` | nvarchar | 100 | Sorgu adı |
| `QString` | ntext |  | Sorgunun metni |
| `QType` | char | 1 | Sorgu türü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `QCategory` | [`OQCN`](#oqcn) | `QCategory` = `CategoryId` |

## OQCN

Sorgu kategorileri

**Birincil anahtar:** `CategoryId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryId` | int |  | Kategori numarası |
| `CatName` | nvarchar | 50 | Kategori adı |
| `PermMask` | nvarchar | 20 | Hangi yetki gruplarına açık olduğu |

## CSHS

Biçimlendirilmiş aramalar: ekran alanına bağlanan sorgular

**Birincil anahtar:** `IndexID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Ekran numarası |
| `ItemID` | nvarchar | 52 | Ekrandaki öğe |
| `ColID` | nvarchar | 20 | Sütun |
| `ActionT` | smallint |  | Aramanın türü |
| `QueryId` | int |  | Bağlı sorgu |
| `IndexID` | int |  | Kayıt sırası |
| `Refresh` | char | 1 | Kendiliğinden yenilensin mi |
| `FrceRfrsh` | char | 1 | Her seferinde yenilensin mi |
| `FieldID` | nvarchar | 60 | Yenilemeyi başlatan alan |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `QueryId` | [`OUQR`](#ouqr) | `QueryId` = `IntrnalKey` |

## RDOC

Yazdırma tasarımları (PLD ve Crystal Reports)

**Birincil anahtar:** `DocCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocCode` | nvarchar | 8 | Tasarım kodu |
| `DocName` | nvarchar | 120 | Tasarım adı |
| `TypeCode` | nvarchar | 4 | Belge türü kodu |
| `Author` | nvarchar | 155 | Hazırlayan |
| `Language` | int |  | Dil |
| `Notes` | nvarchar | 254 | Notlar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TypeCode` | [`RTYP`](#rtyp) | `TypeCode` = `CODE` |

## RTYP

Yazdırma tasarımlarının belge türleri

**Birincil anahtar:** `CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | nvarchar | 4 | Tür kodu |
| `NAME` | nvarchar | 250 | Tür adı |
| `DEFLT_REP` | nvarchar | 8 | Varsayılan tasarım |
| `ADD_NAME` | nvarchar | 250 | Eklenti adı |
| `IS_SYS` | char | 1 | Sistem türü mü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DEFLT_REP` | [`RDOC`](#rdoc) | `DEFLT_REP` = `DocCode` |

## OATC

Ek dosya kaydı başlığı

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Ek kaydının numarası; belgelerdeki `AtcEntry` buraya bağlanır |

## ATC1

Ek dosyalar

**Birincil anahtar:** `AbsEntry`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Ek kaydının numarası |
| `Line` | int |  | Satır numarası |
| `FileName` | nvarchar | 254 | Dosya adı (uzantısız) |
| `FileExt` | nvarchar | 8 | Dosya uzantısı |
| `srcPath` | ntext |  | Kaynak klasör |
| `trgtPath` | ntext |  | Hedef klasör |
| `Date` | datetime |  | Eklenme tarihi |
| `UsrID` | int |  | Ekleyen kullanıcı |
| `FreeText` | nvarchar | 100 | Serbest metin |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OATC`](#oatc) | `AbsEntry` = `AbsEntry` |
| `UsrID` | [`OUSR`](#ousr) | `UsrID` = `USERID` |

## OEML

Gönderilen e-postaların kaydı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `EMailAddr` | nvarchar | 100 | E-posta adresi |
| `Subject` | nvarchar | 254 | Konu |
| `SendDate` | datetime |  | Gönderme tarihi |
| `SendTime` | smallint |  | Gönderme saati |
| `USERID` | smallint |  | Gönderen kullanıcı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `USERID` | [`OUSR`](#ousr) | `USERID` = `USERID` |

## ORCP

Yinelenen işlem şablonları (abonelik faturası gibi)

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 8 | Şablon kodu |
| `Dscription` | nvarchar | 50 | Açıklama |
| `DocObjType` | nvarchar | 20 | Bağlı belgenin nesne türü |
| `DraftEntry` | int |  | Kopyalanacak taslağın iç numarası |
| `Frequency` | char | 1 | Sıklık |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `IsRemoved` | char | 1 | Kaldırıldı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DraftEntry` | [`ODRF`](18-taslak.md#odrf) | `DraftEntry` = `DocEntry` |

## ORCL

Yinelenen işlemlerin planlanan tarihleri

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `RcpEntry` | int |  | Şablonun iç numarası |
| `PlanDate` | datetime |  | Planlanan tarih |
| `Status` | char | 1 | Durum |
| `DocObjType` | nvarchar | 20 | Bağlı belgenin nesne türü |
| `DocEntry` | int |  | Oluşan belgenin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RcpEntry` | [`ORCP`](#orcp) | `RcpEntry` = `AbsEntry` |

## OMLT

Çok dilli alan çevirileri başlığı

**Birincil anahtar:** `TranEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TranEntry` | int |  | Çeviri kaydı numarası |
| `TableName` | nvarchar | 20 | Çevrilen tablo |
| `FieldAlias` | nvarchar | 50 | Çevrilen alan |
| `PK` | nvarchar | 254 | Çevrilen kaydın anahtarı |

## MLT1

Çok dilli alan çevirileri

**Birincil anahtar:** `TranEntry`, `LangCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TranEntry` | int |  | Çeviri kaydı numarası |
| `LangCode` | int |  | Dil |
| `Trans` | ntext |  | Çeviri metni |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TranEntry` | [`OMLT`](#omlt) | `TranEntry` = `TranEntry` |
| `LangCode` | [`OLNG`](#olng) | `LangCode` = `Code` |

## OLNG

Diller

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Dil numarası |
| `ShortName` | nvarchar | 3 | Kısa ad |
| `Name` | nvarchar | 30 | Dil adı |
| `SysLang` | int |  | Bağlı sistem dili |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OECM

Elektronik belge iletişim türleri

> Kullanılan türler ülke yerelleştirmesine göre değişir.

**Birincil anahtar:** `Code` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | İletişim türü |
| `Descr` | nvarchar | 200 | Açıklama |
| `IsActive` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

## ECM2

Elektronik belge gönderim kayıtları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 8 | İletişim türü |
| `SrcObjType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `SrcObjAbs` | int |  | Kaynak belgenin iç numarası |
| `ActType` | char | 1 | İşlem türü |
| `ActDesc` | nvarchar | 100 | İşlem açıklaması |
| `ActStatus` | char | 1 | İşlem durumu |
| `ActMessage` | nvarchar | 254 | İşlem mesajı |
| `ReportID` | nvarchar | 50 | Rapor veya belge kimliği |
| `GUID` | nvarchar | 100 | Benzersiz kimlik |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OECM`](#oecm) | `Code` = `Code` |
| `BPLId` | [`OBPL`](#obpl) | `BPLId` = `BPLId` |
