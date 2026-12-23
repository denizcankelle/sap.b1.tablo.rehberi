# İş Ortakları Modülü

[← Ana sayfa](../README.md) · 33 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OCRD`](#ocrd) | Muhatap ana verileri: müşteri, satıcı ve potansiyel müşteri kartları | 79 |
| [`CRD1`](#crd1) | Muhatabın fatura ve teslimat adresleri | 20 |
| [`CRD2`](#crd2) | Muhatabın kullanabildiği ödeme yöntemleri | 3 |
| [`CRD3`](#crd3) | Muhatabın kontrol hesapları | 3 |
| [`CRD4`](#crd4) | Muhatap için izin verilen stopaj kodları | 2 |
| [`CRD5`](#crd5) | Muhatabın ödeme tarihleri | 2 |
| [`CRD7`](#crd7) | Muhatap adreslerinin ülkeye özel vergi kimlikleri | 8 |
| [`CRD8`](#crd8) | Muhatabın şubelere atanması | 3 |
| [`OCRB`](#ocrb) | Muhatabın banka hesapları | 14 |
| [`OCPR`](#ocpr) | İlgili kişiler | 22 |
| [`OEGP`](#oegp) | E-posta grupları | 2 |
| [`OCRG`](#ocrg) | Müşteri ve satıcı grupları | 7 |
| [`OCQG`](#ocqg) | Muhatap özelliklerinin adları | 2 |
| [`OCTG`](#octg) | Ödeme koşulları | 17 |
| [`CTG1`](#ctg1) | Ödeme koşulunun taksitleri | 5 |
| [`OCDC`](#ocdc) | Vade (erken ödeme) indirimi tanımları | 6 |
| [`CDC1`](#cdc1) | Vade indiriminin gün ve oranları | 6 |
| [`OSLP`](#oslp) | Satış elemanları ve satın almacılar | 11 |
| [`OCOG`](#ocog) | Komisyon grupları | 4 |
| [`OTER`](#oter) | Satış bölgeleri | 5 |
| [`OOND`](#oond) | Sektörler | 3 |
| [`OSHP`](#oshp) | Sevkiyat türleri | 4 |
| [`OAGP`](#oagp) | Aracılar | 4 |
| [`OBPP`](#obpp) | Muhatap öncelikleri | 2 |
| [`OPYB`](#opyb) | Ödeme blokajı nedenleri | 2 |
| [`OIDC`](#oidc) | Belge göstergeleri | 2 |
| [`ODUT`](#odut) | İhtar koşulları | 13 |
| [`ODUN`](#odun) | İhtar seviyeleri | 7 |
| [`OHLD`](#ohld) | Tatil takvimleri | 4 |
| [`HLD1`](#hld1) | Tatil günleri | 4 |
| [`OCRY`](#ocry) | Ülkeler | 10 |
| [`OADF`](#oadf) | Adres biçimleri | 3 |
| [`OCST`](#ocst) | İller veya eyaletler | 3 |

## OCRD

Muhatap ana verileri: müşteri, satıcı ve potansiyel müşteri kartları

> Müşteri ve satıcı ayrı tablolarda değildir; `CardType` ile ayrılır. Aynı firma hem müşteri hem satıcıysa iki kart açılır, `ConnBP` ile bağlanır.

> `Balance` yerel para birimindedir. Müşteride artı bakiye borçlu olduğu anlamına gelir.

**Birincil anahtar:** `CardCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CardFName` | nvarchar | 100 | Yabancı dildeki ad |
| `CardType` | char | 1 | Muhatap türü (C: Müşteri, S: Satıcı, L: Potansiyel müşteri) |
| `GroupCode` | smallint |  | Muhatap grubu numarası |
| `CmpPrivate` | char | 1 | Şirket mi, şahıs mı (C: Şirket, I: Şahıs) * |
| `LicTradNum` | nvarchar | 32 | Vergi numarası (Türkiye'de VKN veya TCKN için kullanılır) |
| `AddID` | nvarchar | 64 | Ek kimlik numarası |
| `Currency` | nvarchar | 3 | Para birimi (##: Bütün para birimleri) |
| `Balance` | numeric | 19,6 | Güncel bakiye (yerel para birimi) |
| `BalanceSys` | numeric | 19,6 | Güncel bakiye (sistem para birimi) |
| `BalanceFC` | numeric | 19,6 | Güncel bakiye (döviz) |
| `DNotesBal` | numeric | 19,6 | Faturalanmamış irsaliye toplamı |
| `OrdersBal` | numeric | 19,6 | Açık sipariş toplamı |
| `ChecksBal` | numeric | 19,6 | Tahsil edilmemiş çek toplamı |
| `CreditLine` | numeric | 19,6 | Kredi limiti |
| `DebtLine` | numeric | 19,6 | Risk (taahhüt) limiti |
| `Discount` | numeric | 19,6 | Genel indirim (%) |
| `GroupNum` | smallint |  | Ödeme koşulu |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `PymCode` | nvarchar | 15 | Varsayılan ödeme yöntemi |
| `SlpCode` | int |  | Satış elemanı kodu |
| `AgentCode` | nvarchar | 32 | Aracı kodu |
| `Territory` | int |  | Bölge numarası |
| `IndustryC` | int |  | Sektör numarası |
| `CommGrCode` | smallint |  | Komisyon grubu |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `DebPayAcct` | nvarchar | 15 | Kontrol hesabı (alacaklar veya borçlar) |
| `DpmClear` | nvarchar | 15 | Avans kontrol hesabı |
| `VatStatus` | char | 1 | Vergi durumu (Y: Vergiye tabi, N: Muaf, E: AB) * |
| `ECVatGroup` | nvarchar | 8 | KDV grubu |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `Address` | nvarchar | 100 | Varsayılan fatura adresi |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `City` | nvarchar | 100 | Şehir |
| `County` | nvarchar | 100 | İlçe |
| `Country` | nvarchar | 3 | Ülke kodu |
| `State1` | nvarchar | 3 | Fatura adresinin ili veya eyaleti |
| `MailAddres` | nvarchar | 100 | Varsayılan teslimat adresi |
| `MailCity` | nvarchar | 100 | Teslimat şehri |
| `MailCounty` | nvarchar | 100 | Teslimat ilçesi |
| `MailCountr` | nvarchar | 3 | Teslimat ülkesi |
| `MailZipCod` | nvarchar | 20 | Teslimat posta kodu |
| `BillToDef` | nvarchar | 50 | Varsayılan fatura adresinin kodu |
| `ShipToDef` | nvarchar | 50 | Varsayılan teslimat adresinin kodu |
| `Phone1` | nvarchar | 20 | Telefon 1 |
| `Phone2` | nvarchar | 20 | Telefon 2 |
| `Cellular` | nvarchar | 50 | Cep telefonu |
| `Fax` | nvarchar | 20 | Faks |
| `E_Mail` | nvarchar | 100 | E-posta |
| `IntrntSite` | nvarchar | 100 | Web sitesi |
| `CntctPrsn` | nvarchar | 90 | Varsayılan ilgili kişinin adı |
| `BankCode` | nvarchar | 30 | Varsayılan banka kodu |
| `BankCountr` | nvarchar | 3 | Banka ülkesi |
| `DflAccount` | nvarchar | 50 | Varsayılan banka hesabı |
| `DflIBAN` | nvarchar | 50 | Varsayılan IBAN |
| `DflSwift` | nvarchar | 50 | Varsayılan SWIFT kodu |
| `HouseBank` | nvarchar | 30 | Şirketin varsayılan bankası |
| `HousBnkAct` | nvarchar | 50 | Şirketin varsayılan banka hesabı |
| `FatherCard` | nvarchar | 15 | Bağlı olduğu ana muhatap (birleştirme) |
| `FatherType` | char | 1 | Birleştirme türü (P: Ödeme, D: Teslimat) |
| `ConnBP` | nvarchar | 15 | Bağlı müşteri veya satıcı kartı |
| `ShipType` | smallint |  | Sevkiyat türü |
| `ProjectCod` | nvarchar | 20 | Proje kodu |
| `DunTerm` | nvarchar | 25 | İhtar koşulu |
| `validFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `validFrom` | datetime |  | Etkin dönemin başı |
| `frozenFor` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `frozenFrom` | datetime |  | Pasif dönemin başı |
| `Free_Text` | ntext |  | Notlar |
| `QryGroup1` | char | 1 | 1 numaralı özellik işaretli mi (Y/N); 64'e kadar devam eder |
| `LangCode` | int |  | Belge dili |
| `Series` | int |  | Numara serisi |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `DocEntry` | int |  | Kaydın iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GroupCode` | [`OCRG`](#ocrg) | `GroupCode` = `GroupCode` |
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | `ListNum` = `ListNum` |
| `SlpCode` | [`OSLP`](#oslp) | `SlpCode` = `SlpCode` |
| `Territory` | [`OTER`](#oter) | `Territory` = `territryID` |
| `IndustryC` | [`OOND`](#oond) | `IndustryC` = `IndCode` |
| `DebPayAcct` | [`OACT`](01-finans.md#oact) | `DebPayAcct` = `AcctCode` |
| `ECVatGroup` | [`OVTG`](11-vergi.md#ovtg) | `ECVatGroup` = `Code` |
| `Country` | [`OCRY`](#ocry) | `Country` = `Code` |
| `FatherCard` | [`OCRD`](#ocrd) | `FatherCard` = `CardCode` |
| `ConnBP` | [`OCRD`](#ocrd) | `ConnBP` = `CardCode` |
| `ShipType` | [`OSHP`](#oshp) | `ShipType` = `TrnspCode` |
| `ProjectCod` | [`OPRJ`](01-finans.md#oprj) | `ProjectCod` = `PrjCode` |
| `DunTerm` | [`ODUT`](#odut) | `DunTerm` = `TermCode` |
| `LangCode` | [`OLNG`](17-yonetim.md#olng) | `LangCode` = `Code` |
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## CRD1

Muhatabın fatura ve teslimat adresleri

> Varsayılan adres `OCRD.BillToDef` ve `ShipToDef` alanlarındaki koddur. Bağlarken `AdresType` koşulunu da yazın; aynı kod iki türde de olabilir.

**Birincil anahtar:** `CardCode`, `Address`, `AdresType` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Address` | nvarchar | 50 | Adres kodu (adresin adı) |
| `AdresType` | char | 1 | Adres türü (B: Fatura, S: Teslimat) |
| `LineNum` | int |  | Satır numarası |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `StreetNo` | nvarchar | 100 | Kapı numarası |
| `Block` | nvarchar | 100 | Mahalle |
| `Building` | ntext |  | Bina bilgisi |
| `Address2` | nvarchar | 50 | Adres satırı 2 |
| `Address3` | nvarchar | 50 | Adres satırı 3 |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `City` | nvarchar | 100 | Şehir |
| `County` | nvarchar | 100 | İlçe |
| `State` | nvarchar | 3 | İl veya eyalet kodu |
| `Country` | nvarchar | 3 | Ülke kodu |
| `LicTradNum` | nvarchar | 32 | Adrese özel vergi numarası |
| `TaxOffice` | nvarchar | 50 | Vergi dairesi |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `AltCrdName` | nvarchar | 100 | Adresteki farklı unvan |
| `GlblLocNum` | nvarchar | 50 | Küresel yer numarası (GLN) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `Country` | [`OCRY`](#ocry) | `Country` = `Code` |

## CRD2

Muhatabın kullanabildiği ödeme yöntemleri

**Birincil anahtar:** `CardCode`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `LineNum` | int |  | Satır numarası |
| `PymCode` | nvarchar | 15 | Ödeme yöntemi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |

## CRD3

Muhatabın kontrol hesapları

**Birincil anahtar:** `CardCode`, `AcctType` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `AcctType` | char | 1 | Hesap türü (R: Alacak/borç, D: Avans gibi) * |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |

## CRD4

Muhatap için izin verilen stopaj kodları

**Birincil anahtar:** `CardCode`, `WTCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `WTCode` | nvarchar | 4 | Stopaj kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

## CRD5

Muhatabın ödeme tarihleri

**Birincil anahtar:** `CardCode`, `PmntDate` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `PmntDate` | nvarchar | 2 | Ayın ödeme günü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |

## CRD7

Muhatap adreslerinin ülkeye özel vergi kimlikleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 25 | Muhatap kodu |
| `Address` | nvarchar | 50 | Adres kodu |
| `AddrType` | char | 1 | Adres türü (B: Fatura, S: Teslimat) * |
| `TaxId0` | nvarchar | 100 | Ülkeye özel vergi kimliği 0 |
| `TaxId1` | nvarchar | 100 | Ülkeye özel vergi kimliği 1 |
| `TaxId2` | nvarchar | 100 | Ülkeye özel vergi kimliği 2 |
| `TaxId3` | nvarchar | 100 | Ülkeye özel vergi kimliği 3 |
| `TaxId4` | nvarchar | 100 | Ülkeye özel vergi kimliği 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `Address` | [`CRD1`](#crd1) | `Address` = `Address` |

## CRD8

Muhatabın şubelere atanması

**Birincil anahtar:** `CardCode`, `BPLId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `DisabledBP` | char | 1 | Muhatap bu şubede kapalı mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## OCRB

Muhatabın banka hesapları

**Birincil anahtar:** `Country`, `BankCode`, `Account`, `CardCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Country` | nvarchar | 3 | Bankanın ülkesi |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Account` | nvarchar | 50 | Hesap numarası |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `AcctName` | nvarchar | 250 | Hesap sahibinin adı |
| `ControlKey` | nvarchar | 2 | Kontrol anahtarı |
| `MandateID` | nvarchar | 35 | Otomatik ödeme talimatı numarası |
| `SignDate` | datetime |  | Talimatın imza tarihi |
| `City` | nvarchar | 100 | Şehir |
| `Street` | nvarchar | 100 | Sokak, cadde |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `Country` | [`OCRY`](#ocry) | `Country` = `Code` |

## OCPR

İlgili kişiler

**Birincil anahtar:** `CntctCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Name` | nvarchar | 50 | İlgili kişi kodu (kısa ad) |
| `Title` | nvarchar | 10 | Unvan |
| `FirstName` | nvarchar | 50 | Ad |
| `MiddleName` | nvarchar | 50 | İkinci ad |
| `LastName` | nvarchar | 50 | Soyadı |
| `Position` | nvarchar | 90 | Görevi |
| `Address` | nvarchar | 100 | Adres |
| `Tel1` | nvarchar | 20 | Telefon 1 |
| `Tel2` | nvarchar | 20 | Telefon 2 |
| `Cellolar` | nvarchar | 50 | Cep telefonu |
| `Fax` | nvarchar | 20 | Faks |
| `E_MailL` | nvarchar | 100 | E-posta |
| `BirthDate` | datetime |  | Doğum tarihi |
| `Gender` | char | 1 | Cinsiyet |
| `Profession` | nvarchar | 50 | Meslek |
| `EmlGrpCode` | nvarchar | 20 | E-posta grubu |
| `BlockComm` | char | 1 | Pazarlama iletişimi engelli mi |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Notes1` | nvarchar | 100 | Not 1 |
| `Notes2` | nvarchar | 100 | Not 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `EmlGrpCode` | [`OEGP`](#oegp) | `EmlGrpCode` = `EmlGrpCode` |

## OEGP

E-posta grupları

**Birincil anahtar:** `EmlGrpCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EmlGrpCode` | nvarchar | 20 | Grup kodu |
| `EmlGrpName` | nvarchar | 100 | Grup adı |

## OCRG

Müşteri ve satıcı grupları

**Birincil anahtar:** `GroupCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupCode` | smallint |  | Grup numarası |
| `GroupName` | nvarchar | 20 | Grup adı |
| `GroupType` | char | 1 | Grup türü (C: Müşteri, S: Satıcı) |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `DiscRel` | char | 1 | İndirim önceliği ayarı |
| `EffecPrice` | char | 1 | Geçerli fiyat ayarı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |

## OCQG

Muhatap özelliklerinin adları

> `OCRD.QryGroup1` ile `QryGroup64` arasındaki alanların anlamı buradadır: `GroupCode` 5 ise alan `QryGroup5`'tir.

**Birincil anahtar:** `GroupCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupCode` | smallint |  | Özellik numarası (1-64) |
| `GroupName` | nvarchar | 50 | Özellik adı |

## OCTG

Ödeme koşulları

**Birincil anahtar:** `GroupNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupNum` | smallint |  | Ödeme koşulunun iç numarası |
| `PymntGroup` | nvarchar | 100 | Ödeme koşulunun adı |
| `BslineDate` | char | 1 | Vadenin başladığı tarih (P: Kayıt tarihi, T: Belge tarihi, S: Sistem tarihi) |
| `PayDuMonth` | char | 1 | Vade başlangıcı (N: Belge tarihi, H: Ay ortası, E: Ay sonu, Y: Ay başı) * |
| `ExtraMonth` | smallint |  | Eklenen ay sayısı |
| `ExtraDays` | smallint |  | Eklenen gün sayısı |
| `TolDays` | smallint |  | Tolerans günü |
| `InstNum` | smallint |  | Taksit sayısı |
| `VATFirst` | char | 1 | KDV ilk taksitte mi alınsın (Y: Evet, N: Hayır) |
| `CredLimit` | numeric | 19,6 | Kredi limiti |
| `ObligLimit` | numeric | 19,6 | Risk limiti |
| `VolumDscnt` | numeric | 19,6 | Genel indirim (%) |
| `LatePyChrg` | numeric | 19,6 | Gecikme faizi (%) |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `DiscCode` | nvarchar | 20 | Vade indirimi kodu |
| `OpenRcpt` | char | 1 | Fatura kaydında tahsilat ekranı açılsın mı |
| `DunningCod` | nvarchar | 20 | İhtar koşulu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | `ListNum` = `ListNum` |
| `DiscCode` | [`OCDC`](#ocdc) | `DiscCode` = `Code` |
| `DunningCod` | [`ODUT`](#odut) | `DunningCod` = `TermCode` |

## CTG1

Ödeme koşulunun taksitleri

**Birincil anahtar:** `CTGCode`, `IntsNo` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CTGCode` | smallint |  | Ödeme koşulunun iç numarası |
| `IntsNo` | smallint |  | Taksit numarası |
| `InstMonth` | smallint |  | Eklenen ay |
| `InstDays` | smallint |  | Eklenen gün |
| `InstPrcnt` | numeric | 19,6 | Taksit oranı (%) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CTGCode` | [`OCTG`](#octg) | `CTGCode` = `GroupNum` |

## OCDC

Vade (erken ödeme) indirimi tanımları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | İndirim kodu |
| `TableDesc` | nvarchar | 100 | Açıklama |
| `ByDate` | char | 1 | Güne göre mi (Y: Evet, N: Hayır) |
| `Freight` | char | 1 | Ek masrafa da uygulansın mı |
| `Tax` | char | 1 | Vergiye de uygulansın mı |
| `BaseDate` | char | 1 | Başlangıç tarihi türü |

## CDC1

Vade indiriminin gün ve oranları

**Birincil anahtar:** `CdcCode`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CdcCode` | nvarchar | 20 | İndirim kodu |
| `LineId` | int |  | Satır numarası |
| `NumOfDays` | smallint |  | Gün sayısı |
| `Discount` | numeric | 19,6 | İndirim oranı (%) |
| `Day` | smallint |  | Ayın günü |
| `Month` | smallint |  | Ay sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CdcCode` | [`OCDC`](#ocdc) | `CdcCode` = `Code` |

## OSLP

Satış elemanları ve satın almacılar

> Satış elemanı seçilmeyen belgelerde kod -1'dir. Çalışan kartına `EmpID` ile, çalışandan buraya `OHEM.salesPrson` ile geçilir.

**Birincil anahtar:** `SlpCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SlpCode` | int |  | Satış elemanı kodu |
| `SlpName` | nvarchar | 155 | Satış elemanı adı |
| `Memo` | nvarchar | 50 | Açıklama |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `GroupCode` | smallint |  | Komisyon grubu |
| `EmpID` | int |  | Çalışan numarası |
| `Telephone` | nvarchar | 20 | Telefon |
| `Mobil` | nvarchar | 50 | Cep telefonu |
| `Email` | nvarchar | 100 | E-posta |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GroupCode` | [`OCOG`](#ocog) | `GroupCode` = `GroupCode` |
| `EmpID` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `EmpID` = `empID` |

## OCOG

Komisyon grupları

**Birincil anahtar:** `GroupCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupCode` | smallint |  | Grup numarası |
| `GroupName` | nvarchar | 30 | Grup adı |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OTER

Satış bölgeleri

**Birincil anahtar:** `territryID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `territryID` | int |  | Bölge numarası |
| `descript` | nvarchar | 200 | Bölge adı |
| `parent` | int |  | Üst bölge |
| `lindex` | int |  | Sıra |
| `inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent` | [`OTER`](#oter) | `parent` = `territryID` |

## OOND

Sektörler

**Birincil anahtar:** `IndCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IndCode` | int |  | Sektör numarası |
| `IndName` | nvarchar | 15 | Sektör adı |
| `IndDesc` | nvarchar | 30 | Açıklama |

## OSHP

Sevkiyat türleri

**Birincil anahtar:** `TrnspCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TrnspCode` | smallint |  | Sevkiyat türü numarası |
| `TrnspName` | nvarchar | 40 | Sevkiyat türü adı |
| `WebSite` | nvarchar | 50 | Kargo takip sitesi |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OAGP

Aracılar

**Birincil anahtar:** `AgentCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgentCode` | nvarchar | 32 | Aracı kodu |
| `AgentName` | nvarchar | 50 | Aracı adı |
| `Memo` | nvarchar | 50 | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OBPP

Muhatap öncelikleri

**Birincil anahtar:** `PrioCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrioCode` | int |  | Öncelik kodu |
| `PrioDesc` | nvarchar | 10 | Öncelik adı |

## OPYB

Ödeme blokajı nedenleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PayBlock` | nvarchar | 50 | Blokaj nedeni |

## OIDC

Belge göstergeleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 2 | Gösterge kodu |
| `Name` | nvarchar | 50 | Gösterge adı |

## ODUT

İhtar koşulları

**Birincil anahtar:** `TermCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TermCode` | nvarchar | 25 | Koşul kodu |
| `TermName` | nvarchar | 100 | Koşul adı |
| `GrpMethod` | char | 1 | Mektupların gruplanma yöntemi |
| `MaxLevel` | smallint |  | En yüksek ihtar seviyesi |
| `YearlyRate` | numeric | 19,6 | Yıllık faiz oranı (%) |
| `YearDays` | smallint |  | Yıldaki gün sayısı |
| `MonthDays` | smallint |  | Aydaki gün sayısı |
| `TotalFee` | numeric | 19,6 | Toplam ihtar ücreti |
| `FeeCurr` | nvarchar | 3 | Ücretin para birimi |
| `MinBalance` | numeric | 19,6 | En düşük bakiye |
| `AutoPost` | char | 1 | Otomatik kayıt ayarı |
| `IntrAcc` | nvarchar | 15 | Faiz hesabı |
| `FeeAcc` | nvarchar | 15 | Ücret hesabı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IntrAcc` | [`OACT`](01-finans.md#oact) | `IntrAcc` = `AcctCode` |
| `FeeAcc` | [`OACT`](01-finans.md#oact) | `FeeAcc` = `AcctCode` |

## ODUN

İhtar seviyeleri

**Birincil anahtar:** `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineNum` | int |  | Seviye sırası |
| `LetrFormat` | nvarchar | 8 | Mektup biçimi |
| `EffctAftr` | nvarchar | 3 | Kaç gün sonra gönderileceği |
| `LetterFee` | numeric | 19,6 | İhtar ücreti |
| `FeeCurr` | nvarchar | 3 | Ücretin para birimi |
| `MinBalance` | numeric | 19,6 | En düşük bakiye |
| `CalcIntert` | char | 1 | Faiz hesaplansın mı (Y: Evet, N: Hayır) |

## OHLD

Tatil takvimleri

**Birincil anahtar:** `HldCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HldCode` | nvarchar | 20 | Takvim kodu |
| `WndFrm` | char | 1 | Hafta sonu başlangıç günü |
| `WndTo` | char | 1 | Hafta sonu bitiş günü |
| `WeekNoRule` | char | 1 | Hafta numarası kuralı |

## HLD1

Tatil günleri

**Birincil anahtar:** `HldCode`, `StrDate`, `EndDate` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HldCode` | nvarchar | 20 | Takvim kodu |
| `StrDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `Rmrks` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `HldCode` | [`OHLD`](#ohld) | `HldCode` = `HldCode` |

## OCRY

Ülkeler

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 3 | Ülke kodu |
| `Name` | nvarchar | 100 | Ülke adı |
| `AddrFormat` | smallint |  | Adres biçimi |
| `ReportCode` | nvarchar | 3 | Rapor kodu |
| `IsEC` | char | 1 | AB üyesi mi (Y: Evet, N: Hayır) |
| `TaxIdDigts` | smallint |  | Vergi numarası hane sayısı |
| `BnkCodDgts` | int |  | Banka kodu hane sayısı |
| `ValIban` | char | 1 | IBAN denetlensin mi (Y: Evet, N: Hayır) |
| `ISO2Code` | nvarchar |  | ISO iki harfli kod |
| `ISO3Code` | nvarchar |  | ISO üç harfli kod |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AddrFormat` | [`OADF`](#oadf) | `AddrFormat` = `Code` |

## OADF

Adres biçimleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Biçim kodu |
| `Name` | nvarchar | 50 | Biçim adı |
| `Format` | nvarchar | 100 | Biçim tanımı |

## OCST

İller veya eyaletler

**Birincil anahtar:** `Country`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 3 | İl veya eyalet kodu |
| `Country` | nvarchar | 3 | Ülke kodu |
| `Name` | nvarchar | 100 | İl veya eyalet adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](#ocry) | `Country` = `Code` |
