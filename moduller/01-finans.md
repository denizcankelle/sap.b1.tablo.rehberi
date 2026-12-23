# Finans ve Muhasebe Modülü

[← Ana sayfa](../README.md) · 60 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OACT`](#oact) | Hesap planı: ana hesap kartları | 121 |
| [`OJDT`](#ojdt) | Muhasebe fişi başlığı (yevmiye kaydı) | 113 |
| [`JDT1`](#jdt1) | Muhasebe fişi satırları | 136 |
| [`JDT2`](#jdt2) | Muhasebe fişinin stopaj satırları | 11 |
| [`OBTF`](#obtf) | Fiş yığını: henüz kaydedilmemiş muhasebe fişi başlıkları | 18 |
| [`BTF1`](#btf1) | Fiş yığınındaki fişlerin satırları | 17 |
| [`OBTD`](#obtd) | Fiş yığınları listesi | 9 |
| [`OFPR`](#ofpr) | Kayıt dönemleri (mali dönemler) | 15 |
| [`OACP`](#oacp) | Dönem kategorileri: mali yıl ve o yılın varsayılan hesapları | 15 |
| [`OPID`](#opid) | Dönem göstergeleri | 1 |
| [`OTRC`](#otrc) | Muhasebe işlem kodları | 3 |
| [`ORTT`](#ortt) | Günlük döviz kurları | 5 |
| [`OCRN`](#ocrn) | Para birimleri | 11 |
| [`OPRC`](#oprc) | Masraf merkezleri | 10 |
| [`OCCT`](#occt) | Masraf merkezi türleri | 2 |
| [`ODIM`](#odim) | Maliyet muhasebesi boyutları | 4 |
| [`OOCR`](#oocr) | Dağıtım kuralları | 8 |
| [`OCR1`](#ocr1) | Dağıtım kuralının masraf merkezleri | 6 |
| [`OPRJ`](#oprj) | Proje kodları (muhasebe projesi) | 6 |
| [`OBGS`](#obgs) | Bütçe senaryoları | 8 |
| [`OBGT`](#obgt) | Hesap bazında yıllık bütçe | 13 |
| [`BGT1`](#bgt1) | Bütçenin aylara dağılımı | 11 |
| [`BGT2`](#bgt2) | Bütçenin masraf merkezlerine dağılımı | 7 |
| [`BGT3`](#bgt3) | Masraf merkezi bütçesinin aylara dağılımı | 6 |
| [`OBGD`](#obgd) | Bütçe dağıtım yöntemleri | 15 |
| [`OITR`](#oitr) | İç mutabakat (kapatma) başlığı | 15 |
| [`ITR1`](#itr1) | İç mutabakatın kapattığı satırlar | 15 |
| [`OMTH`](#omth) | Dış mutabakat geçmişi (banka eşleme) | 8 |
| [`ORCR`](#orcr) | Tekrarlayan muhasebe kayıtları | 15 |
| [`RCR1`](#rcr1) | Tekrarlayan kaydın satırları | 10 |
| [`OTRT`](#otrt) | Kayıt şablonları | 5 |
| [`TRT1`](#trt1) | Kayıt şablonunun satırları | 9 |
| [`OFRT`](#ofrt) | Mali tablo şablonları | 5 |
| [`OFRC`](#ofrc) | Mali tablo şablonunun satırları (kategoriler) | 11 |
| [`FRC1`](#frc1) | Mali tablo kategorilerine bağlı hesaplar | 7 |
| [`OCFW`](#ocfw) | Nakit akışı kalemleri | 6 |
| [`OCFT`](#ocft) | Nakit akışı hareketleri | 17 |
| [`OASG`](#oasg) | Hesap bölümü tanımları (bölümlü hesap planı) | 4 |
| [`OASC`](#oasc) | Hesap bölümlerinin değerleri | 4 |
| [`OGAR`](#ogar) | Gelişmiş hesap belirleme kuralları | 21 |
| [`OIDX`](#oidx) | Endeksler (enflasyon düzeltmesi için) | 3 |
| [`OCBI`](#ocbi) | Merkez bankası göstergeleri | 2 |
| [`CCPD`](#ccpd) | Dönem sonu kapanışının kayıtları: kâr/zarar hesaplarının devri | 17 |
| [`ORTM`](#ortm) | Kur farkı değerlemesi: hesap ve muhatap bazında sonuç | 16 |
| [`RTM1`](#rtm1) | Kur farkı değerlemesinin fiş satırı ayrıntısı | 17 |
| [`ORTS`](#orts) | Rapor için tutulan enflasyon endeksi ve döviz kurları | 4 |
| [`OMDR`](#omdr) | Elle dağıtım kuralı: belge satırında tek seferlik masraf merkezi dağılımı | 9 |
| [`MDR1`](#mdr1) | Elle dağıtım kuralının masraf merkezleri | 6 |
| [`OCEM`](#ocem) | Maliyet unsurları | 5 |
| [`OACG`](#oacg) | Ana hesap kategorileri (rapor sınıfları) | 4 |
| [`OACR`](#oacr) | Tahakkuk türleri | 6 |
| [`OJET`](#ojet) | Muhasebe fişi belge türleri | 4 |
| [`OTTR`](#ottr) | Fiş açıklama şablonları | 2 |
| [`CPA1`](#cpa1) | Mali yılın yarı mamul hesap eşleştirmesi | 4 |
| [`OCFL`](#ocfl) | Nakit akışına elle eklenen beklenen giriş ve çıkışlar | 13 |
| [`OCFH`](#ocfh) | Kaydedilmiş nakit akış tabloları | 6 |
| [`CFH1`](#cfh1) | Kaydedilmiş nakit akış tablosunun satırları | 7 |
| [`OGPA`](#ogpa) | Brüt kâr düzeltme işlemleri | 12 |
| [`GPA1`](#gpa1) | Brüt kâr düzeltmesindeki belge satırları | 19 |
| [`BTF2`](#btf2) | Fiş yığınındaki fişlerin stopaj satırları | 9 |

## OACT

Hesap planı: ana hesap kartları

> Başlık hesapları da bu tablodadır. Yalnızca kayıt yapılabilen hesaplar için `Postable = 'Y'` filtresi koyun.

> `CurrTotal` anlık bakiyedir. Belirli bir tarihteki bakiye için `JDT1` satırlarını toplayın.

**Birincil anahtar:** `AcctCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcctCode` | nvarchar | 15 | Ana hesap kodu; bölümlü hesapta iç kod |
| `FormatCode` | nvarchar | 210 | Bölümlü hesabın birleşik kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `FrgnName` | nvarchar | 100 | Yabancı dildeki hesap adı |
| `Postable` | char | 1 | Kayıt yapılabilir mi (Y: Evet, N: Başlık hesabı) |
| `Levels` | smallint |  | Hesap planındaki seviye |
| `FatherNum` | nvarchar | 15 | Üst hesap kodu |
| `GrpLine` | int |  | Üst hesap altındaki sıra |
| `GroupMask` | smallint |  | Hesap çekmecesi (1: Varlıklar, 2: Yükümlülükler, 3: Öz kaynaklar, 4: Gelirler, 5 ve üstü: maliyet, gider ve diğerleri) * |
| `ActType` | char | 1 | Hesap türü (I: Gelir, E: Gider, N: Diğer) |
| `CurrTotal` | numeric | 19,6 | Güncel bakiye (yerel para birimi) |
| `SysTotal` | numeric | 19,6 | Güncel bakiye (sistem para birimi) |
| `FcTotal` | numeric | 19,6 | Güncel bakiye (döviz) |
| `ActCurr` | nvarchar | 3 | Hesabın para birimi (##: Bütün para birimleri) |
| `Finanse` | char | 1 | Nakit hesabı mı (Y: Evet, N: Hayır) |
| `LocManTran` | char | 1 | Kontrol hesabı mı (Y: Evet, N: Hayır); evetse elle doğrudan kayıt yapılmaz |
| `Budget` | char | 1 | Bütçeye bağlı mı (Y: Evet, N: Hayır) |
| `RealAcct` | char | 1 | Gerçek hesap mı |
| `RevalMatch` | char | 1 | Kur değerlemesi yapılsın mı (Y: Evet, N: Hayır) |
| `RateTrans` | char | 1 | Kur çevrimi yapılsın mı |
| `Protected` | char | 1 | Gizli hesap mı (Y: Evet, N: Hayır) |
| `Segment_0` | nvarchar | 20 | Hesap kodunun 1. bölümü |
| `Segment_1` | nvarchar | 20 | Hesap kodunun 2. bölümü |
| `Project` | nvarchar | 20 | Proje kodu |
| `Details` | nvarchar | 254 | Ayrıntı açıklaması |
| `ExportCode` | nvarchar | 10 | Dışa aktarma kodu |
| `ValidFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `FrozenFor` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `FrozenFrom` | datetime |  | Pasif olduğu dönemin başı |
| `FrozenTo` | datetime |  | Pasif olduğu dönemin sonu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `EndTotal` | numeric | 19,6 | Açılış bakiyesi |
| `Groups` | nvarchar | 8 | Ana grup |
| `Frozen` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `Fixed` | char | 1 | Ana hesap mı |
| `AccntntCod` | nvarchar | 15 | Dış muhasebe kodu |
| `CashBox` | char | 1 | Sermaye hesabı mı |
| `TaxIncome` | char | 1 | Vergili gelir tanımı |
| `ExmIncome` | char | 1 | Muaf gelir tanımı |
| `ExtrMatch` | int |  | Son dış mutabakat numarası |
| `IntrMatch` | int |  | Son iç mutabakat numarası |
| `Transfered` | char | 1 | Sonraki yıla aktarıldı mı (Y: Evet, N: Hayır) |
| `BlncTrnsfr` | char | 1 | Bakiye sonraki yıla aktarıldı mı |
| `OverType` | char | 1 | Dağıtım türü |
| `OverCode` | nvarchar | 8 | Dağıtım kuralı |
| `SysMatch` | int |  | Son sistem mutabakatı numarası |
| `PrevYear` | char | 1 | Önceki yıldan mı geldi |
| `RateDifAct` | nvarchar | 15 | Kur farkı hesabı |
| `Advance` | char | 1 | Avans hesabı mı |
| `ExtraSum` | numeric | 19,6 | Ek tutar |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `LocMth` | char | 1 | Mutabakat yerel para biriminde mi yapılsın |
| `MTHCounter` | int |  | Mutabakat sayacı (teknik) |
| `BNKCounter` | int |  | Banka ekstresi sayacı (teknik) |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `ValidComm` | nvarchar | 30 | Etkin olma açıklaması |
| `FrozenComm` | nvarchar | 30 | Pasif olma açıklaması |
| `Segment_2` | nvarchar | 20 | Hesap kodunun 3. bölümü |
| `Segment_3` | nvarchar | 20 | Hesap kodunun 4. bölümü |
| `Segment_4` | nvarchar | 20 | Hesap kodunun 5. bölümü |
| `Segment_5` | nvarchar | 20 | Hesap kodunun 6. bölümü |
| `Segment_6` | nvarchar | 20 | Hesap kodunun 7. bölümü |
| `Segment_7` | nvarchar | 20 | Hesap kodunun 8. bölümü |
| `Segment_8` | nvarchar | 20 | Hesap kodunun 9. bölümü |
| `Segment_9` | nvarchar | 20 | Hesap kodunun 10. bölümü |
| `CfwRlvnt` | char | 1 | Nakit akışına girsin mi (Y: Evet, N: Hayır) |
| `ExchRate` | char | 1 | Kur farkı hesabı mı |
| `RevalAcct` | nvarchar | 15 | Değerleme hesabı |
| `LastRevBal` | numeric | 19,6 | Son değerlemedeki bakiye |
| `LastRevDat` | datetime |  | Son değerleme tarihi |
| `DfltVat` | nvarchar | 8 | Varsayılan KDV grubu |
| `VatChange` | char | 1 | KDV grubu değiştirilebilir mi |
| `Category` | int |  | Hesap kategorisi |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `OverCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `OverCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OverCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OverCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `DfltTax` | nvarchar | 8 | Varsayılan vergi kodu |
| `TaxPostAcc` | char | 1 | Vergi hesabı türü (N: Değil, R: Satış vergisi, P: Satın alma vergisi) |
| `AcctStrLe` | nvarchar | 2 | Hesap yapısı düzeyi |
| `MeaUnit` | nvarchar | 10 | Ölçü birimi |
| `BalDirect` | nvarchar | 4 | Beklenen bakiye yönü |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `PlngLevel` | nvarchar | 2 | Planlama düzeyi (entegrasyon için) |
| `MultiLink` | char | 1 | Birden çok bağlantıya izin var mı |
| `PrjRelvnt` | char | 1 | Kayıtta proje isteniyor mu |
| `Dim1Relvnt` | char | 1 | Kayıtta 1. boyut isteniyor mu |
| `Dim2Relvnt` | char | 1 | Kayıtta 2. boyut isteniyor mu |
| `Dim3Relvnt` | char | 1 | Kayıtta 3. boyut isteniyor mu |
| `Dim4Relvnt` | char | 1 | Kayıtta 4. boyut isteniyor mu |
| `Dim5Relvnt` | char | 1 | Kayıtta 5. boyut isteniyor mu |
| `AccrualTyp` | char | 1 | Tahakkuk türü |
| `DatevAcct` | nvarchar | 8 | DATEV hesabı (Almanya) |
| `DatevAutoA` | char | 1 | DATEV otomatik hesabı mı (Almanya) |
| `DatevFirst` | char | 1 | DATEV ilk veri girişi (Almanya) |
| `SnapShotId` | int |  | Anlık görüntü numarası (teknik) |
| `PCN874Rpt` | char | 1 | PCN874 raporuna girsin mi (İsrail) |
| `SCAdjust` | char | 1 | Sistem para birimi düzeltmesi yapılsın mı |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `SubLedgerN` | nvarchar | 60 | Yardımcı defter numarası |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `ActId` | nvarchar | 210 | Hesap kimliği |
| `ClosingAcc` | nvarchar | 15 | Kapanış hesabı |
| `PurpCode` | nvarchar | 2 | Hesap amacı kodu |
| `RefCode` | nvarchar | 30 | Referans hesap kodu (Brezilya) |
| `BlocManPos` | char | 1 | Elle kayıt engelli mi (Y: Evet, N: Hayır) |
| `PriAccCode` | nvarchar | 15 | Birincil kapanış hesabı |
| `CstAccOnly` | char | 1 | Yalnızca maliyet hesabı mı |
| `AlloweFrom` | numeric | 19,6 | İzin verilen bakiye alt sınırı |
| `AllowedTo` | numeric | 19,6 | İzin verilen bakiye üst sınırı |
| `BalanceA` | char | 1 | İzin verilen bakiye |
| `RmrkTmpt` | int |  | Açıklama şablonu |
| `CemRelvnt` | char | 1 | Maliyet unsuru isteniyor mu |
| `CemCode` | nvarchar | 20 | Maliyet unsuru kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FatherNum` | [`OACT`](#oact) | `FatherNum` = `AcctCode` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## OJDT

Muhasebe fişi başlığı (yevmiye kaydı)

> Bütün belgelerin muhasebe kaydı burada toplanır. Kaynak belge `TransType` ile türünden, `CreatedBy` ile iç numarasından bulunur.

> `Number` ekrandaki fiş numarasıdır, `TransId` ise tabloları bağlayan iç numaradır.

**Birincil anahtar:** `TransId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `Number` | int |  | Fiş numarası |
| `Series` | int |  | Numara serisi |
| `TransType` | nvarchar | 20 | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `CreatedBy` | int |  | İşlemi oluşturan belgenin iç numarası |
| `BaseRef` | nvarchar | 11 | İşlemi oluşturan belgenin numarası |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `VatDate` | datetime |  | KDV tarihi |
| `Memo` | nvarchar | 50 | Açıklama |
| `Ref1` | nvarchar | 100 | Referans 1 |
| `Ref2` | nvarchar | 100 | Referans 2 |
| `Ref3` | nvarchar | 27 | Referans 3 |
| `LocTotal` | numeric | 19,6 | Fiş toplamı (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Fiş toplamı (döviz) |
| `SysTotal` | numeric | 19,6 | Fiş toplamı (sistem para birimi) |
| `TransCurr` | nvarchar | 3 | Fişin para birimi |
| `TransRate` | numeric | 19,6 | Fiş kuru |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `Project` | nvarchar | 20 | Proje kodu |
| `Indicator` | nvarchar | 2 | Gösterge |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `AdjTran` | char | 1 | Düzeltme kaydı mı (Y: Evet, N: Hayır) |
| `AutoStorno` | char | 1 | Otomatik ters kayıt var mı (Y: Evet, N: Hayır) |
| `StornoDate` | datetime |  | Ters kayıt tarihi |
| `StornoToTr` | int |  | Bu fişin ters kaydını aldığı fişin iç numarası |
| `BatchNum` | int |  | Fiş yığını numarası |
| `BtfStatus` | char | 1 | Fişin yığın durumu (O: Taslak, C: Kaydedildi) * |
| `AutoVAT` | char | 1 | KDV otomatik mi hesaplansın (Y: Evet, N: Hayır) |
| `AutoWT` | char | 1 | Stopaj otomatik mi hesaplansın (Y: Evet, N: Hayır) |
| `WTSum` | numeric | 19,6 | Stopaj toplamı |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `Creator` | nvarchar | 155 | Fişi hazırlayan |
| `Approver` | nvarchar | 155 | Fişi onaylayan |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `OrignCurr` | nvarchar | 3 | Değerleme para birimi |
| `BtfLine` | int |  | Fiş yığınındaki satır numarası |
| `PCAddition` | char | 1 | PCA eki |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `RefndRprt` | char | 1 | İade raporuna girsin mi |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `RevSource` | char | 1 | Değerleme kaynağı |
| `Corisptivi` | char | 1 | Perakende satış tutarları (İtalya) |
| `StampTax` | char | 1 | Damga vergisine tabi mi |
| `DocSeries` | int |  | Belge serisi |
| `FolioPref` | nvarchar | 4 | Folyo ön eki |
| `FolioNum` | int |  | Folyo numarası |
| `CreateTime` | smallint |  | Oluşturulma saati |
| `BlockDunn` | char | 1 | İhtar gönderilmesin mi (Y: Evet, N: Hayır) |
| `ReportEU` | char | 1 | AB raporuna girsin mi |
| `Report347` | char | 1 | 347 raporuna girsin mi (İspanya) |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `DocType` | nvarchar | 60 | Belge türü |
| `AttNum` | int |  | Ek dosya sayısı |
| `GenRegNo` | char | 1 | Kayıt numarası üretilsin mi |
| `RG23APart2` | int |  | RG23A 2. bölüm numarası (Hindistan) |
| `RG23CPart2` | int |  | RG23C 2. bölüm numarası (Hindistan) |
| `MatType` | int |  | Malzeme türü (Brezilya) |
| `Location` | int |  | Yer |
| `SeqCode` | smallint |  | Mali sıra kodu (Brezilya) |
| `Serial` | int |  | Mali seri numarası (Brezilya) |
| `SeriesStr` | nvarchar | 3 | Mali seri metni (Brezilya) |
| `SubStr` | nvarchar | 3 | Mali alt seri metni (Brezilya) |
| `WTSumSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTApplied` | numeric | 19,6 | Uygulanan stopaj |
| `WTAppliedS` | numeric | 19,6 | Uygulanan stopaj (sistem para birimi) |
| `WTAppliedF` | numeric | 19,6 | Uygulanan stopaj (döviz) |
| `BaseAmnt` | numeric | 19,6 | Stopaj matrahı |
| `BaseAmntSC` | numeric | 19,6 | Stopaj matrahı (sistem para birimi) |
| `BaseAmntFC` | numeric | 19,6 | Stopaj matrahı (döviz) |
| `BaseVtAt` | numeric | 19,6 | Stopaj matrahındaki KDV |
| `BaseVtAtSC` | numeric | 19,6 | Stopaj matrahındaki KDV (sistem para birimi) |
| `BaseVtAtFC` | numeric | 19,6 | Stopaj matrahındaki KDV (döviz) |
| `VersionNum` | nvarchar | 11 | Kaydı oluşturan program sürümü |
| `BaseTrans` | int |  | Kaynak fişin iç numarası |
| `ResidenNum` | char | 1 | Mukim numarası |
| `OperatCode` | char | 1 | İşlem kodu |
| `SSIExmpt` | char | 1 | SSI beyanı dışında mı |
| `SignMsg` | ntext |  | Dijital imza girdi metni |
| `SignDigest` | ntext |  | Dijital imza özeti |
| `CertifNum` | nvarchar | 50 | İmza sertifikası numarası |
| `KeyVersion` | int |  | İmza anahtarının sürümü |
| `CUP` | int |  | Proje tekil kodu (İtalya) |
| `CIG` | int |  | İhale sözleşme kodu (İtalya) |
| `SupplCode` | nvarchar | 254 | Ek kod |
| `SPSrcType` | int |  | Hizmet kaydının kaynak türü |
| `SPSrcID` | int |  | Hizmet kaydının kaynak numarası |
| `SPSrcDLN` | int |  | Hizmet kaydının kaynak teslimatı |
| `DeferedTax` | char | 1 | Ertelenmiş vergi fişi mi |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `SeqNum` | int |  | Sıra numarası |
| `ECDPosTyp` | char | 1 | Elektronik defter kayıt türü (Brezilya) |
| `RptPeriod` | nvarchar | 5 | Raporlama dönemi |
| `RptMonth` | datetime |  | Raporlama ayı |
| `ExTransId` | int |  | Açılan (sergilenen) fişin iç numarası |
| `PrlLinked` | char | 1 | Bordroya bağlı mı (Meksika) |
| `PTICode` | nvarchar | 5 | Belge kesim noktası kodu (Arjantin) |
| `Letter` | char | 1 | Folyo harfi (Arjantin) |
| `FolNumFrom` | int |  | Folyo numarası başlangıcı |
| `FolNumTo` | int |  | Folyo numarası bitişi |
| `RepSection` | nvarchar | 3 | Beyan bölümü |
| `ExclTaxRep` | char | 1 | Kontrol beyanı dışında mı |
| `IsCoEntry` | char | 1 | Masraf merkezi aktarım fişi mi |
| `SAPPassprt` | ntext |  | Teknik izleme bilgisi (SAP Passport) |
| `Attachment` | ntext |  | Ek dosya yolu |
| `EBookable` | char |  | Elektronik deftere girsin mi (Yunanistan) * |
| `DataVers` | int |  | Veri sürümü (teknik) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `TransCurr` | [`OCRN`](#ocrn) | `TransCurr` = `CurrCode` |
| `TransCode` | [`OTRC`](#otrc) | `TransCode` = `TrnsCode` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |
| `FinncPriod` | [`OFPR`](#ofpr) | `FinncPriod` = `AbsEntry` |
| `StornoToTr` | [`OJDT`](#ojdt) | `StornoToTr` = `TransId` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## JDT1

Muhasebe fişi satırları

> Hesap bakiyesi, mizan ve cari ekstre bu tablodan alınır.

> `ShortName` muhatap satırında muhatap kodunu, diğer satırlarda ana hesap kodunu tutar. `Account` ise her zaman ana hesaptır (muhatapta kontrol hesabı).

**Birincil anahtar:** `TransId`, `Line_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `Line_ID` | int |  | Satır numarası (0'dan başlar) |
| `Account` | nvarchar | 15 | Ana hesap; muhatap satırında kontrol hesabı |
| `ShortName` | nvarchar | 15 | Muhatap kodu; muhatap satırı değilse ana hesap kodu |
| `ContraAct` | nvarchar | 15 | Karşı hesap veya muhatap kodu |
| `Debit` | numeric | 19,6 | Borç (yerel para birimi) |
| `Credit` | numeric | 19,6 | Alacak (yerel para birimi) |
| `FCDebit` | numeric | 19,6 | Borç (döviz) |
| `FCCredit` | numeric | 19,6 | Alacak (döviz) |
| `FCCurrency` | nvarchar | 3 | Satırın döviz cinsi |
| `SYSDeb` | numeric | 19,6 | Borç (sistem para birimi) |
| `SYSCred` | numeric | 19,6 | Alacak (sistem para birimi) |
| `BalDueDeb` | numeric | 19,6 | Kapanmamış borç (yerel para birimi) |
| `BalDueCred` | numeric | 19,6 | Kapanmamış alacak (yerel para birimi) |
| `BalFcDeb` | numeric | 19,6 | Kapanmamış borç (döviz) |
| `BalFcCred` | numeric | 19,6 | Kapanmamış alacak (döviz) |
| `BalScDeb` | numeric | 19,6 | Kapanmamış borç (sistem para birimi) |
| `BalScCred` | numeric | 19,6 | Kapanmamış alacak (sistem para birimi) |
| `DebCred` | char | 1 | Satırın yönü (D: Borç, C: Alacak) |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `LineMemo` | nvarchar | 50 | Satır açıklaması |
| `Ref1` | nvarchar | 200 | Referans 1 |
| `Ref2` | nvarchar | 200 | Referans 2 |
| `Ref3Line` | nvarchar | 27 | Satır referansı 3 |
| `TransType` | nvarchar | 20 | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `CreatedBy` | int |  | İşlemi oluşturan belgenin iç numarası |
| `BaseRef` | nvarchar | 11 | İşlemi oluşturan belgenin numarası |
| `SourceID` | int |  | Kaynak kaydın iç numarası |
| `SourceLine` | smallint |  | Kaynak satır numarası; taksitli belgede taksit sırası |
| `IntrnMatch` | int |  | İç mutabakat (kapatma) numarası |
| `ExtrMatch` | int |  | Dış mutabakat numarası (banka ekstresiyle eşleme) |
| `MthDate` | datetime |  | Son mutabakat tarihi |
| `ProfitCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `BaseSum` | numeric | 19,6 | KDV matrahı |
| `VatRate` | numeric | 19,6 | KDV oranı (%) |
| `VatAmount` | numeric | 19,6 | KDV tutarı |
| `VatLine` | char | 1 | KDV satırı mı (Y: Evet, N: Hayır) |
| `AdjTran` | char | 1 | Düzeltme kaydı mı (Y: Evet, N: Hayır) |
| `Closed` | char | 1 | Kapandı mı (Y: Evet, N: Hayır) |
| `BatchNum` | int |  | Fiş yığını numarası |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `DunnLevel` | int |  | İhtar seviyesi |
| `PayBlock` | char | 1 | Ödeme blokajı var mı (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `Ref2Date` | datetime |  | Referans tarihi |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `SystemRate` | numeric | 19,6 | Sistem para birimi kuru |
| `ToMthSum` | numeric | 19,6 | Mutabakata alınan toplam |
| `RelTransId` | int |  | Bağlı fişin iç numarası |
| `RelLineID` | int |  | Bağlı fişin satır numarası |
| `RelType` | char | 1 | Bağlantı türü |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `Indicator` | nvarchar | 2 | Gösterge |
| `RevSource` | char | 1 | Değerleme kaynağı |
| `VatDate` | datetime |  | KDV tarihi |
| `PaymentRef` | nvarchar | 27 | Ödeme referans numarası |
| `SYSBaseSum` | numeric | 19,6 | KDV matrahı (sistem para birimi) |
| `MultMatch` | int |  | Çoklu muhatap mutabakat numarası |
| `SYSVatSum` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `GrossValue` | numeric | 19,6 | Brüt tutar |
| `CheckAbs` | int |  | Çek kartının iç numarası |
| `LineType` | int |  | Satır türü |
| `SequenceNr` | int |  | Verilen sıra numarası |
| `StornoAcc` | nvarchar | 15 | Ters kayıt hesabı |
| `IsNet` | char | 1 | Net tutar mı girildi |
| `DunWizBlck` | char | 1 | İhtar sihirbazında bloke mi |
| `DunDate` | datetime |  | Son ihtar tarihi |
| `TaxType` | smallint |  | Vergi türü |
| `TaxPostAcc` | char | 1 | Vergi hesabı türü (N: Değil, R: Satış vergisi, P: Satın alma vergisi) |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `StaType` | int |  | Vergi bileşeni türü |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `GrossValFc` | numeric | 19,6 | Brüt tutar (döviz) |
| `LvlUpdDate` | datetime |  | İhtar seviyesinin değişme tarihi |
| `MIEntry` | int |  | Ödemenin girdiği aylık fatura |
| `MIVEntry` | int |  | Satıcı aylık faturasının iç numarası |
| `ClsInTP` | int |  | Vergi ödeme sihirbazında kapandı mı |
| `CenVatCom` | int |  | CENVAT bileşeni (Hindistan) |
| `MatType` | int |  | Malzeme türü (Brezilya) |
| `PstngType` | int |  | Kayıt türü |
| `ValidFrom2` | datetime |  | 2. boyut dağıtım kuralının geçerlilik başlangıcı |
| `ValidFrom3` | datetime |  | 3. boyut dağıtım kuralının geçerlilik başlangıcı |
| `ValidFrom4` | datetime |  | 4. boyut dağıtım kuralının geçerlilik başlangıcı |
| `ValidFrom5` | datetime |  | 5. boyut dağıtım kuralının geçerlilik başlangıcı |
| `Location` | int |  | Yer |
| `WTaxCode` | nvarchar | 4 | Stopaj kodu |
| `EquVatRate` | numeric | 19,6 | Eşitleme vergisi oranı (%) |
| `EquVatSum` | numeric | 19,6 | Eşitleme vergisi toplamı (İspanya) |
| `SYSEquSum` | numeric | 19,6 | Eşitleme vergisi tutarı (sistem para birimi) |
| `TotalVat` | numeric | 19,6 | Toplam vergi |
| `SYSTVat` | numeric | 19,6 | Toplam vergi (sistem para birimi) |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `WTLine` | char | 1 | Stopaj satırı mı |
| `WTApplied` | numeric | 19,6 | Uygulanan stopaj |
| `WTAppliedS` | numeric | 19,6 | Uygulanan stopaj (sistem para birimi) |
| `WTAppliedF` | numeric | 19,6 | Uygulanan stopaj (döviz) |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTSumSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `PayBlckRef` | int |  | Ödeme blokajı nedeninin iç numarası |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `InterimTyp` | int |  | Ara hesap türü |
| `DprId` | int |  | Avans talebinin numarası |
| `MatchRef` | nvarchar | 20 | Mutabakat referansı |
| `Ordered` | char | 1 | Ödeme emrine alındı mı (Y: Evet, N: Hayır) |
| `CUP` | int |  | Proje tekil kodu (İtalya) |
| `CIG` | int |  | İhale sözleşme kodu (İtalya) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `VatRegNum` | nvarchar | 32 | KDV kayıt numarası |
| `SLEDGERF` | char | 1 | Yardımcı defter işareti |
| `InitRef2` | nvarchar | 100 | İlk referans 2 |
| `InitRef3Ln` | nvarchar | 27 | İlk satır referansı 3 |
| `ExpUUID` | nvarchar | 50 | Gider belgesinin tekil kimliği |
| `ExpOPType` | char | 1 | Gider işlem türü |
| `ExTransId` | int |  | Açılan (sergilenen) fişin iç numarası |
| `DocArr` | smallint |  | Kaydın geldiği belge bölümü |
| `DocLine` | int |  | Kaynak satırın iç numarası |
| `MYFtype` | nvarchar | 2 | MYF beyan türü (Yunanistan) |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | nvarchar | 20 | Belge türü |
| `DocSubType` | nvarchar | 2 | Belge alt türü |
| `RmrkTmpt` | int |  | Açıklama şablonu |
| `CemCode` | nvarchar | 20 | Maliyet unsuru kodu |
| `EBVatExCau` | int |  | KDV muafiyet nedeni (elektronik defter) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransId` | [`OJDT`](#ojdt) | `TransId` = `TransId` |
| `Account` | [`OACT`](#oact) | `Account` = `AcctCode` |
| `ShortName` | [`OCRD`](02-is-ortaklari.md#ocrd) | `ShortName` = `CardCode` |
| `ProfitCode` | [`OOCR`](#oocr) | `ProfitCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](#oocr) | `OcrCode5` = `OcrCode` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `FinncPriod` | [`OFPR`](#ofpr) | `FinncPriod` = `AbsEntry` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## JDT2

Muhasebe fişinin stopaj satırları

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Muhasebe fişinin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |
| `BaseType` | char | 1 | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OJDT`](#ojdt) | `AbsEntry` = `TransId` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](#oact) | `Account` = `AcctCode` |

## OBTF

Fiş yığını: henüz kaydedilmemiş muhasebe fişi başlıkları

> Buradaki kayıtlar bakiyelere girmez. Yığın kaydedilince fiş `OJDT` tablosuna yazılır.

**Birincil anahtar:** `BatchNum`, `TransId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BatchNum` | int |  | Fiş yığını numarası |
| `TransId` | int |  | Yığındaki fişin numarası |
| `BtfStatus` | char | 1 | Durum (O: Açık, C: Kaydedildi) * |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `Memo` | nvarchar | 50 | Açıklama |
| `Ref1` | nvarchar | 100 | Referans 1 |
| `Ref2` | nvarchar | 100 | Referans 2 |
| `LocTotal` | numeric | 19,6 | Fiş toplamı (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Fiş toplamı (döviz) |
| `SysTotal` | numeric | 19,6 | Fiş toplamı (sistem para birimi) |
| `TransCurr` | nvarchar | 3 | Fişin para birimi |
| `TransRate` | numeric | 19,6 | Fiş kuru |
| `Project` | nvarchar | 20 | Proje kodu |
| `Series` | int |  | Numara serisi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BatchNum` | [`OBTD`](#obtd) | `BatchNum` = `BatchNum` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## BTF1

Fiş yığınındaki fişlerin satırları

**Birincil anahtar:** `BatchNum`, `TransId`, `Line_ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BatchNum` | int |  | Fiş yığını numarası |
| `TransId` | int |  | Yığındaki fişin numarası |
| `Line_ID` | int |  | Satır numarası |
| `Account` | nvarchar | 15 | Ana hesap kodu |
| `ShortName` | nvarchar | 15 | Muhatap kodu veya ana hesap kodu |
| `ContraAct` | nvarchar | 15 | Karşı hesap |
| `Debit` | numeric | 19,6 | Borç (yerel para birimi) |
| `Credit` | numeric | 19,6 | Alacak (yerel para birimi) |
| `FCDebit` | numeric | 19,6 | Borç (döviz) |
| `FCCredit` | numeric | 19,6 | Alacak (döviz) |
| `FCCurrency` | nvarchar | 3 | Satırın döviz cinsi |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `LineMemo` | nvarchar | 50 | Satır açıklaması |
| `ProfitCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |
| `VatGroup` | nvarchar | 8 | KDV grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BatchNum` | [`OBTF`](#obtf) | `BatchNum` = `BatchNum` |
| `TransId` | [`OBTF`](#obtf) | `TransId` = `TransId` |
| `Account` | [`OACT`](#oact) | `Account` = `AcctCode` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |

## OBTD

Fiş yığınları listesi

**Birincil anahtar:** `BatchNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BatchNum` | int |  | Fiş yığını numarası |
| `Status` | char | 1 | Yığın durumu (O: Açık, C: Kapalı) * |
| `NumOfTrans` | smallint |  | Yığındaki fiş sayısı |
| `DateID` | datetime |  | Yığın tarihi |
| `LocTotal` | numeric | 19,6 | Toplam (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Toplam (döviz) |
| `SysTotal` | numeric | 19,6 | Toplam (sistem para birimi) |
| `Remarks` | nvarchar | 50 | Açıklama |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## OFPR

Kayıt dönemleri (mali dönemler)

> Belgelerdeki `FinncPriod` alanı bu tablodaki `AbsEntry` değeridir, ay numarası değildir.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 20 | Dönem kodu |
| `Name` | nvarchar | 20 | Dönem adı |
| `Category` | nvarchar | 10 | Dönem kategorisi (mali yıl tanımı) |
| `SubNum` | int |  | Yıl içindeki alt dönem sırası |
| `F_RefDate` | datetime |  | Kayıt tarihi başlangıcı |
| `T_RefDate` | datetime |  | Kayıt tarihi bitişi |
| `F_DueDate` | datetime |  | İzin verilen vade tarihi başlangıcı |
| `T_DueDate` | datetime |  | İzin verilen vade tarihi bitişi |
| `F_TaxDate` | datetime |  | İzin verilen belge tarihi başlangıcı |
| `T_TaxDate` | datetime |  | İzin verilen belge tarihi bitişi |
| `PeriodStat` | char | 1 | Dönem durumu (N: Açık, S: Satış hariç açık, C: Dönem kapanışı, Y: Kilitli, A: Arşivlendi) |
| `Indicator` | nvarchar | 10 | Dönem göstergesi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Category` | [`OACP`](#oacp) | `Category` = `PeriodCat` |
| `Indicator` | [`OPID`](#opid) | `Indicator` = `Indicator` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## OACP

Dönem kategorileri: mali yıl ve o yılın varsayılan hesapları

> Varsayılan hesaplar (gelir, gider, KDV, kur farkı gibi) `LinkAct_` alanlarında ve bu tablonun diğer hesap alanlarında tutulur.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PeriodCat` | nvarchar | 10 | Dönem kategorisi |
| `PeriodName` | nvarchar | 20 | Dönem adı |
| `FinancYear` | datetime |  | Mali yılın başlangıç tarihi |
| `Year` | smallint |  | Mali yıl |
| `SubType` | char | 1 | Alt dönem türü (Y: Yıl, Q: Çeyrek, M: Ay, D: Gün) |
| `PeriodNum` | int |  | Alt dönem sayısı |
| `F_RefDate` | datetime |  | Kayıt tarihi başlangıcı |
| `T_RefDate` | datetime |  | Kayıt tarihi bitişi |
| `DfltIncom` | nvarchar | 15 | Varsayılan gelir hesabı |
| `DfltExpn` | nvarchar | 15 | Varsayılan gider hesabı |
| `COGM_Act` | nvarchar | 15 | Varsayılan satılan malın maliyeti hesabı |
| `DftStockOB` | nvarchar | 15 | Varsayılan açılış stoku hesabı |
| `RturnngAct` | nvarchar | 15 | Varsayılan satış iade hesabı |
| `PricDifAct` | nvarchar | 15 | Varsayılan fiyat farkı hesabı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DfltIncom` | [`OACT`](#oact) | `DfltIncom` = `AcctCode` |
| `DfltExpn` | [`OACT`](#oact) | `DfltExpn` = `AcctCode` |

## OPID

Dönem göstergeleri

**Birincil anahtar:** `Indicator`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Indicator` | nvarchar | 10 | Dönem göstergesi (numara serilerini ve dönemleri gruplar) |

## OTRC

Muhasebe işlem kodları

**Birincil anahtar:** `TrnsCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TrnsCode` | nvarchar | 4 | İşlem kodu |
| `TrnsCodDsc` | nvarchar | 20 | İşlem kodu açıklaması |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## ORTT

Günlük döviz kurları

> Endeks değerleri de bu tabloda tutulabilir; döviz listesi için `OCRN` ile bağlayın.

**Birincil anahtar:** `RateDate`, `Currency`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RateDate` | datetime |  | Kur tarihi |
| `Currency` | nvarchar | 3 | Para birimi |
| `Rate` | numeric | 19,6 | Kur (1 birim dövizin yerel para birimi karşılığı) |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## OCRN

Para birimleri

**Birincil anahtar:** `CurrCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrCode` | nvarchar | 3 | Para birimi kodu |
| `CurrName` | nvarchar | 20 | Para birimi adı |
| `DocCurrCod` | nvarchar | 3 | Uluslararası kod |
| `ISOCurrCod` | nvarchar | 3 | ISO para birimi kodu |
| `FrgnName` | nvarchar | 20 | Yabancı dildeki ad |
| `ChkName` | nvarchar | 20 | Belgede yazıyla tutar için ad |
| `Decimals` | smallint |  | Ondalık ayarı |
| `RoundSys` | smallint |  | Yuvarlama ayarı |
| `MaxInDiff` | numeric | 19,6 | Tahsilatta izin verilen en yüksek tutar farkı |
| `MaxOutDiff` | numeric | 19,6 | Ödemede izin verilen en yüksek tutar farkı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OPRC

Masraf merkezleri

**Birincil anahtar:** `PrcCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrcCode` | nvarchar | 8 | Masraf merkezi kodu |
| `PrcName` | nvarchar | 30 | Masraf merkezi adı |
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `GrpCode` | nvarchar | 4 | Sıralama kodu |
| `CCTypeCode` | nvarchar | 8 | Masraf merkezi türü |
| `CCOwner` | int |  | Sorumlu çalışan |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DimCode` | [`ODIM`](#odim) | `DimCode` = `DimCode` |
| `CCTypeCode` | [`OCCT`](#occt) | `CCTypeCode` = `CctCode` |
| `CCOwner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `CCOwner` = `empID` |

## OCCT

Masraf merkezi türleri

**Birincil anahtar:** `CctCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CctCode` | nvarchar | 8 | Tür kodu |
| `CctName` | nvarchar | 30 | Tür adı |

## ODIM

Maliyet muhasebesi boyutları

**Birincil anahtar:** `DimCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `DimName` | nvarchar | 15 | Sistemdeki boyut adı |
| `DimDesc` | nvarchar | 50 | Şirketin verdiği boyut adı |
| `DimActive` | char | 1 | Boyut kullanılıyor mu (Y: Evet, N: Hayır) |

## OOCR

Dağıtım kuralları

> Belgelerdeki `OcrCode` alanları bu tabloya bağlanır. Her masraf merkezi için aynı kodlu doğrudan bir kural bulunur; masraf merkezine geçmek için `OCR1` kullanın.

**Birincil anahtar:** `OcrCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `OcrName` | nvarchar | 30 | Dağıtım kuralı adı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `Direct` | char | 1 | Doğrudan masraf merkezi kuralı mı (Y: Evet, N: Hayır) |
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `IsFixedAmt` | char | 1 | Sabit tutarla mı dağıtılıyor (Y: Evet, N: Hayır) |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DimCode` | [`ODIM`](#odim) | `DimCode` = `DimCode` |

## OCR1

Dağıtım kuralının masraf merkezleri

**Birincil anahtar:** `OcrCode`, `PrcCode`, `ValidFrom` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `PrcCode` | nvarchar | 8 | Masraf merkezi kodu |
| `PrcAmount` | numeric | 19,6 | Masraf merkezinin payı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OcrCode` | [`OOCR`](#oocr) | `OcrCode` = `OcrCode` |
| `PrcCode` | [`OPRC`](#oprc) | `PrcCode` = `PrcCode` |

## OPRJ

Proje kodları (muhasebe projesi)

> Proje yönetimi modülünün projeleri `OPMG` tablosundadır; oradaki `FIPROJECT` alanı bu tabloya bağlanır.

**Birincil anahtar:** `PrjCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `PrjName` | nvarchar | 100 | Proje adı |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OBGS

Bütçe senaryoları

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Senaryonun iç numarası |
| `Name` | nvarchar | 100 | Senaryo adı |
| `BaseId` | int |  | Temel alınan senaryo |
| `InitRate` | numeric | 19,6 | Başlangıç oranı |
| `FinancYear` | datetime |  | Mali yılın başlangıcı |
| `IsMain` | char | 1 | Ana bütçe mi (Y: Evet, N: Hayır) |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PrjCode` | [`OPRJ`](#oprj) | `PrjCode` = `PrjCode` |

## OBGT

Hesap bazında yıllık bütçe

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Bütçe kaydının iç numarası |
| `Instance` | int |  | Bütçe senaryosu |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `BgdCode` | int |  | Bütçe dağıtım yöntemi |
| `FinancYear` | datetime |  | Mali yılın başlangıcı |
| `FatherCode` | nvarchar | 15 | Üst hesap kodu |
| `FthrPrcnt` | numeric | 19,6 | Üst hesaptaki pay (%) |
| `DebLTotal` | numeric | 19,6 | Yıllık borç bütçesi (yerel para birimi) |
| `CredLTotal` | numeric | 19,6 | Yıllık alacak bütçesi (yerel para birimi) |
| `DebSTotal` | numeric | 19,6 | Yıllık borç bütçesi (sistem para birimi) |
| `CredSTotal` | numeric | 19,6 | Yıllık alacak bütçesi (sistem para birimi) |
| `DebRLTotal` | numeric | 19,6 | Gerçekleşen borç (yerel para birimi) |
| `CrdRLTotal` | numeric | 19,6 | Gerçekleşen alacak (yerel para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Instance` | [`OBGS`](#obgs) | `Instance` = `AbsId` |
| `AcctCode` | [`OACT`](#oact) | `AcctCode` = `AcctCode` |
| `BgdCode` | [`OBGD`](#obgd) | `BgdCode` = `BgdCode` |

## BGT1

Bütçenin aylara dağılımı

**Birincil anahtar:** `BudgId`, `Line_ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgId` | int |  | Bütçe kaydının iç numarası |
| `Line_ID` | int |  | Ay sırası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `DebLTotal` | numeric | 19,6 | Aylık borç bütçesi (yerel para birimi) |
| `CredLTotal` | numeric | 19,6 | Aylık alacak bütçesi (yerel para birimi) |
| `DebSTotal` | numeric | 19,6 | Aylık borç bütçesi (sistem para birimi) |
| `CredSTotal` | numeric | 19,6 | Aylık alacak bütçesi (sistem para birimi) |
| `DebRLTotal` | numeric | 19,6 | Gerçekleşen borç (yerel para birimi) |
| `CrdRLTotal` | numeric | 19,6 | Gerçekleşen alacak (yerel para birimi) |
| `MonthPrcnt` | numeric | 19,6 | Ayın payı (%) |
| `LineMemo` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BudgId` | [`OBGT`](#obgt) | `BudgId` = `AbsId` |
| `AcctCode` | [`OACT`](#oact) | `AcctCode` = `AcctCode` |

## BGT2

Bütçenin masraf merkezlerine dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgId` | int |  | Bütçe kaydının iç numarası |
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `DimCode` | smallint |  | Boyut numarası |
| `DebLTotal` | numeric | 19,6 | Borç bütçesi (yerel para birimi) |
| `CredLTotal` | numeric | 19,6 | Alacak bütçesi (yerel para birimi) |
| `DebSTotal` | numeric | 19,6 | Borç bütçesi (sistem para birimi) |
| `CredSTotal` | numeric | 19,6 | Alacak bütçesi (sistem para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BudgId` | [`OBGT`](#obgt) | `BudgId` = `AbsId` |
| `OcrCode` | [`OOCR`](#oocr) | `OcrCode` = `OcrCode` |

## BGT3

Masraf merkezi bütçesinin aylara dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgId` | int |  | Bütçe kaydının iç numarası |
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `DimCode` | smallint |  | Boyut numarası |
| `Line_ID` | int |  | Ay sırası |
| `DebLTotal` | numeric | 19,6 | Aylık borç bütçesi (yerel para birimi) |
| `CredLTotal` | numeric | 19,6 | Aylık alacak bütçesi (yerel para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BudgId` | [`OBGT`](#obgt) | `BudgId` = `AbsId` |
| `OcrCode` | [`OOCR`](#oocr) | `OcrCode` = `OcrCode` |

## OBGD

Bütçe dağıtım yöntemleri

**Birincil anahtar:** `BgdCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BgdCode` | int |  | Yöntem kodu |
| `BgdName` | nvarchar | 30 | Yöntem adı |
| `BgdTotal` | numeric | 19,6 | Toplam pay |
| `Month1` | numeric | 19,6 | 1. ayın payı |
| `Month2` | numeric | 19,6 | 2. ayın payı |
| `Month3` | numeric | 19,6 | 3. ayın payı |
| `Month4` | numeric | 19,6 | 4. ayın payı |
| `Month5` | numeric | 19,6 | 5. ayın payı |
| `Month6` | numeric | 19,6 | 6. ayın payı |
| `Month7` | numeric | 19,6 | 7. ayın payı |
| `Month8` | numeric | 19,6 | 8. ayın payı |
| `Month9` | numeric | 19,6 | 9. ayın payı |
| `Month10` | numeric | 19,6 | 10. ayın payı |
| `Month11` | numeric | 19,6 | 11. ayın payı |
| `Month12` | numeric | 19,6 | 12. ayın payı |

## OITR

İç mutabakat (kapatma) başlığı

> Hangi ödemenin hangi faturayı kapattığını gösteren kayıttır. Geçmiş bir tarihteki açık kalemler bu tablo ve `ITR1` ile hesaplanır.

**Birincil anahtar:** `ReconNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ReconNum` | int |  | Mutabakat numarası |
| `IsCard` | char | 1 | Muhatap mı, hesap mı (C: Muhatap, A: Ana hesap) |
| `ReconType` | nvarchar | 2 | Mutabakat türü (0: Elle, 1: Otomatik, 2: Yarı otomatik, 3: Ödeme, 4: Alacak dekontu, 5: Ters kayıt, 6: Sıfır değer, 7: İptal, 8: Poliçe/senet, 9: Yatırma, 10: Banka ekstresi) |
| `ReconDate` | datetime |  | Mutabakat tarihi |
| `Total` | numeric | 19,6 | Mutabakat toplamı |
| `ReconCurr` | nvarchar | 3 | Mutabakat para birimi |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `CancelAbs` | int |  | İptal eden veya edilen mutabakatın numarası |
| `IsSystem` | char | 1 | Sistem mi oluşturdu (Y: Evet, N: Hayır) |
| `InitObjTyp` | nvarchar | 20 | Mutabakatı başlatan belgenin nesne türü |
| `InitObjAbs` | int |  | Mutabakatı başlatan belgenin iç numarası |
| `ReconJEId` | int |  | Kur veya fark fişinin iç numarası |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ReconCurr` | [`OCRN`](#ocrn) | `ReconCurr` = `CurrCode` |
| `CancelAbs` | [`OITR`](#oitr) | `CancelAbs` = `ReconNum` |
| `ReconJEId` | [`OJDT`](#ojdt) | `ReconJEId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## ITR1

İç mutabakatın kapattığı satırlar

**Birincil anahtar:** `ReconNum`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ReconNum` | int |  | Mutabakat numarası |
| `LineSeq` | int |  | Satır sırası |
| `ShortName` | nvarchar | 15 | Muhatap veya hesap kodu |
| `Account` | nvarchar | 15 | Ana hesap (kontrol hesabı) |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `TransRowId` | int |  | Muhasebe fişinin satır numarası |
| `SrcObjTyp` | nvarchar | 20 | Kapatılan belgenin nesne türü |
| `SrcObjAbs` | int |  | Kapatılan belgenin iç numarası |
| `ReconSum` | numeric | 19,6 | Kapatılan tutar (yerel para birimi) |
| `ReconSumFC` | numeric | 19,6 | Kapatılan tutar (döviz) |
| `ReconSumSC` | numeric | 19,6 | Kapatılan tutar (sistem para birimi) |
| `IsCredit` | char | 1 | Satırın yönü (D: Borç, C: Alacak) |
| `CashDisSum` | numeric | 19,6 | Vade (erken ödeme) indirimi |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `InstID` | int |  | Taksit numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ReconNum` | [`OITR`](#oitr) | `ReconNum` = `ReconNum` |
| `ShortName` | [`OCRD`](02-is-ortaklari.md#ocrd) | `ShortName` = `CardCode` |
| `Account` | [`OACT`](#oact) | `Account` = `AcctCode` |
| `TransId` | [`JDT1`](#jdt1) | `TransId` = `TransId` |

## OMTH

Dış mutabakat geçmişi (banka eşleme)

**Birincil anahtar:** `MthAcctCod`, `IsInternal`, `MatchNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MthAcctCod` | nvarchar | 15 | Hesap veya muhatap kodu |
| `MatchNum` | int |  | Mutabakat numarası |
| `IsInternal` | char | 1 | İç mutabakat mı |
| `Totals` | numeric | 19,6 | Toplam tutar |
| `IsCard` | char | 1 | Muhatap mı, hesap mı |
| `MatchType` | nvarchar | 2 | Mutabakat türü |
| `MatchDate` | datetime |  | Mutabakat tarihi |
| `TransId` | int |  | Muhasebe fişinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransId` | [`OJDT`](#ojdt) | `TransId` = `TransId` |

## ORCR

Tekrarlayan muhasebe kayıtları

**Birincil anahtar:** `RcurCode`, `Instance`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RcurCode` | nvarchar | 8 | Tekrarlayan kayıt kodu |
| `Instance` | smallint |  | Örnek numarası (0: Şablon) * |
| `RcurDesc` | nvarchar | 50 | Açıklama |
| `Frequency` | char | 1 | Tekrar sıklığı |
| `Remind` | smallint |  | Tekrar günü |
| `LastPosted` | datetime |  | Son kayıt tarihi |
| `NextDeu` | datetime |  | Sonraki kayıt tarihi |
| `EntryCount` | smallint |  | Kaç kez kaydedildiği |
| `LimitDate` | datetime |  | Bitiş tarihi |
| `Volume` | numeric | 19,6 | Tutar |
| `VolCurr` | nvarchar | 3 | Para birimi |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `Memo` | nvarchar | 50 | Açıklama |
| `Ref1` | nvarchar | 100 | Referans 1 |
| `Ref2` | nvarchar | 100 | Referans 2 |

## RCR1

Tekrarlayan kaydın satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RcurCode` | nvarchar | 8 | Tekrarlayan kayıt kodu |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Hesap veya muhatap kodu |
| `AcctDesc` | nvarchar | 100 | Hesap adı |
| `Debit` | numeric | 19,6 | Borç |
| `Credit` | numeric | 19,6 | Alacak |
| `Currency` | nvarchar | 3 | Para birimi |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RcurCode` | [`ORCR`](#orcr) | `RcurCode` = `RcurCode` |
| `AcctCode` | [`OACT`](#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |

## OTRT

Kayıt şablonları

**Birincil anahtar:** `TrtCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TrtCode` | nvarchar | 8 | Şablon kodu |
| `Dscription` | nvarchar | 60 | Şablon açıklaması |
| `Memo` | nvarchar | 50 | Açıklama |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `AutoVat` | char | 1 | KDV otomatik mi hesaplansın (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransCode` | [`OTRC`](#otrc) | `TransCode` = `TrnsCode` |

## TRT1

Kayıt şablonunun satırları

**Birincil anahtar:** `TrtCode`, `Sequence` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TrtCode` | nvarchar | 8 | Şablon kodu |
| `Sequence` | int |  | Satır sırası |
| `AcctCode` | nvarchar | 15 | Hesap veya muhatap kodu |
| `Line_Descr` | nvarchar | 100 | Satır açıklaması |
| `Debit` | numeric | 19,6 | Borç yüzdesi veya payı |
| `Credit` | numeric | 19,6 | Alacak yüzdesi veya payı |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TrtCode` | [`OTRT`](#otrt) | `TrtCode` = `TrtCode` |
| `AcctCode` | [`OACT`](#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |

## OFRT

Mali tablo şablonları

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Şablonun iç numarası |
| `Name` | nvarchar | 100 | Şablon adı |
| `DocType` | char | 1 | Rapor türü (bilanço, gelir tablosu gibi) |
| `Title_1` | nvarchar | 100 | Başlık 1 |
| `Title_2` | nvarchar | 100 | Başlık 2 |

## OFRC

Mali tablo şablonunun satırları (kategoriler)

**Birincil anahtar:** `TemplateId`, `CatId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TemplateId` | int |  | Şablonun iç numarası |
| `CatId` | smallint |  | Kategori numarası |
| `Name` | nvarchar | 254 | Kategori adı |
| `FrgnName` | nvarchar | 254 | Yabancı dildeki ad |
| `Levels` | smallint |  | Seviye |
| `FatherNum` | smallint |  | Üst kategori |
| `HasSons` | char | 1 | Alt kategorisi var mı (Y: Evet, N: Hayır) |
| `VisOrder` | smallint |  | Görünüm sırası |
| `SubSum` | char | 1 | Ara toplam yazılsın mı |
| `SubName` | nvarchar | 100 | Ara toplam adı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TemplateId` | [`OFRT`](#ofrt) | `TemplateId` = `AbsId` |

## FRC1

Mali tablo kategorilerine bağlı hesaplar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TemplateId` | int |  | Şablonun iç numarası |
| `CatId` | smallint |  | Kategori numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `VisOrder` | smallint |  | Görünüm sırası |
| `CFWId` | int |  | Nakit akışı kalemi |
| `SlpCode` | int |  | Satış elemanı kodu |
| `CalcMethod` | nvarchar | 30 | Hesaplama yöntemi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TemplateId` | [`OFRT`](#ofrt) | `TemplateId` = `AbsId` |
| `CatId` | [`OFRC`](#ofrc) | `CatId` = `CatId` |
| `AcctCode` | [`OACT`](#oact) | `AcctCode` = `AcctCode` |
| `CFWId` | [`OCFW`](#ocfw) | `CFWId` = `CFWId` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |

## OCFW

Nakit akışı kalemleri

**Birincil anahtar:** `CFWId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CFWId` | int |  | Kalemin iç numarası |
| `CFWName` | nvarchar | 100 | Kalem adı |
| `LineNum` | nvarchar | 5 | Satır sırası |
| `Postable` | char | 1 | Kayıt yapılabilir mi (Y: Evet, N: Başlık) |
| `FatherNum` | int |  | Üst kalem |
| `Levels` | smallint |  | Seviye |

## OCFT

Nakit akışı hareketleri

**Birincil anahtar:** `CFTId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CFTId` | int |  | Hareketin iç numarası |
| `CFWId` | int |  | Nakit akışı kalemi |
| `JDTId` | int |  | Muhasebe fişinin iç numarası |
| `JDTLineId` | int |  | Muhasebe fişinin satır numarası |
| `Account` | nvarchar | 15 | Ana hesap kodu |
| `Debit` | numeric | 19,6 | Borç (yerel para birimi) |
| `Credit` | numeric | 19,6 | Alacak (yerel para birimi) |
| `FCDebit` | numeric | 19,6 | Borç (döviz) |
| `FCCredit` | numeric | 19,6 | Alacak (döviz) |
| `FCCurrency` | nvarchar | 3 | Döviz cinsi |
| `SysDebit` | numeric | 19,6 | Borç (sistem para birimi) |
| `SysCredit` | numeric | 19,6 | Alacak (sistem para birimi) |
| `TransType` | nvarchar | 20 | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `BaseRef` | nvarchar | 11 | Kaynak belgenin numarası |
| `PostDate` | datetime |  | Kayıt tarihi |
| `ValueDate` | datetime |  | Valör tarihi |
| `Status` | char | 1 | Durum |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CFWId` | [`OCFW`](#ocfw) | `CFWId` = `CFWId` |
| `JDTId` | [`OJDT`](#ojdt) | `JDTId` = `TransId` |
| `Account` | [`OACT`](#oact) | `Account` = `AcctCode` |

## OASG

Hesap bölümü tanımları (bölümlü hesap planı)

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | smallint |  | Bölüm numarası |
| `Name` | nvarchar | 100 | Bölüm adı |
| `Size` | smallint |  | Karakter sayısı |
| `Type` | char | 1 | Bölüm türü |

## OASC

Hesap bölümlerinin değerleri

**Birincil anahtar:** `SegmentId`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SegmentId` | smallint |  | Bölüm numarası |
| `Code` | nvarchar | 20 | Değer kodu |
| `Name` | nvarchar | 100 | Değer adı |
| `ShortName` | nvarchar | 10 | Kısa ad |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SegmentId` | [`OASG`](#oasg) | `SegmentId` = `AbsId` |

## OGAR

Gelişmiş hesap belirleme kuralları

> Kalem, kalem grubu, depo veya muhatap grubuna göre stok kayıtlarının hangi hesaba gideceğini belirler.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PeriodCat` | nvarchar | 10 | Dönem kategorisi |
| `Year` | smallint |  | Mali yıl |
| `RuleCode` | nvarchar | 20 | Kural kodu |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BPGrpCod` | smallint |  | Muhatap grubu numarası |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `ShipCountr` | nvarchar | 3 | Teslimat ülkesi |
| `ShipState` | nvarchar | 3 | Teslimat ili veya eyaleti |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `DfltIncom` | nvarchar | 15 | Gelir hesabı |
| `DfltExpn` | nvarchar | 15 | Gider hesabı |
| `StockAct` | nvarchar | 15 | Stok hesabı |
| `COGM_Act` | nvarchar | 15 | Satılan malın maliyeti hesabı |
| `AlocCstAct` | nvarchar | 15 | Dağıtım (ara) hesabı |
| `PricDifAct` | nvarchar | 15 | Fiyat farkı hesabı |
| `RturnngAct` | nvarchar | 15 | Satış iade hesabı |
| `WipAcct` | nvarchar | 15 | Yarı mamul hesabı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `ItmsGrpCod` | [`OITB`](05-stok.md#oitb) | `ItmsGrpCod` = `ItmsGrpCod` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `DfltIncom` | [`OACT`](#oact) | `DfltIncom` = `AcctCode` |
| `StockAct` | [`OACT`](#oact) | `StockAct` = `AcctCode` |

## OIDX

Endeksler (enflasyon düzeltmesi için)

**Birincil anahtar:** `IdexCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdexCode` | nvarchar | 3 | Endeks kodu |
| `IndexName` | nvarchar | 50 | Endeks adı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OCBI

Merkez bankası göstergeleri

**Birincil anahtar:** `Indicator`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Indicator` | nvarchar | 15 | Gösterge kodu |
| `Dsc` | nvarchar | 50 | Açıklama |

## CCPD

Dönem sonu kapanışının kayıtları: kâr/zarar hesaplarının devri

> Yıl sonunda gelir ve gider hesaplarını kapatan işlemin satırlarıdır. Oluşan fiş `OJDT` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PerAbs` | int |  | Kapatılan dönemin iç numarası |
| `Line_ID` | int |  | Satır numarası |
| `ToPerAbs` | int |  | Aktarılan dönemin iç numarası |
| `ProfitAct` | nvarchar | 15 | Kâr/zarar kapanış hesabı |
| `CtrlAct` | nvarchar | 15 | Kontrol hesabı |
| `PL_ACCOUNT` | char | 1 | Kâr/zarar hesabı |
| `ActKeyLine` | nvarchar | 15 | Kapatılan hesap |
| `LocBalLine` | numeric | 19,6 | Kapatılan bakiye (yerel para birimi) |
| `FcBalLine` | numeric | 19,6 | Kapatılan bakiye (hesabın para birimi) |
| `SysBalLine` | numeric | 19,6 | Kapatılan bakiye (sistem para birimi) |
| `MarkLine` | char | 1 | Satır seçili mi |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `Memo` | nvarchar | 50 | Açıklama |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PerAbs` | [`OFPR`](#ofpr) | `PerAbs` = `AbsEntry` |
| `ToPerAbs` | [`OFPR`](#ofpr) | `ToPerAbs` = `AbsEntry` |
| `ProfitAct` | [`OACT`](#oact) | `ProfitAct` = `AcctCode` |
| `ActKeyLine` | [`OACT`](#oact) | `ActKeyLine` = `AcctCode` |

## ORTM

Kur farkı değerlemesi: hesap ve muhatap bazında sonuç

> Kur farkı işleminin hesapladığı farklar buradadır. Fiş bazında ayrıntı `RTM1` tablosundadır.

**Birincil anahtar:** `LineNum`, `IsSysCurr`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineNum` | int |  | Değerleme kaydının numarası |
| `IsSysCurr` | char | 1 | Sistem para birimi değerlemesi mi |
| `Rtmdate` | datetime |  | Değerleme tarihi |
| `AcctCode` | nvarchar | 15 | Ana hesap veya muhatap kodu |
| `IsCard` | char | 1 | Muhatap mı (C: Muhatap, A: Ana hesap) * |
| `ActCurrncy` | nvarchar | 3 | Değerlenen belgelerin para birimi |
| `ActRate` | numeric | 19,6 | Değerleme kuru |
| `RevalRate` | numeric | 19,6 | Yeniden değerleme kuru |
| `Balance` | numeric | 19,6 | Bakiye (yerel para birimi) |
| `FrnBlnc` | numeric | 19,6 | Bakiye (döviz) |
| `CntBlnc` | numeric | 19,6 | Kurla çevrilmiş bakiye |
| `Delta` | numeric | 19,6 | Kur farkı (yerel para birimi) |
| `TransNum` | int |  | Oluşan fişin iç numarası |
| `StornoDate` | datetime |  | Ters kayıt tarihi |
| `Valid` | char | 1 | Onaylandı mı |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransNum` | [`OJDT`](#ojdt) | `TransNum` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## RTM1

Kur farkı değerlemesinin fiş satırı ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineNum` | int |  | Değerleme kaydının numarası |
| `TransId` | int |  | Değerlenen fişin iç numarası |
| `JdtLine` | int |  | Değerlenen fiş satırı |
| `IsSysCurr` | char | 1 | Sistem para birimi değerlemesi mi |
| `AcctCode` | nvarchar | 15 | Ana hesap veya muhatap kodu |
| `JdtAcctCod` | nvarchar | 15 | Fiş satırındaki ana hesap |
| `FCCurrency` | nvarchar | 3 | Döviz cinsi |
| `Balance` | numeric | 19,6 | Bakiye (yerel para birimi) |
| `FrnBlnc` | numeric | 19,6 | Bakiye (döviz) |
| `RevalRate` | numeric | 19,6 | Yeniden değerleme kuru |
| `Delta` | numeric | 19,6 | Kur farkı (yerel para birimi) |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BaseRef` | nvarchar | 11 | İşlemi oluşturan belgenin numarası |
| `Valid` | char | 1 | Onaylandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `LineNum` | [`ORTM`](#ortm) | `LineNum` = `LineNum` |
| `TransId` | [`OJDT`](#ojdt) | `TransId` = `TransId` |
| `JdtAcctCod` | [`OACT`](#oact) | `JdtAcctCod` = `AcctCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ORTS

Rapor için tutulan enflasyon endeksi ve döviz kurları

**Birincil anahtar:** `RateDate`, `Currency` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RateDate` | datetime |  | Kur veya endeks tarihi |
| `Currency` | nvarchar | 3 | Para birimi |
| `Rate` | numeric | 19,6 | Kur veya endeks değeri |
| `ReportType` | char | 1 | Hangi rapor için olduğu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency` | [`OCRN`](#ocrn) | `Currency` = `CurrCode` |

## OMDR

Elle dağıtım kuralı: belge satırında tek seferlik masraf merkezi dağılımı

> Kalıcı kurallar `OOCR` tablosundadır. Belge girerken elle yapılan dağılım buraya yazılır ve satırdaki `OcrCode` bu kodu taşıyabilir.

**Birincil anahtar:** `OcrCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `OcrName` | nvarchar | 30 | Dağıtım kuralı adı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `Direct` | char | 1 | Tek masraf merkezine mi yazılıyor |
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `IsFixedAmt` | char | 1 | Sabit tutarla mı dağıtılıyor |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DimCode` | [`ODIM`](#odim) | `DimCode` = `DimCode` |

## MDR1

Elle dağıtım kuralının masraf merkezleri

**Birincil anahtar:** `OcrCode`, `PrcCode`, `ValidFrom` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `PrcCode` | nvarchar | 8 | Masraf merkezi kodu |
| `PrcAmount` | numeric | 19,6 | Masraf merkezinin payı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OcrCode` | [`OMDR`](#omdr) | `OcrCode` = `OcrCode` |
| `PrcCode` | [`OPRC`](#oprc) | `PrcCode` = `PrcCode` |

## OCEM

Maliyet unsurları

**Birincil anahtar:** `CemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CemCode` | nvarchar | 20 | Maliyet unsuru kodu |
| `CemDescr` | nvarchar | 50 | Açıklama |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## OACG

Ana hesap kategorileri (rapor sınıfları)

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Kategori numarası |
| `Name` | nvarchar | 40 | Kategori adı |
| `Source` | char | 1 | Kategorinin ait olduğu rapor (C: Mizan, O: Diğer gibi) * |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OACR

Tahakkuk türleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Tahakkuk türü kodu |
| `Name` | nvarchar | 30 | Tahakkuk türü adı |
| `PostingAct` | nvarchar | 15 | Kayıt hesabı |
| `CalcAcct` | nvarchar | 15 | Hesaplama hesabı |
| `InterimAct` | nvarchar | 15 | Ara hesap |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PostingAct` | [`OACT`](#oact) | `PostingAct` = `AcctCode` |
| `CalcAcct` | [`OACT`](#oact) | `CalcAcct` = `AcctCode` |
| `InterimAct` | [`OACT`](#oact) | `InterimAct` = `AcctCode` |

## OJET

Muhasebe fişi belge türleri

**Birincil anahtar:** `JEType` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JEType` | nvarchar | 60 | Fiş türü |
| `ShortName` | nvarchar | 254 | Kısa ad |
| `DocTypDesc` | nvarchar | 254 | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OTTR

Fiş açıklama şablonları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Descr` | nvarchar | 254 | Şablon açıklaması |

## CPA1

Mali yılın yarı mamul hesap eşleştirmesi

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Mali yıl tanımının iç numarası |
| `LineNum` | int |  | Satır numarası |
| `AcctFrom` | nvarchar | 15 | Kaynak hesap |
| `AcctTo` | nvarchar | 15 | Toplanacak hesap |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OACP`](#oacp) | `AbsEntry` = `AbsEntry` |
| `AcctFrom` | [`OACT`](#oact) | `AcctFrom` = `AcctCode` |
| `AcctTo` | [`OACT`](#oact) | `AcctTo` = `AcctCode` |

## OCFL

Nakit akışına elle eklenen beklenen giriş ve çıkışlar

> Nakit akış raporunda belge dışı beklentiler (kira, maaş gibi) için kullanılır.

**Birincil anahtar:** `Code` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Kayıt kodu |
| `DateID` | datetime |  | Beklenen tarih |
| `Dscription` | nvarchar | 50 | Açıklama |
| `Credit` | numeric | 19,6 | Giriş tutarı |
| `CredCur` | nvarchar | 3 | Giriş para birimi |
| `Debit` | numeric | 19,6 | Çıkış tutarı |
| `DebCur` | nvarchar | 3 | Çıkış para birimi |
| `Frequency` | char | 1 | Yinelenme sıklığı |
| `Remind` | smallint |  | Alt sıklık |
| `EndDate` | datetime |  | Son yinelenme tarihi |
| `Project` | nvarchar | 20 | Proje kodu |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `UserId` | smallint |  | Kaydı açan kullanıcı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Project` | [`OPRJ`](#oprj) | `Project` = `PrjCode` |
| `OcrCode` | [`OOCR`](#oocr) | `OcrCode` = `OcrCode` |
| `UserId` | [`OUSR`](17-yonetim.md#ousr) | `UserId` = `USERID` |

## OCFH

Kaydedilmiş nakit akış tabloları

**Birincil anahtar:** `CFHId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CFHId` | int |  | Kayıt numarası |
| `CFHName` | nvarchar | 100 | Kayıt adı |
| `UserName` | nvarchar | 30 | Kaydeden kullanıcı |
| `CreateDate` | datetime |  | Kayıt tarihi |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |

## CFH1

Kaydedilmiş nakit akış tablosunun satırları

**Birincil anahtar:** `CFHId`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CFHId` | int |  | Kayıt numarası |
| `LineId` | int |  | Satır numarası |
| `DispItem` | nvarchar | 100 | Satır başlığı |
| `Levels` | smallint |  | Düzey |
| `LineNum` | nvarchar | 5 | Nakit akış kaleminin numarası |
| `Amount` | numeric | 19,6 | Tutar |
| `Formula` | char | 1 | Formül satırı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CFHId` | [`OCFH`](#ocfh) | `CFHId` = `CFHId` |

## OGPA

Brüt kâr düzeltme işlemleri

> Geriye dönük maliyet değişince brüt kârı ve üretim maliyetini yeniden hesaplayan sihirbazın çalıştırmalarıdır.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Name` | nvarchar | 100 | Çalıştırma adı |
| `WizType` | char | 1 | Sihirbaz türü |
| `Status` | char | 1 | Durum |
| `nGPAdj` | int |  | Yeniden hesaplanan brüt kâr sayısı |
| `nPCAdj` | int |  | Yeniden hesaplanan ürün maliyeti sayısı |
| `nGPFail` | int |  | Hesaplanamayan brüt kâr sayısı |
| `nPCFail` | int |  | Hesaplanamayan ürün maliyeti sayısı |
| `nJECreate` | int |  | Oluşan fiş sayısı |
| `nMRVCreate` | int |  | Oluşan stok değerleme belgesi sayısı |
| `Remarks` | nvarchar | 254 | Açıklama |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

## GPA1

Brüt kâr düzeltmesindeki belge satırları

**Birincil anahtar:** `AbsEntry`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Çalıştırmanın iç numarası |
| `LineId` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `DocType` | nvarchar | 20 | Belgenin nesne türü |
| `DocNum` | int |  | Belge numarası |
| `DocAbs` | int |  | Belgenin iç numarası |
| `DocLineNum` | int |  | Belgenin satır numarası |
| `PostDate` | datetime |  | Kayıt tarihi |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `CogsAcct` | nvarchar | 15 | Satılan malın maliyet hesabı |
| `CogsAmnt` | numeric | 19,6 | Belgedeki maliyet |
| `SalesAmnt` | numeric | 19,6 | Satış tutarı |
| `GrssProfit` | numeric | 19,6 | Belgedeki brüt kâr |
| `COGSByCC` | numeric | 19,6 | Güncel maliyetle satılan malın maliyeti |
| `GPByCC` | numeric | 19,6 | Güncel maliyetle brüt kâr |
| `DeltaGP` | numeric | 19,6 | Brüt kâr farkı |
| `Selected` | char | 1 | Satır seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OGPA`](#ogpa) | `AbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `CogsAcct` | [`OACT`](#oact) | `CogsAcct` = `AcctCode` |

## BTF2

Fiş yığınındaki fişlerin stopaj satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Yığındaki fişin numarası |
| `LineNum` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](#oact) | `Account` = `AcctCode` |
