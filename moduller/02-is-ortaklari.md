# İş Ortakları Modülü

[← Ana sayfa](../README.md) · 40 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OCRD`](#ocrd) | Muhatap ana verileri: müşteri, satıcı ve potansiyel müşteri kartları | 382 |
| [`CRD1`](#crd1) | Muhatabın fatura ve teslimat adresleri | 36 |
| [`CRD2`](#crd2) | Muhatabın kullanabildiği ödeme yöntemleri | 3 |
| [`CRD3`](#crd3) | Muhatabın kontrol hesapları | 3 |
| [`CRD4`](#crd4) | Muhatap için izin verilen stopaj kodları | 2 |
| [`CRD5`](#crd5) | Muhatabın ödeme tarihleri | 2 |
| [`CRD7`](#crd7) | Muhatap adreslerinin ülkeye özel vergi kimlikleri | 8 |
| [`CRD8`](#crd8) | Muhatabın şubelere atanması | 3 |
| [`OCRB`](#ocrb) | Muhatabın banka hesapları | 14 |
| [`OCPR`](#ocpr) | İlgili kişiler | 44 |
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
| [`OTBP`](#otbp) | Kampanya hedef grubundaki muhataplar | 12 |
| [`OVTP`](#ovtp) | Satıcı türleri | 4 |
| [`OCNT`](#ocnt) | İlçe tanımları | 6 |
| [`OTOF`](#otof) | Vergi daireleri | 2 |
| [`OCMM`](#ocmm) | İletişim araçları (e-posta, telefon gibi) | 3 |
| [`CRDC`](#crdc) | Muhataba hangi araçlarla ulaşılabileceği | 3 |
| [`CPRC`](#cprc) | İlgili kişiye hangi araçlarla ulaşılabileceği | 3 |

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
| `Notes` | nvarchar | 100 | Notlar |
| `DdctStatus` | char | 1 | Kaynakta kesintiye tabi mi |
| `DdctPrcnt` | numeric | 19,6 | Stopaj kesintisi oranı (%) |
| `ValidUntil` | datetime |  | Kesinti oranının son geçerlilik tarihi |
| `Chrctrstcs` | int |  | Özelliklerin birleşik değeri |
| `ExMatchNum` | int |  | Son dış mutabakat numarası |
| `InMatchNum` | int |  | Son iç mutabakat numarası |
| `DNoteBalFC` | numeric | 19,6 | Faturalanmamış irsaliye toplamı (döviz) |
| `OrderBalFC` | numeric | 19,6 | Açık sipariş toplamı (döviz) |
| `DNoteBalSy` | numeric | 19,6 | Faturalanmamış irsaliye toplamı (sistem para birimi) |
| `OrderBalSy` | numeric | 19,6 | Açık sipariş toplamı (sistem para birimi) |
| `Transfered` | char | 1 | Sonraki yıla aktarıldı mı (Y: Evet, N: Hayır) |
| `BalTrnsfrd` | char | 1 | Bakiye sonraki yıla aktarıldı mı |
| `IntrstRate` | numeric | 19,6 | Borçlara uygulanan faiz oranı (%) |
| `PrevYearAc` | char | 1 | Önceki yıl kapanış hesabı |
| `RateDifAct` | nvarchar | 15 | Kur farkı hesabı |
| `Protected` | char | 1 | Gizli kart mı |
| `AvrageLate` | smallint |  | Ortalama ödeme gecikmesi (gün) |
| `Picture` | nvarchar | 200 | Resim dosyası |
| `DflBranch` | nvarchar | 50 | Varsayılan banka şubesi |
| `Pager` | nvarchar | 30 | Çağrı cihazı |
| `QryGroup2` | char | 1 | 2 numaralı özellik işaretli mi (Y/N) |
| `QryGroup3` | char | 1 | 3 numaralı özellik işaretli mi (Y/N) |
| `QryGroup4` | char | 1 | 4 numaralı özellik işaretli mi (Y/N) |
| `QryGroup5` | char | 1 | 5 numaralı özellik işaretli mi (Y/N) |
| `QryGroup6` | char | 1 | 6 numaralı özellik işaretli mi (Y/N) |
| `QryGroup7` | char | 1 | 7 numaralı özellik işaretli mi (Y/N) |
| `QryGroup8` | char | 1 | 8 numaralı özellik işaretli mi (Y/N) |
| `QryGroup9` | char | 1 | 9 numaralı özellik işaretli mi (Y/N) |
| `QryGroup10` | char | 1 | 10 numaralı özellik işaretli mi (Y/N) |
| `QryGroup11` | char | 1 | 11 numaralı özellik işaretli mi (Y/N) |
| `QryGroup12` | char | 1 | 12 numaralı özellik işaretli mi (Y/N) |
| `QryGroup13` | char | 1 | 13 numaralı özellik işaretli mi (Y/N) |
| `QryGroup14` | char | 1 | 14 numaralı özellik işaretli mi (Y/N) |
| `QryGroup15` | char | 1 | 15 numaralı özellik işaretli mi (Y/N) |
| `QryGroup16` | char | 1 | 16 numaralı özellik işaretli mi (Y/N) |
| `QryGroup17` | char | 1 | 17 numaralı özellik işaretli mi (Y/N) |
| `QryGroup18` | char | 1 | 18 numaralı özellik işaretli mi (Y/N) |
| `QryGroup19` | char | 1 | 19 numaralı özellik işaretli mi (Y/N) |
| `QryGroup20` | char | 1 | 20 numaralı özellik işaretli mi (Y/N) |
| `QryGroup21` | char | 1 | 21 numaralı özellik işaretli mi (Y/N) |
| `QryGroup22` | char | 1 | 22 numaralı özellik işaretli mi (Y/N) |
| `QryGroup23` | char | 1 | 23 numaralı özellik işaretli mi (Y/N) |
| `QryGroup24` | char | 1 | 24 numaralı özellik işaretli mi (Y/N) |
| `QryGroup25` | char | 1 | 25 numaralı özellik işaretli mi (Y/N) |
| `QryGroup26` | char | 1 | 26 numaralı özellik işaretli mi (Y/N) |
| `QryGroup27` | char | 1 | 27 numaralı özellik işaretli mi (Y/N) |
| `QryGroup28` | char | 1 | 28 numaralı özellik işaretli mi (Y/N) |
| `QryGroup29` | char | 1 | 29 numaralı özellik işaretli mi (Y/N) |
| `QryGroup30` | char | 1 | 30 numaralı özellik işaretli mi (Y/N) |
| `QryGroup31` | char | 1 | 31 numaralı özellik işaretli mi (Y/N) |
| `QryGroup32` | char | 1 | 32 numaralı özellik işaretli mi (Y/N) |
| `QryGroup33` | char | 1 | 33 numaralı özellik işaretli mi (Y/N) |
| `QryGroup34` | char | 1 | 34 numaralı özellik işaretli mi (Y/N) |
| `QryGroup35` | char | 1 | 35 numaralı özellik işaretli mi (Y/N) |
| `QryGroup36` | char | 1 | 36 numaralı özellik işaretli mi (Y/N) |
| `QryGroup37` | char | 1 | 37 numaralı özellik işaretli mi (Y/N) |
| `QryGroup38` | char | 1 | 38 numaralı özellik işaretli mi (Y/N) |
| `QryGroup39` | char | 1 | 39 numaralı özellik işaretli mi (Y/N) |
| `QryGroup40` | char | 1 | 40 numaralı özellik işaretli mi (Y/N) |
| `QryGroup41` | char | 1 | 41 numaralı özellik işaretli mi (Y/N) |
| `QryGroup42` | char | 1 | 42 numaralı özellik işaretli mi (Y/N) |
| `QryGroup43` | char | 1 | 43 numaralı özellik işaretli mi (Y/N) |
| `QryGroup44` | char | 1 | 44 numaralı özellik işaretli mi (Y/N) |
| `QryGroup45` | char | 1 | 45 numaralı özellik işaretli mi (Y/N) |
| `QryGroup46` | char | 1 | 46 numaralı özellik işaretli mi (Y/N) |
| `QryGroup47` | char | 1 | 47 numaralı özellik işaretli mi (Y/N) |
| `QryGroup48` | char | 1 | 48 numaralı özellik işaretli mi (Y/N) |
| `QryGroup49` | char | 1 | 49 numaralı özellik işaretli mi (Y/N) |
| `QryGroup50` | char | 1 | 50 numaralı özellik işaretli mi (Y/N) |
| `QryGroup51` | char | 1 | 51 numaralı özellik işaretli mi (Y/N) |
| `QryGroup52` | char | 1 | 52 numaralı özellik işaretli mi (Y/N) |
| `QryGroup53` | char | 1 | 53 numaralı özellik işaretli mi (Y/N) |
| `QryGroup54` | char | 1 | 54 numaralı özellik işaretli mi (Y/N) |
| `QryGroup55` | char | 1 | 55 numaralı özellik işaretli mi (Y/N) |
| `QryGroup56` | char | 1 | 56 numaralı özellik işaretli mi (Y/N) |
| `QryGroup57` | char | 1 | 57 numaralı özellik işaretli mi (Y/N) |
| `QryGroup58` | char | 1 | 58 numaralı özellik işaretli mi (Y/N) |
| `QryGroup59` | char | 1 | 59 numaralı özellik işaretli mi (Y/N) |
| `QryGroup60` | char | 1 | 60 numaralı özellik işaretli mi (Y/N) |
| `QryGroup61` | char | 1 | 61 numaralı özellik işaretli mi (Y/N) |
| `QryGroup62` | char | 1 | 62 numaralı özellik işaretli mi (Y/N) |
| `QryGroup63` | char | 1 | 63 numaralı özellik işaretli mi (Y/N) |
| `QryGroup64` | char | 1 | 64 numaralı özellik işaretli mi (Y/N) |
| `DdctOffice` | nvarchar | 10 | Kesintiyi onaylayan daire |
| `ExportCode` | nvarchar | 8 | Dışa aktarma kodu |
| `DscntObjct` | smallint |  | İndirim gruplarının dayandığı nesne |
| `DscntRel` | char | 1 | İndirimlerin birlikte uygulanma yöntemi |
| `SPGCounter` | smallint |  | İndirim grubu sayacı (teknik) |
| `SPPCounter` | int |  | Özel fiyat sayacı (teknik) |
| `DdctFileNo` | nvarchar | 9 | Kesinti dosya numarası |
| `SCNCounter` | smallint |  | Katalog numarası sayacı (teknik) |
| `MinIntrst` | numeric | 19,6 | Faiz mektubu için en düşük tutar |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `OprCount` | int |  | Açık fırsat sayısı |
| `ExemptNo` | nvarchar | 50 | Muafiyet numarası |
| `Priority` | int |  | Muhatap önceliği |
| `CreditCard` | smallint |  | Varsayılan kredi kartı türü |
| `CrCardNum` | nvarchar | 64 | Kredi kartı numarası |
| `CardValid` | datetime |  | Kredi kartının son kullanma tarihi |
| `LocMth` | char | 1 | Mutabakat yerel para biriminde mi yapılsın |
| `validTo` | datetime |  | Etkin dönemin sonu |
| `frozenTo` | datetime |  | Pasif dönemin sonu |
| `sEmployed` | char | 1 | Serbest meslek sahibi mi |
| `MTHCounter` | int |  | Mutabakat sayacı (teknik) |
| `BNKCounter` | int |  | Banka ekstresi sayacı (teknik) |
| `DdgKey` | int |  | Stopaj kesinti grubu |
| `DdtKey` | int |  | Geçerli kesinti hiyerarşisi |
| `ValidComm` | nvarchar | 30 | Etkin olma açıklaması |
| `FrozenComm` | nvarchar | 30 | Pasif olma açıklaması |
| `chainStore` | char | 1 | Zincir mağazaya bağlı mı |
| `DiscInRet` | char | 1 | İadede belge indirimine izin var mı |
| `State2` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `Indicator` | nvarchar | 2 | Gösterge |
| `Block` | nvarchar | 100 | Mahalle |
| `MailBlock` | nvarchar | 100 | Teslimat adresi: mahalle |
| `Password` | nvarchar | 32 | Muhatap şifresi (eski web modülü) |
| `Deleted` | char | 1 | Silinme işareti |
| `IBAN` | nvarchar | 50 | Varsayılan IBAN |
| `FormCode` | int |  | 1099 form kodu (ABD) |
| `Box1099` | nvarchar | 20 | 1099 kutu numarası (ABD) |
| `BackOrder` | char | 1 | Bekleyen siparişe izin var mı (Y: Evet, N: Hayır) |
| `PartDelivr` | char | 1 | Kısmi teslimata izin var mı (Y: Evet, N: Hayır) |
| `DunnLevel` | int |  | İhtar seviyesi |
| `DunnDate` | datetime |  | Son ihtar tarihi |
| `BlockDunn` | char | 1 | İhtar gönderilmesin mi (Y: Evet, N: Hayır) |
| `CollecAuth` | char | 1 | Otomatik tahsil yetkisi var mı |
| `DME` | nvarchar | 5 | Banka veri değişimi kimliği |
| `InstrucKey` | nvarchar | 30 | Banka talimat anahtarı |
| `SinglePaym` | char | 1 | Her belge ayrı mı ödensin |
| `ISRBillId` | nvarchar | 9 | Ödeme fişi kesen numarası (İsviçre) |
| `PaymBlock` | char | 1 | Ödeme blokajı var mı (Y: Evet, N: Hayır) |
| `RefDetails` | nvarchar | 20 | Banka referans ayrıntısı |
| `OwnerIdNum` | nvarchar | 15 | Hesap sahibinin kimlik numarası |
| `PyBlckDesc` | int |  | Ödeme blokajı nedeni |
| `HousBnkCry` | nvarchar | 3 | Şirket bankasının ülkesi |
| `HousBnkBrn` | nvarchar | 50 | Şirket bankasının şubesi |
| `SysMatchNo` | int |  | Son sistem mutabakatı numarası |
| `VatIdUnCmp` | nvarchar | 32 | Birleşik vergi numarası |
| `TolrncDays` | smallint |  | Tolerans günü |
| `SelfInvoic` | char | 1 | Faturayı alıcı mı keser |
| `DeferrTax` | char | 1 | Ertelenmiş vergi mi |
| `LetterNum` | nvarchar | 20 | Vergi muafiyet yazısının numarası |
| `MaxAmount` | numeric | 19,6 | En yüksek muafiyet tutarı |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `CrtfcateNO` | nvarchar | 20 | Sertifika numarası |
| `ExpireDate` | datetime |  | Sertifikanın son geçerlilik tarihi |
| `NINum` | nvarchar | 20 | Ulusal kayıt numarası |
| `AccCritria` | char | 1 | Tahakkuk esası mı |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Equ` | char | 1 | Eşitleme vergisine tabi mi (İspanya) |
| `HldCode` | nvarchar | 20 | Tatil takvimi |
| `MltMthNum` | int |  | Son çoklu mutabakat numarası |
| `TypWTReprt` | char | 1 | Stopaj raporundaki muhatap türü |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `RepName` | nvarchar | 15 | Temsilci adı |
| `Industry` | ntext |  | Faaliyet alanı (metin) |
| `Business` | ntext |  | İş kolu (metin) |
| `WTTaxCat` | ntext |  | Stopaj kategorisi |
| `IsDomestic` | char | 1 | Yurt içi muhatap mı |
| `IsResident` | char | 1 | Mukim mi |
| `AutoCalBCG` | char | 1 | Banka masrafı kendiliğinden hesaplansın mı |
| `OtrCtlAcct` | nvarchar | 15 | Diğer alacak veya borç hesabı |
| `AliasName` | ntext |  | Takma ad |
| `Building` | ntext |  | Bina bilgisi |
| `MailBuildi` | ntext |  | Teslimat adresi: bina |
| `BoEPrsnt` | nvarchar | 15 | Sunulan müşteri senetleri hesabı |
| `BoEDiscnt` | nvarchar | 15 | İskonto edilen müşteri senetleri hesabı |
| `BoEOnClct` | nvarchar | 15 | Tahsildeki senetler hesabı |
| `UnpaidBoE` | nvarchar | 15 | Ödenmemiş senetler hesabı |
| `ITWTCode` | nvarchar | 4 | Gelir vergisi stopaj kodu |
| `ChannlBP` | nvarchar | 15 | Aracı muhatap |
| `DfTcnician` | int |  | Varsayılan teknisyen |
| `HousActKey` | int |  | Şirket banka hesabının iç numarası |
| `Profession` | nvarchar | 50 | Meslek |
| `CDPNum` | smallint |  | Kapanış tarihi yönteminin numarası |
| `DflBankKey` | int |  | Varsayılan banka anahtarı |
| `BCACode` | nvarchar | 3 | Banka masrafı paylaşım kodu |
| `UseShpdGd` | char | 1 | Sevk edilen mallar hesabı kullanılsın mı |
| `RegNum` | nvarchar | 32 | Şirket sicil numarası |
| `VerifNum` | nvarchar | 32 | Stopaj doğrulama numarası |
| `BankCtlKey` | nvarchar | 2 | Varsayılan banka kontrol anahtarı |
| `HousCtlKey` | nvarchar | 2 | Şirket bankası kontrol anahtarı |
| `AddrType` | nvarchar | 100 | Adres türü (cadde, bulvar gibi) |
| `InsurOp347` | char | 1 | 347 beyanı sigorta işlemi (İspanya) |
| `MailAddrTy` | nvarchar | 100 | Teslimat adresi: adres türü |
| `StreetNo` | nvarchar | 100 | Kapı numarası |
| `MailStrNo` | nvarchar | 100 | Teslimat adresi: kapı numarası |
| `TaxRndRule` | char | 1 | Vergi yuvarlama kuralı |
| `VendTID` | int |  | Satıcı türü numarası |
| `ThreshOver` | char | 1 | Stopaj eşiği dikkate alınmasın mı (Hindistan) |
| `SurOver` | char | 1 | Ek vergi dikkate alınmasın mı (Hindistan) |
| `VendorOcup` | nvarchar | 15 | Satıcının mesleği |
| `OpCode347` | char | 1 | 347 beyanı işlem kodu (İspanya) |
| `DpmIntAct` | nvarchar | 15 | Avans ara hesabı |
| `ResidenNum` | char | 1 | Mukim numarası |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `PlngGroup` | nvarchar | 10 | Planlama grubu |
| `VatIDNum` | nvarchar | 32 | KDV kimlik numarası |
| `Affiliate` | char | 1 | Bağlı şirket mi |
| `MivzExpSts` | char | 1 | Mivzak aktarım durumu (İsrail) |
| `HierchDdct` | char | 1 | Hiyerarşik kesinti mi |
| `CertWHT` | char | 1 | Stopaj belgesi var mı |
| `CertBKeep` | char | 1 | Defter tutma belgesi var mı |
| `WHShaamGrp` | char | 1 | Stopaj Shaam grubu (İsrail) |
| `DatevAcct` | nvarchar | 9 | DATEV hesabı (Almanya) |
| `DatevFirst` | char | 1 | DATEV ilk veri girişi (Almanya) |
| `GTSRegNum` | nvarchar | 20 | Altın vergi sistemi kayıt numarası (Çin) |
| `GTSBankAct` | nvarchar | 80 | Altın vergi sistemi banka hesabı (Çin) |
| `GTSBilAddr` | nvarchar | 80 | Altın vergi sistemi fatura adresi (Çin) |
| `HsBnkSwift` | nvarchar | 50 | Şirket bankasının SWIFT kodu |
| `HsBnkIBAN` | nvarchar | 50 | Şirket bankasının IBAN'ı |
| `AutoPost` | char | 1 | Otomatik kayıt türü (faiz ve ücret) |
| `IntrAcc` | nvarchar | 15 | Faiz hesabı |
| `FeeAcc` | nvarchar | 15 | Ücret hesabı |
| `CpnNo` | int |  | Kampanya numarası |
| `NTSWebSite` | smallint |  | E-vergi sitesi (Güney Kore) |
| `Number` | int |  | Numara |
| `EDocExpFrm` | int |  | Elektronik belge dosya biçimi |
| `TaxIdIdent` | char | 1 | Vergi numarası türü |
| `Attachment` | ntext |  | Ek dosya yolu |
| `DiscRel` | char | 1 | İndirim gruplarının ilişkisi (en düşük, en yüksek, ortalama, toplam gibi) |
| `NoDiscount` | char | 1 | İndirim uygulanmasın mı (Y: Evet, N: Hayır) |
| `SCAdjust` | char | 1 | Sistem para birimi düzeltmesi yapılsın mı |
| `DflAgrmnt` | int |  | Varsayılan çerçeve anlaşma |
| `GlblLocNum` | nvarchar | 50 | Küresel yer numarası (GLN) |
| `SenderID` | nvarchar | 50 | EDI gönderen kimliği |
| `RcpntID` | nvarchar | 50 | EDI alıcı kimliği |
| `MainUsage` | int |  | Ana kullanım kodu (Brezilya) |
| `SefazCheck` | char | 1 | Vergi dairesi durumu denetlensin mi (Brezilya) |
| `ChecksBalL` | numeric |  | Tahsil edilmemiş çekler (yerel para birimi) |
| `ChecksBalS` | numeric |  | Tahsil edilmemiş çekler (sistem para birimi) |
| `DateFrom` | datetime |  | İlişki başlangıç tarihi |
| `DateTill` | datetime |  | İlişki bitiş tarihi |
| `RelCode` | nvarchar | 2 | İlişki kodu |
| `OKATO` | nvarchar | 11 | Bölge kodu OKATO (Rusya) |
| `OKTMO` | nvarchar | 12 | Bölge kodu OKTMO (Rusya) |
| `KBKCode` | nvarchar | 20 | Bütçe sınıflandırma kodu (Rusya) |
| `TypeOfOp` | char | 1 | İşlem türü |
| `MandateID` | nvarchar | 35 | SEPA ödeme yetkisi numarası |
| `SignDate` | datetime |  | SEPA yetkisinin imza tarihi |
| `Remark1` | int |  | Açıklama 1 kodu |
| `ConCerti` | nvarchar | 20 | İndirimli vergi belgesi (Hindistan) |
| `TpCusPres` | int |  | Son kullanıcının satışta bulunma şekli (Brezilya) |
| `RoleTypCod` | nvarchar | 2 | Rol türü kodu |
| `BlockComm` | char | 1 | Pazarlama iletisi gönderilmesin mi |
| `EmplymntCt` | nvarchar | 2 | İstihdam kategorisi (İtalya) |
| `ExcptnlEvt` | nvarchar | 1 | Olağandışı olay kodu (İtalya) |
| `ExpnPrfFnd` | numeric | 19,6 | Meslek fonu giderleri (İtalya) |
| `EdrsFromBP` | char | 1 | Bu muhataptan ciro edilebilir çek alınır mı |
| `EdrsToBP` | char | 1 | Bu muhatap cirolu çek kabul eder mi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `EDocGenTyp` | char | 1 | Elektronik belge üretme türü |
| `eStreet` | nvarchar | 38 | Elektronik belge adresi: sokak |
| `eStreetNum` | nvarchar | 4 | Elektronik belge adresi: kapı numarası |
| `eBuildnNum` | int |  | Elektronik belge adresi: bina numarası |
| `eZipCode` | nvarchar | 10 | Elektronik belge adresi: posta kodu |
| `eCityTown` | nvarchar | 48 | Elektronik belge adresi: şehir |
| `eCountry` | nvarchar | 3 | Elektronik belge adresi: ülke |
| `eDistrict` | nvarchar | 3 | Elektronik belge adresi: ilçe |
| `RepFName` | nvarchar | 20 | Temsilcinin adı |
| `RepSName` | nvarchar | 36 | Temsilcinin soyadı |
| `RepCmpName` | nvarchar | 36 | Temsilci şirketin adı |
| `RepFisCode` | nvarchar | 16 | Temsilcinin vergi kodu |
| `RepAddID` | nvarchar | 28 | Temsilcinin ek kimlik numarası |
| `PECAddr` | nvarchar | 254 | Kayıtlı e-posta adresi (İtalya) |
| `IPACodePA` | nvarchar | 32 | Kamu kurumu alıcı kodu (İtalya) |
| `PriceMode` | char | 1 | Fiyat türü (net veya brüt) |
| `EffecPrice` | char | 1 | Geçerli fiyatın nasıl bulunacağı |
| `TxExMxVdTp` | char | 1 | Muafiyet üst sınırının denetim türü |
| `MerchantID` | nvarchar | 15 | Üye işyeri numarası |
| `UseBilAddr` | char | 1 | Vergi fatura adresine göre mi belirlensin (Hindistan) |
| `NaturalPer` | char | 1 | Gerçek kişi mi |
| `DPPStatus` | char | 1 | Kişisel veri koruma durumu (N: Yok, D: Silindi) |
| `EnAddID` | ntext |  | Kimlik numarası 2'nin şifreli hâli |
| `EncryptIV` | nvarchar | 100 | Şifreleme başlangıç değeri (teknik) |
| `EnDflAccnt` | ntext |  | Varsayılan hesabın şifreli hâli |
| `EnDflIBAN` | ntext |  | Varsayılan IBAN'ın şifreli hâli |
| `EnERD4In` | char | 1 | Tahsilatta kur farkı hesaplansın mı |
| `EnERD4Out` | char | 1 | Ödemede kur farkı hesaplansın mı |
| `DflCustomr` | char | 1 | Varsayılan müşteri |
| `TspEntry` | int |  | Varsayılan taşıyıcı |
| `TspLine` | int |  | Varsayılan taşıma satırı |
| `AggregDoc` | char |  | Toplu belge mi |
| `EBVatExCau` | int |  | KDV muafiyet nedeni (elektronik defter) |
| `DataVers` | int |  | Veri sürümü (teknik) |
| `LegalText` | nvarchar |  | Yasal metin |
| `VatResDate` | datetime |  | KDV muafiyet kararının tarihi |
| `VatResCode` | int |  | KDV muafiyet nedeni kodu |
| `EnIBAN` | ntext |  | IBAN'ın şifreli hâli |
| `DefaultCur` | nvarchar |  | Varsayılan para birimi |
| `VatResName` | nvarchar |  | KDV muafiyetini veren kurum |
| `VatResAddr` | nvarchar |  | KDV muafiyetini veren kurumun adresi |
| `CertDetail` | nvarchar |  | Sertifika ayrıntısı |
| `EORINumber` | nvarchar |  | AB gümrük kayıt numarası (EORI) |
| `FCEPmnMean` | char |  | Elektronik kredi faturasının ödeme şekli (Arjantin) |
| `ExLettDate` | datetime |  | Muafiyet yazısının tarihi |
| `NotRel4MI` | char |  | Aylık faturaya girmesin mi |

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
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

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
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `AddrType` | nvarchar | 100 | Adres türü (cadde, bulvar gibi) |
| `AltTaxId` | nvarchar | 32 | Diğer vergi numarası |
| `Ntnlty` | nvarchar | 100 | Uyruk |
| `DIOTNat` | nvarchar | 3 | DIOT uyruğu (Meksika) |
| `GSTRegnNo` | nvarchar | 15 | Mal ve hizmet vergisi numarası (Hindistan) |
| `GSTType` | int |  | Mal ve hizmet vergisi kayıt türü (Hindistan) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `EncryptIV` | nvarchar |  | Şifreleme başlangıç değeri (teknik) |
| `VatResDate` | datetime |  | KDV muafiyet kararının tarihi |
| `VatResCode` | int |  | KDV muafiyet nedeni kodu |
| `VatResName` | nvarchar |  | KDV muafiyetini veren kurum |
| `VatResAddr` | nvarchar |  | KDV muafiyetini veren kurumun adresi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `Country` | [`OCRY`](#ocry) | `Country` = `Code` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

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
| `Pager` | nvarchar | 30 | Çağrı cihazı |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `Password` | nvarchar | 8 | Muhatap şifresi (eski web modülü) |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `BirthPlace` | nvarchar | 100 | Doğum yeri |
| `updateDate` | datetime |  | Son değişiklik tarihi |
| `updateTime` | int |  | Son değişiklik saati |
| `BirthCity` | nvarchar | 100 | Doğduğu şehir |
| `BirthState` | nvarchar | 3 | Doğduğu il veya eyalet |
| `ResidCity` | nvarchar | 100 | Oturduğu şehir |
| `ResidCntry` | nvarchar | 100 | Oturduğu ülke |
| `ResidState` | nvarchar | 3 | Oturduğu il veya eyalet |
| `NFeRcpn` | char | 1 | Elektronik fatura alıcısı mı (Brezilya) |
| `FiscalCode` | nvarchar | 16 | Kişisel vergi kodu |
| `NaturalPer` | char | 1 | Gerçek kişi mi |
| `DPPStatus` | char | 1 | Kişisel veri koruma durumu (N: Yok, D: Silindi) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `EncryptIV` | nvarchar |  | Şifreleme başlangıç değeri (teknik) |
| `Frgncntry` | nvarchar |  | Yabancı ülke |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `EmlGrpCode` | [`OEGP`](#oegp) | `EmlGrpCode` = `EmlGrpCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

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

## OTBP

Kampanya hedef grubundaki muhataplar

> Hedef grup başlığı `OTGG` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CntctPrsn` | nvarchar | 90 | İlgili kişi |
| `Title` | nvarchar | 10 | Unvan |
| `Position` | nvarchar | 90 | Görev |
| `E_Mail` | nvarchar | 100 | E-posta |
| `Address` | nvarchar | 100 | Adres |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `City` | nvarchar | 100 | Şehir |
| `County` | nvarchar | 100 | İlçe |
| `Telephone` | nvarchar | 20 | Telefon |
| `Cellolar` | nvarchar | 50 | Cep telefonu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |

## OVTP

Satıcı türleri

**Birincil anahtar:** `ABSEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ABSEntry` | int |  | Tür numarası |
| `VendorType` | nvarchar | 32 | Satıcı türü |
| `Descript` | nvarchar | 120 | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OCNT

İlçe tanımları

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | İlçenin iç numarası |
| `Code` | nvarchar | 7 | İlçe kodu |
| `Name` | nvarchar | 100 | İlçe adı |
| `State` | nvarchar | 3 | İl veya eyalet kodu |
| `Country` | nvarchar | 3 | Ülke kodu |
| `TaxZone` | char | 1 | Vergisiz bölge mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](#ocry) | `Country` = `Code` |

## OTOF

Vergi daireleri

**Birincil anahtar:** `TOFCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TOFCode` | int |  | Vergi dairesi kodu |
| `TOFName` | nvarchar | 100 | Vergi dairesi adı |

## OCMM

İletişim araçları (e-posta, telefon gibi)

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `CommCode` | nvarchar | 50 | İletişim aracı kodu |
| `CommDesc` | nvarchar | 100 | Açıklama |

## CRDC

Muhataba hangi araçlarla ulaşılabileceği

**Birincil anahtar:** `CardCode`, `CommMeanId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CommMeanId` | int |  | İletişim aracının iç numarası |
| `Select` | char | 1 | Seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | `CardCode` = `CardCode` |
| `CommMeanId` | [`OCMM`](#ocmm) | `CommMeanId` = `AbsEntry` |

## CPRC

İlgili kişiye hangi araçlarla ulaşılabileceği

**Birincil anahtar:** `CntctCode`, `CommMeanID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `CommMeanID` | int |  | İletişim aracının iç numarası |
| `Select` | char | 1 | Seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CntctCode` | [`OCPR`](#ocpr) | `CntctCode` = `CntctCode` |
| `CommMeanID` | [`OCMM`](#ocmm) | `CommMeanID` = `AbsEntry` |
