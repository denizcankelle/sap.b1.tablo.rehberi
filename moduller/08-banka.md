# Banka, Kasa, Çek ve Senet Modülü

[← Ana sayfa](../README.md) · 71 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ORCT`](#orct) | Tahsilat (gelen ödeme) başlığı | 193 |
| [`RCT1`](#rct1) | Tahsilatın çekleri | 17 |
| [`RCT2`](#rct2) | Tahsilatın kapattığı belgeler | 17 |
| [`RCT3`](#rct3) | Tahsilatın kredi kartı ödemeleri | 15 |
| [`RCT4`](#rct4) | Hesaba yapılan tahsilatın satırları | 15 |
| [`RCT6`](#rct6) | Tahsilatın stopaj satırları | 9 |
| [`OVPM`](#ovpm) | Ödeme (giden ödeme) başlığı | 193 |
| [`VPM1`](#vpm1) | Ödemede verilen çekler | 13 |
| [`VPM2`](#vpm2) | Ödemenin kapattığı belgeler | 14 |
| [`VPM3`](#vpm3) | Ödemenin kredi kartı satırları | 9 |
| [`VPM4`](#vpm4) | Hesaba yapılan ödemenin satırları | 14 |
| [`VPM6`](#vpm6) | Ödemenin stopaj satırları | 7 |
| [`OPDF`](#opdf) | Kaydedilmemiş ödeme taslakları | 17 |
| [`PDF1`](#pdf1) | Ödeme taslağının çekleri | 7 |
| [`PDF2`](#pdf2) | Ödeme taslağının kapatacağı belgeler | 6 |
| [`PDF4`](#pdf4) | Ödeme taslağının hesap satırları | 8 |
| [`OCHH`](#ochh) | Alınan çeklerin kartı (çek portföyü) | 25 |
| [`OCHO`](#ocho) | Verilen çekler (ödeme çekleri) | 24 |
| [`CHO1`](#cho1) | Verilen çekin açıklama satırları | 8 |
| [`OBOE`](#oboe) | Senetler ve poliçeler (alınan ve verilen) | 23 |
| [`OBOT`](#obot) | Senet durum değişikliği işlemleri | 8 |
| [`BOT1`](#bot1) | Durumu değiştirilen senetler | 8 |
| [`ODPS`](#odps) | Yatırma işlemleri: çek, nakit, kredi kartı veya senedin bankaya verilmesi | 28 |
| [`DPS1`](#dps1) | Yatırma belgesindeki çekler | 3 |
| [`ODPT`](#odpt) | Vadeli çek yatırma işlemleri | 6 |
| [`OBNK`](#obnk) | Banka ekstresi satırları | 25 |
| [`OBNH`](#obnh) | Banka ekstresi başlıkları | 10 |
| [`BNK1`](#bnk1) | Ekstre satırının eşleştiği belgeler | 7 |
| [`ODSC`](#odsc) | Banka tanımları | 11 |
| [`DSC1`](#dsc1) | Şirketin banka hesapları | 19 |
| [`OCRC`](#ocrc) | Kredi kartı türleri | 7 |
| [`OCRP`](#ocrp) | Kredi kartı ödeme yöntemleri | 9 |
| [`OCRH`](#ocrh) | Kredi kartı slipleri | 17 |
| [`OCRV`](#ocrv) | Kredi kartı sliplerinin taksitleri | 13 |
| [`OCDT`](#ocdt) | Kredi kartı ödeme vadeleri | 4 |
| [`OPYM`](#opym) | Ödeme yöntemleri (toplu ödeme için) | 12 |
| [`PYM1`](#pym1) | Ödeme yönteminin para birimi kısıtları | 4 |
| [`OPYD`](#opyd) | Ödeme koşusu varsayılanları | 7 |
| [`OPWZ`](#opwz) | Ödeme sihirbazı çalıştırmaları | 15 |
| [`PWZ1`](#pwz1) | Ödeme sihirbazında seçilen muhataplar | 5 |
| [`PWZ3`](#pwz3) | Ödeme sihirbazının önerdiği belgeler | 19 |
| [`PWZ4`](#pwz4) | Ödeme sihirbazının oluşturduğu ödemeler | 10 |
| [`OPEX`](#opex) | Ödeme dosyasına aktarılan ödemeler | 15 |
| [`OBTC`](#obtc) | Banka işlem kodları (iç kodlar) | 5 |
| [`BNK2`](#bnk2) | Ekstre satırı için önerilen eşleşmeler | 15 |
| [`OMTC`](#omtc) | Ekstre eşleştirme ölçütleri | 7 |
| [`BTC1`](#btc1) | Banka işlem kodunun hesapları | 6 |
| [`OBOC`](#oboc) | Bankanın kendi işlem kodlarının grupları | 3 |
| [`BOC1`](#boc1) | Bankanın işlem kodu ile programdaki kodun eşleşmesi | 5 |
| [`OSVR`](#osvr) | Kaydedilmiş elle banka mutabakatları | 5 |
| [`SVR1`](#svr1) | Kaydedilmiş mutabakatın fiş satırları | 3 |
| [`OCHD`](#ochd) | Ödeme çeki taslakları | 18 |
| [`CHD1`](#chd1) | Ödeme çeki taslağının satırları | 7 |
| [`CHO2`](#cho2) | Ödeme çeklerinin yazdırılma geçmişi | 5 |
| [`BOE1`](#boe1) | Senedin satırları | 7 |
| [`ODTY`](#odty) | Senet belge türleri | 3 |
| [`OIST`](#oist) | Senet talimatları | 4 |
| [`OPTF`](#optf) | Senet portföyleri | 5 |
| [`OBST`](#obst) | Senet damga vergisi dilimleri | 3 |
| [`OBCA`](#obca) | Banka masrafının kime ait olduğunu gösteren kodlar | 2 |
| [`OPWB`](#opwb) | Ödeme sihirbazında kullanılan şirket banka hesapları | 10 |
| [`PWZ2`](#pwz2) | Ödeme sihirbazında seçilen ödeme yöntemleri | 13 |
| [`PWZ5`](#pwz5) | Ödeme sihirbazının ödenemeyen belgeleri ve hata nedenleri | 13 |
| [`PWZ6`](#pwz6) | Ödeme sihirbazının seçim ölçütleri | 11 |
| [`PWZ7`](#pwz7) | Ödeme sihirbazında seçilen şubeler | 2 |
| [`PYD1`](#pyd1) | Ödeme koşusunda izin verilen ödeme yöntemleri | 2 |
| [`PEX1`](#pex1) | Ödeme dosyasına aktarılan belge satırları | 16 |
| [`PDF3`](#pdf3) | Ödeme taslağının kredi kartı satırları | 12 |
| [`RCT7`](#rct7) | Tahsilatın kapattığı belgelerdeki vergi payı | 8 |
| [`VPM7`](#vpm7) | Ödemenin kapattığı belgelerdeki vergi payı | 8 |
| [`PDF7`](#pdf7) | Ödeme taslağının kapattığı belgelerdeki vergi payı | 8 |

## ORCT

Tahsilat (gelen ödeme) başlığı

> Bir tahsilatta nakit, havale, çek ve kredi kartı birlikte olabilir. Tutarlar `CashSum`, `TrsfrSum`, `CheckSum` ve `CreditSum` alanlarına ayrılır.

> Alt tablolardaki `DocNum` alanı, ekrandaki numara değil başlığın `DocEntry` değeridir.

> İptal alanının adı bu tabloda `Canceled`, faturada `CANCELED` yazılır. HANA'da çift tırnak içinde büyük-küçük harf ayrımı vardır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Karşı taraf türü (C: Müşteri, S: Satıcı, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `Address` | nvarchar | 254 | Adres |
| `CashAcct` | nvarchar | 15 | Kasa hesabı |
| `CashSum` | numeric | 19,6 | Nakit tutar |
| `CashSumFC` | numeric | 19,6 | Nakit tutar (döviz) |
| `TrsfrAcct` | nvarchar | 15 | Havale hesabı |
| `TrsfrSum` | numeric | 19,6 | Havale tutarı |
| `TrsfrSumFC` | numeric | 19,6 | Havale tutarı (döviz) |
| `TrsfrDate` | datetime |  | Havale tarihi |
| `TrsfrRef` | nvarchar | 27 | Havale referansı |
| `CheckAcct` | nvarchar | 15 | Çek hesabı |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `CheckSumFC` | numeric | 19,6 | Çek tutarı (döviz) |
| `CreditSum` | numeric | 19,6 | Kredi kartı tutarı |
| `CredSumFC` | numeric | 19,6 | Kredi kartı tutarı (döviz) |
| `BoeAcc` | nvarchar | 15 | Senet hesabı |
| `BoeNum` | int |  | Senet numarası |
| `BoeSum` | numeric | 19,6 | Senet tutarı |
| `BoeAbs` | int |  | Senedin iç numarası |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Ödeme toplamı (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Ödeme toplamı (döviz) |
| `DocTotalSy` | numeric | 19,6 | Ödeme toplamı (sistem para birimi) |
| `NoDocSum` | numeric | 19,6 | Hesaba (belgeye bağlanmadan) yatan tutar |
| `NoDocSumFC` | numeric | 19,6 | Hesaba yatan tutar (döviz) |
| `OpenBal` | numeric | 19,6 | Kapanmamış tutar |
| `PayNoDoc` | char | 1 | Hesaba ödeme mi (Y: Evet, N: Hayır) |
| `CounterRef` | nvarchar | 8 | Karşı taraf referansı |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 8 | Referans 2 |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `Handwrtten` | char | 1 | Elle numara verildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `DdctPrcnt` | numeric | 19,6 | Stopaj kesintisi oranı (%) |
| `DdctSum` | numeric | 19,6 | Kesinti toplamı |
| `DdctSumFC` | numeric | 19,6 | Kesinti toplamı (döviz) |
| `DiffCurr` | char | 1 | Yerel para biriminde mi girildi |
| `SysRate` | numeric | 19,6 | Sistem para birimi kuru |
| `DocTime` | smallint |  | Kayıt saati (SSDD biçiminde sayı) |
| `ShowAtCard` | char | 1 | Muhatap referansı gösterilsin mi |
| `SpiltTrans` | char | 1 | Muhasebe fişi bölünsün mü |
| `CreateTran` | char | 1 | Muhasebe fişi oluşturulsun mu |
| `Flags` | int |  | Belge işaretleri (teknik) |
| `DdctSumSy` | numeric | 19,6 | Kesinti toplamı (sistem para birimi) |
| `CashSumSy` | numeric | 19,6 | Nakit tutarı (sistem para birimi) |
| `CredSumSy` | numeric | 19,6 | Kredi kartı tutarı (sistem para birimi) |
| `CheckSumSy` | numeric | 19,6 | Çek tutarı (sistem para birimi) |
| `TrsfrSumSy` | numeric | 19,6 | Havale tutarı (sistem para birimi) |
| `NoDocSumSy` | numeric | 19,6 | Belgeye bağlanmayan tutar (sistem para birimi) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `StornoRate` | numeric | 19,6 | İptal kuru |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `ApplyVAT` | char | 1 | Vergi uygulansın mı |
| `confirmed` | char | 1 | Onaylandı mı |
| `ShowJDT` | char | 1 | Muhasebe fişleri gösterilsin mi |
| `BankCode` | nvarchar | 30 | Ödeme yapılacak banka kodu |
| `BankAcct` | nvarchar | 50 | Havalenin banka hesabı |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFC` | numeric | 19,6 | KDV tutarı (döviz) |
| `VatSumSy` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `Dcount` | numeric | 19,6 | İndirim (%) |
| `DcntSum` | numeric | 19,6 | İndirim tutarı |
| `DcntSumFC` | numeric | 19,6 | İndirim tutarı (döviz) |
| `DcntSumSy` | numeric | 19,6 | İndirim tutarı (sistem para birimi) |
| `SpltCredLn` | char | 1 | Satıcı alacak satırı bölünsün mü |
| `PaymentRef` | nvarchar | 27 | Ödeme referans numarası |
| `Submitted` | char | 1 | Gönderildi mi |
| `Status` | char | 1 | Durum |
| `PayMth` | nvarchar | 15 | Ödeme yöntemi |
| `BankCountr` | nvarchar | 3 | Bankanın ülkesi |
| `FreightSum` | numeric | 19,6 | Ek masraf tutarı |
| `FreigtFC` | numeric | 19,6 | Ek masraf tutarı (döviz) |
| `FreigtSC` | numeric | 19,6 | Ek masraf tutarı (sistem para birimi) |
| `BoeSumFc` | numeric | 19,6 | Senet tutarı (döviz) |
| `BoeSumSc` | numeric | 19,6 | Senet tutarı (sistem para birimi) |
| `BoeAgent` | nvarchar | 32 | Senet aracısı |
| `BoeStatus` | char | 1 | Senet durumu (G: Oluşturuldu, S: Gönderildi, D: Yatırıldı, P: Ödendi, C: İptal, L: Kapalı, F: Başarısız, V: Satıcıya verildi) |
| `WtCode` | nvarchar | 4 | Stopaj kodu |
| `WtSum` | numeric | 19,6 | Stopaj tutarı |
| `WtSumFrgn` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WtSumSys` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `WtAccount` | nvarchar | 15 | Stopaj hesabı |
| `WtBaseAmnt` | numeric | 19,6 | Stopaja giren matrah |
| `Proforma` | char | 1 | Proforma mı |
| `BpAct` | nvarchar | 15 | Muhatabın kontrol hesabı |
| `BcgSum` | numeric | 19,6 | Banka masrafı tutarı |
| `BcgSumFC` | numeric | 19,6 | Banka masrafı tutarı (döviz) |
| `BcgSumSy` | numeric | 19,6 | Banka masrafı tutarı (sistem para birimi) |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `PaPriority` | char | 1 | Ödeme önceliği |
| `PayToCode` | nvarchar | 50 | Ödeme adresi kodu |
| `IsPaytoBnk` | char | 1 | Bankaya mı ödenecek |
| `PBnkCnt` | nvarchar | 3 | Ödeme yapılan bankanın ülkesi |
| `PBnkCode` | nvarchar | 30 | Ödeme yapılan banka kodu |
| `PBnkAccnt` | nvarchar | 50 | Ödeme yapılan banka hesabı |
| `PBnkBranch` | nvarchar | 50 | Ödeme yapılan banka şubesi |
| `WizDunBlck` | char | 1 | Sihirbazda ihtar blokajı |
| `WtBaseSum` | numeric | 19,6 | Stopaj matrahı toplamı |
| `WtBaseSumF` | numeric | 19,6 | Stopaj matrahı toplamı (döviz) |
| `WtBaseSumS` | numeric | 19,6 | Stopaj matrahı toplamı (sistem para birimi) |
| `UndOvDiff` | numeric | 19,6 | Eksik veya fazla ödeme farkı |
| `UndOvDiffS` | numeric | 19,6 | Eksik veya fazla ödeme farkı (sistem para birimi) |
| `BankActKey` | int |  | Banka hesabının iç numarası |
| `VersionNum` | nvarchar | 11 | Kaydı oluşturan program sürümü |
| `VatDate` | datetime |  | KDV tarihi |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `PaymType` | char | 1 | Ödeme türü |
| `TfrRealAmt` | numeric | 19,6 | Havalenin gerçek tutarı |
| `CancelDate` | datetime |  | İptal tarihi |
| `OpenBalFc` | numeric | 19,6 | Açık tutar (döviz) |
| `OpenBalSc` | numeric | 19,6 | Açık tutar (sistem para birimi) |
| `BcgTaxSum` | numeric | 19,6 | Banka masrafının vergisi |
| `BcgTaxSumF` | numeric | 19,6 | Banka masrafının vergisi (döviz) |
| `BcgTaxSumS` | numeric | 19,6 | Banka masrafının vergisi (sistem para birimi) |
| `TpwID` | int |  | Vergi ödeme sihirbazı numarası |
| `ChallanNo` | nvarchar | 32 | Vergi ödeme makbuzu numarası (Hindistan) |
| `ChallanBak` | nvarchar | 60 | Vergi ödeme makbuzunun bankası (Hindistan) |
| `ChallanDat` | datetime |  | Vergi ödeme makbuzunun tarihi (Hindistan) |
| `WddStatus` | char | 1 | Onay süreci durumu (-: Onaysız, W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `BcgVatGrp` | nvarchar | 8 | Banka masrafının KDV grubu |
| `BcgVatPcnt` | numeric | 19,6 | Banka masrafının KDV oranı (%) |
| `SeqCode` | smallint |  | Mali sıra kodu (Brezilya) |
| `Serial` | int |  | Mali seri numarası (Brezilya) |
| `SeriesStr` | nvarchar | 3 | Mali seri metni (Brezilya) |
| `SubStr` | nvarchar | 3 | Mali alt seri metni (Brezilya) |
| `BSRCode` | nvarchar | 25 | Banka şube kodu BSR (Hindistan) |
| `LocCode` | int |  | Yer kodu |
| `WTOnhldPst` | numeric | 19,6 | Bekletilen stopaj kaydedildi mi |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `BuildDesc` | nvarchar | 50 | Kaydı oluşturan program derlemesi |
| `ResidenNum` | char | 1 | Mukim numarası |
| `OperatCode` | char | 1 | İşlem kodu |
| `UndOvDiffF` | numeric | 19,6 | Eksik veya fazla ödeme farkı (döviz) |
| `MIEntry` | int |  | Ödemenin girdiği aylık fatura |
| `FreeText1` | nvarchar | 100 | Serbest metin 1 |
| `FreeText2` | nvarchar | 100 | Serbest metin 2 |
| `FreeText3` | nvarchar | 100 | Serbest metin 3 |
| `ShowDocNo` | char | 1 | Belge numarası gösterilsin mi |
| `TDSInterst` | numeric | 19,6 | Stopaj faizi (Hindistan) |
| `TDSCharges` | numeric | 19,6 | Stopajın diğer masrafları (Hindistan) |
| `CUP` | int |  | Proje tekil kodu (İtalya) |
| `CIG` | int |  | İhale sözleşme kodu (İtalya) |
| `MIType` | nvarchar | 20 | Ödemenin girdiği aylık faturanın türü |
| `SupplCode` | nvarchar | 254 | Ek kod |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `BPLCentPmt` | char | 1 | Ödeme merkezî şubeden mi |
| `DraftKey` | int |  | Ödeme taslağının iç numarası |
| `TDSFee` | numeric | 19,6 | Stopaj ücreti (Hindistan) |
| `MinHeadCL` | int |  | Vergi ödeme makbuzu alt başlığı (Hindistan) |
| `SEPADate` | datetime |  | İstenen SEPA ödeme tarihi |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `TDSType` | char | 1 | Stopaj türü (Hindistan) |
| `DrNo` | nvarchar | 32 | Dr. numarası |
| `PmntWTCert` | char | 1 | Yalnızca stopaj belgesiyle mi ödendi |
| `EnPBnkAcct` | ntext |  | Ödeme yapılan banka hesabının şifreli hâli |
| `EncryptIV` | nvarchar | 100 | Şifreleme başlangıç değeri (teknik) |
| `DPPStatus` | char | 1 | Kişisel veri koruma durumu (N: Yok, D: Silindi) |
| `PriceMode` | char |  | Fiyat türü (net veya brüt) |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `Attachment` | ntext |  | Ek dosya yolu |
| `EnblDpmTax` | char |  | Avans vergisi etkin mi |
| `SignMsg` | ntext |  | Dijital imza girdi metni |
| `SignDigest` | ntext |  | Dijital imza özeti |
| `CertifNum` | nvarchar |  | İmza sertifikası numarası |
| `KeyVersion` | int |  | İmza anahtarının sürümü |
| `QRCodeSPGn` | ntext |  | Ödeme karekodunun metni |
| `DataVers` | int |  | Veri sürümü (teknik) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CashAcct` | [`OACT`](01-finans.md#oact) | `CashAcct` = `AcctCode` |
| `TrsfrAcct` | [`OACT`](01-finans.md#oact) | `TrsfrAcct` = `AcctCode` |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | `CheckAcct` = `AcctCode` |
| `BoeAbs` | [`OBOE`](#oboe) | `BoeAbs` = `BoeKey` |
| `DocCurr` | [`OCRN`](01-finans.md#ocrn) | `DocCurr` = `CurrCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## RCT1

Tahsilatın çekleri

> Çekin yatırılma ve iptal durumu burada değil `OCHH` tablosundadır; `CheckAbs` ile bağlanır.

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CheckAct` | nvarchar | 15 | Çek hesabı |
| `CheckAbs` | int |  | Çek kartının iç numarası |
| `CountryCod` | nvarchar | 3 | Bankanın ülkesi |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `OrigIssdBy` | nvarchar | 254 | Çeki ilk düzenleyen |
| `Endorse` | char | 1 | Ciro edildi mi (Y: Evet, N: Hayır) |
| `FiscalID` | nvarchar | 100 | Çek sahibinin vergi numarası |
| `Details` | nvarchar | 254 | Ayrıntılar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `CheckAct` | [`OACT`](01-finans.md#oact) | `CheckAct` = `AcctCode` |
| `CheckAbs` | [`OCHH`](#ochh) | `CheckAbs` = `CheckKey` |

## RCT2

Tahsilatın kapattığı belgeler

> `DocEntry` kapatılan belgenin, `DocNum` ise tahsilatın iç numarasıdır. Belgeyi `InvType` ile birlikte bağlayın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılan belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılan belgenin nesne türü (13: Fatura, 14: Alacak dekontu, 203: Avans faturası, 30: Muhasebe fişi gibi) |
| `DocLine` | int |  | Kapatılan muhasebe fişinin satır numarası |
| `InstId` | smallint |  | Taksit numarası |
| `SumApplied` | numeric | 19,6 | Kapatılan tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Kapatılan tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Kapatılan tutar (sistem para birimi) |
| `vatApplied` | numeric | 19,6 | Kapatılan KDV |
| `Dcount` | numeric | 19,6 | Vade indirimi oranı (%) |
| `DcntSum` | numeric | 19,6 | Vade indirimi tutarı |
| `WtAppld` | numeric | 19,6 | Uygulanan stopaj |
| `PaidSum` | numeric | 19,6 | Ödenen tutar |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `DocTransId` | int |  | Kapatılan belgenin muhasebe fişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `DocEntry` | [`OINV`](03-satis.md#oinv) | `DocEntry` = `DocEntry`, InvType = 13 |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `DocTransId` | [`OJDT`](01-finans.md#ojdt) | `DocTransId` = `TransId` |

## RCT3

Tahsilatın kredi kartı ödemeleri

> Kart numarası ve kart sahibi bilgisi hassas veridir; raporlara koymayın.

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `CreditCard` | smallint |  | Kredi kartı türü |
| `CreditAcct` | nvarchar | 15 | Kredi kartı hesabı |
| `CrCardNum` | nvarchar | 64 | Kart numarası (hassas veri) |
| `CardValid` | datetime |  | Kartın son kullanma tarihi |
| `VoucherNum` | nvarchar | 20 | Slip numarası |
| `CrTypeCode` | smallint |  | Kredi kartı ödeme yöntemi |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstDue` | datetime |  | İlk ödeme tarihi |
| `FirstSum` | numeric | 19,6 | İlk ödeme tutarı |
| `AddPmntSum` | numeric | 19,6 | Diğer taksitlerin tutarı |
| `CreditSum` | numeric | 19,6 | Toplam tutar |
| `CreditCur` | nvarchar | 3 | Para birimi |
| `ConfNum` | nvarchar | 20 | Onay numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |
| `CreditAcct` | [`OACT`](01-finans.md#oact) | `CreditAcct` = `AcctCode` |
| `CrTypeCode` | [`OCRP`](#ocrp) | `CrTypeCode` = `CrTypeCode` |

## RCT4

Hesaba yapılan tahsilatın satırları

> `ORCT.DocType = 'A'` olan tahsilatlarda dolar.

**Birincil anahtar:** `DocNum`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Tutar (sistem para birimi) |
| `GrossAmnt` | numeric | 19,6 | Brüt tutar |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatAmnt` | numeric | 19,6 | KDV tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## RCT6

Tahsilatın stopaj satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Kapatılan belge satırı |
| `Line` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `DueDate` | datetime |  | Vade tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

## OVPM

Ödeme (giden ödeme) başlığı

> Yapısı `ORCT` ile aynıdır. Alt tablolardaki `DocNum`, başlığın `DocEntry` değeridir.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Karşı taraf türü (S: Satıcı, C: Müşteri, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CashAcct` | nvarchar | 15 | Kasa hesabı |
| `CashSum` | numeric | 19,6 | Nakit tutar |
| `CashSumFC` | numeric | 19,6 | Nakit tutar (döviz) |
| `TrsfrAcct` | nvarchar | 15 | Havale hesabı |
| `TrsfrSum` | numeric | 19,6 | Havale tutarı |
| `TrsfrSumFC` | numeric | 19,6 | Havale tutarı (döviz) |
| `TrsfrDate` | datetime |  | Havale tarihi |
| `TrsfrRef` | nvarchar | 27 | Havale referansı |
| `CheckAcct` | nvarchar | 15 | Çek hesabı |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `CheckSumFC` | numeric | 19,6 | Çek tutarı (döviz) |
| `CreditSum` | numeric | 19,6 | Kredi kartı tutarı |
| `BoeSum` | numeric | 19,6 | Senet tutarı |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Ödeme toplamı (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Ödeme toplamı (döviz) |
| `DocTotalSy` | numeric | 19,6 | Ödeme toplamı (sistem para birimi) |
| `NoDocSum` | numeric | 19,6 | Hesaba (belgeye bağlanmadan) ödenen tutar |
| `OpenBal` | numeric | 19,6 | Kapanmamış tutar |
| `CounterRef` | nvarchar | 8 | Karşı taraf referansı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `Handwrtten` | char | 1 | Elle numara verildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `Address` | nvarchar | 254 | Adres |
| `DdctPrcnt` | numeric | 19,6 | Stopaj kesintisi oranı (%) |
| `DdctSum` | numeric | 19,6 | Kesinti toplamı |
| `DdctSumFC` | numeric | 19,6 | Kesinti toplamı (döviz) |
| `CredSumFC` | numeric | 19,6 | Kredi kartı tutarı (döviz) |
| `PayNoDoc` | char | 1 | Belgeye bağlı olmayan ödeme mi |
| `NoDocSumFC` | numeric | 19,6 | Belgeye bağlanmayan tutar (döviz) |
| `DiffCurr` | char | 1 | Yerel para biriminde mi girildi |
| `SysRate` | numeric | 19,6 | Sistem para birimi kuru |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 8 | Referans 2 |
| `DocTime` | smallint |  | Kayıt saati (SSDD biçiminde sayı) |
| `ShowAtCard` | char | 1 | Muhatap referansı gösterilsin mi |
| `SpiltTrans` | char | 1 | Muhasebe fişi bölünsün mü |
| `CreateTran` | char | 1 | Muhasebe fişi oluşturulsun mu |
| `Flags` | int |  | Belge işaretleri (teknik) |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `DdctSumSy` | numeric | 19,6 | Kesinti toplamı (sistem para birimi) |
| `CashSumSy` | numeric | 19,6 | Nakit tutarı (sistem para birimi) |
| `CredSumSy` | numeric | 19,6 | Kredi kartı tutarı (sistem para birimi) |
| `CheckSumSy` | numeric | 19,6 | Çek tutarı (sistem para birimi) |
| `TrsfrSumSy` | numeric | 19,6 | Havale tutarı (sistem para birimi) |
| `NoDocSumSy` | numeric | 19,6 | Belgeye bağlanmayan tutar (sistem para birimi) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `StornoRate` | numeric | 19,6 | İptal kuru |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `ApplyVAT` | char | 1 | Vergi uygulansın mı |
| `confirmed` | char | 1 | Onaylandı mı |
| `ShowJDT` | char | 1 | Muhasebe fişleri gösterilsin mi |
| `BankCode` | nvarchar | 30 | Ödeme yapılacak banka kodu |
| `BankAcct` | nvarchar | 50 | Havalenin banka hesabı |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFC` | numeric | 19,6 | KDV tutarı (döviz) |
| `VatSumSy` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `Dcount` | numeric | 19,6 | İndirim (%) |
| `DcntSum` | numeric | 19,6 | İndirim tutarı |
| `DcntSumFC` | numeric | 19,6 | İndirim tutarı (döviz) |
| `DcntSumSy` | numeric | 19,6 | İndirim tutarı (sistem para birimi) |
| `SpltCredLn` | char | 1 | Satıcı alacak satırı bölünsün mü |
| `PaymentRef` | nvarchar | 27 | Ödeme referans numarası |
| `Submitted` | char | 1 | Gönderildi mi |
| `Status` | char | 1 | Durum |
| `PayMth` | nvarchar | 15 | Ödeme yöntemi |
| `BankCountr` | nvarchar | 3 | Bankanın ülkesi |
| `FreightSum` | numeric | 19,6 | Ek masraf tutarı |
| `FreigtFC` | numeric | 19,6 | Ek masraf tutarı (döviz) |
| `FreigtSC` | numeric | 19,6 | Ek masraf tutarı (sistem para birimi) |
| `BoeAcc` | nvarchar | 15 | Senet hesabı |
| `BoeNum` | int |  | Senet numarası |
| `BoeSumFc` | numeric | 19,6 | Senet tutarı (döviz) |
| `BoeSumSc` | numeric | 19,6 | Senet tutarı (sistem para birimi) |
| `BoeAgent` | nvarchar | 32 | Senet aracısı |
| `BoeStatus` | char | 1 | Senet durumu (G: Oluşturuldu, S: Gönderildi, D: Yatırıldı, P: Ödendi, C: İptal, L: Kapalı, F: Başarısız, V: Satıcıya verildi) |
| `WtCode` | nvarchar | 4 | Stopaj kodu |
| `WtSum` | numeric | 19,6 | Stopaj tutarı |
| `WtSumFrgn` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WtSumSys` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `WtAccount` | nvarchar | 15 | Stopaj hesabı |
| `WtBaseAmnt` | numeric | 19,6 | Stopaja giren matrah |
| `Proforma` | char | 1 | Proforma mı |
| `BoeAbs` | int |  | Senedin iç numarası |
| `BpAct` | nvarchar | 15 | Muhatabın kontrol hesabı |
| `BcgSum` | numeric | 19,6 | Banka masrafı tutarı |
| `BcgSumFC` | numeric | 19,6 | Banka masrafı tutarı (döviz) |
| `BcgSumSy` | numeric | 19,6 | Banka masrafı tutarı (sistem para birimi) |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `PaPriority` | char | 1 | Ödeme önceliği |
| `PayToCode` | nvarchar | 50 | Ödeme adresi kodu |
| `IsPaytoBnk` | char | 1 | Bankaya mı ödenecek |
| `PBnkCnt` | nvarchar | 3 | Ödeme yapılan bankanın ülkesi |
| `PBnkCode` | nvarchar | 30 | Ödeme yapılan banka kodu |
| `PBnkAccnt` | nvarchar | 50 | Ödeme yapılan banka hesabı |
| `PBnkBranch` | nvarchar | 50 | Ödeme yapılan banka şubesi |
| `WizDunBlck` | char | 1 | Sihirbazda ihtar blokajı |
| `WtBaseSum` | numeric | 19,6 | Stopaj matrahı toplamı |
| `WtBaseSumF` | numeric | 19,6 | Stopaj matrahı toplamı (döviz) |
| `WtBaseSumS` | numeric | 19,6 | Stopaj matrahı toplamı (sistem para birimi) |
| `UndOvDiff` | numeric | 19,6 | Eksik veya fazla ödeme farkı |
| `UndOvDiffS` | numeric | 19,6 | Eksik veya fazla ödeme farkı (sistem para birimi) |
| `BankActKey` | int |  | Banka hesabının iç numarası |
| `VersionNum` | nvarchar | 11 | Kaydı oluşturan program sürümü |
| `VatDate` | datetime |  | KDV tarihi |
| `TransCode` | nvarchar | 4 | İşlem kodu |
| `PaymType` | char | 1 | Ödeme türü |
| `TfrRealAmt` | numeric | 19,6 | Havalenin gerçek tutarı |
| `CancelDate` | datetime |  | İptal tarihi |
| `OpenBalFc` | numeric | 19,6 | Açık tutar (döviz) |
| `OpenBalSc` | numeric | 19,6 | Açık tutar (sistem para birimi) |
| `BcgTaxSum` | numeric | 19,6 | Banka masrafının vergisi |
| `BcgTaxSumF` | numeric | 19,6 | Banka masrafının vergisi (döviz) |
| `BcgTaxSumS` | numeric | 19,6 | Banka masrafının vergisi (sistem para birimi) |
| `TpwID` | int |  | Vergi ödeme sihirbazı numarası |
| `ChallanNo` | nvarchar | 32 | Vergi ödeme makbuzu numarası (Hindistan) |
| `ChallanBak` | nvarchar | 60 | Vergi ödeme makbuzunun bankası (Hindistan) |
| `ChallanDat` | datetime |  | Vergi ödeme makbuzunun tarihi (Hindistan) |
| `WddStatus` | char | 1 | Onay süreci durumu (-: Onaysız, W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `BcgVatGrp` | nvarchar | 8 | Banka masrafının KDV grubu |
| `BcgVatPcnt` | numeric | 19,6 | Banka masrafının KDV oranı (%) |
| `SeqCode` | smallint |  | Mali sıra kodu (Brezilya) |
| `Serial` | int |  | Mali seri numarası (Brezilya) |
| `SeriesStr` | nvarchar | 3 | Mali seri metni (Brezilya) |
| `SubStr` | nvarchar | 3 | Mali alt seri metni (Brezilya) |
| `BSRCode` | nvarchar | 25 | Banka şube kodu BSR (Hindistan) |
| `LocCode` | int |  | Yer kodu |
| `WTOnhldPst` | numeric | 19,6 | Bekletilen stopaj kaydedildi mi |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `BuildDesc` | nvarchar | 50 | Kaydı oluşturan program derlemesi |
| `ResidenNum` | char | 1 | Mukim numarası |
| `OperatCode` | char | 1 | İşlem kodu |
| `UndOvDiffF` | numeric | 19,6 | Eksik veya fazla ödeme farkı (döviz) |
| `MIEntry` | int |  | Ödemenin girdiği aylık fatura |
| `FreeText1` | nvarchar | 100 | Serbest metin 1 |
| `FreeText2` | nvarchar | 100 | Serbest metin 2 |
| `FreeText3` | nvarchar | 100 | Serbest metin 3 |
| `ShowDocNo` | char | 1 | Belge numarası gösterilsin mi |
| `TDSInterst` | numeric | 19,6 | Stopaj faizi (Hindistan) |
| `TDSCharges` | numeric | 19,6 | Stopajın diğer masrafları (Hindistan) |
| `CUP` | int |  | Proje tekil kodu (İtalya) |
| `CIG` | int |  | İhale sözleşme kodu (İtalya) |
| `MIType` | nvarchar | 20 | Ödemenin girdiği aylık faturanın türü |
| `SupplCode` | nvarchar | 254 | Ek kod |
| `BPLName` | nvarchar | 100 | Şube adı |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `BPLCentPmt` | char | 1 | Ödeme merkezî şubeden mi |
| `DraftKey` | int |  | Ödeme taslağının iç numarası |
| `TDSFee` | numeric | 19,6 | Stopaj ücreti (Hindistan) |
| `MinHeadCL` | int |  | Vergi ödeme makbuzu alt başlığı (Hindistan) |
| `SEPADate` | datetime |  | İstenen SEPA ödeme tarihi |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `TDSType` | char | 1 | Stopaj türü (Hindistan) |
| `DrNo` | nvarchar | 32 | Dr. numarası |
| `PmntWTCert` | char | 1 | Yalnızca stopaj belgesiyle mi ödendi |
| `EnPBnkAcct` | ntext |  | Ödeme yapılan banka hesabının şifreli hâli |
| `EncryptIV` | nvarchar | 100 | Şifreleme başlangıç değeri (teknik) |
| `DPPStatus` | char | 1 | Kişisel veri koruma durumu (N: Yok, D: Silindi) |
| `PriceMode` | char |  | Fiyat türü (net veya brüt) |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `Attachment` | ntext |  | Ek dosya yolu |
| `EnblDpmTax` | char |  | Avans vergisi etkin mi |
| `SignMsg` | ntext |  | Dijital imza girdi metni |
| `SignDigest` | ntext |  | Dijital imza özeti |
| `CertifNum` | nvarchar |  | İmza sertifikası numarası |
| `KeyVersion` | int |  | İmza anahtarının sürümü |
| `QRCodeSPGn` | ntext |  | Ödeme karekodunun metni |
| `DataVers` | int |  | Veri sürümü (teknik) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CashAcct` | [`OACT`](01-finans.md#oact) | `CashAcct` = `AcctCode` |
| `TrsfrAcct` | [`OACT`](01-finans.md#oact) | `TrsfrAcct` = `AcctCode` |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | `CheckAcct` = `AcctCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## VPM1

Ödemede verilen çekler

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CheckAct` | nvarchar | 15 | Çekin çekildiği hesap |
| `CheckAbs` | int |  | Çek kartının iç numarası |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `ManualChk` | char | 1 | Çek numarası elle mi verildi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `CheckAct` | [`OACT`](01-finans.md#oact) | `CheckAct` = `AcctCode` |
| `CheckAbs` | [`OCHO`](#ocho) | `CheckAbs` = `CheckKey` |

## VPM2

Ödemenin kapattığı belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılan belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılan belgenin nesne türü (18: Satıcı faturası, 19: Satıcı alacak dekontu, 204: Avans faturası, 30: Muhasebe fişi gibi) |
| `DocLine` | int |  | Kapatılan muhasebe fişinin satır numarası |
| `InstId` | smallint |  | Taksit numarası |
| `SumApplied` | numeric | 19,6 | Kapatılan tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Kapatılan tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Kapatılan tutar (sistem para birimi) |
| `vatApplied` | numeric | 19,6 | Kapatılan KDV |
| `Dcount` | numeric | 19,6 | Vade indirimi oranı (%) |
| `DcntSum` | numeric | 19,6 | Vade indirimi tutarı |
| `WtAppld` | numeric | 19,6 | Uygulanan stopaj |
| `DocTransId` | int |  | Kapatılan belgenin muhasebe fişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `DocEntry` | [`OPCH`](04-satin-alma.md#opch) | `DocEntry` = `DocEntry`, InvType = 18 |

## VPM3

Ödemenin kredi kartı satırları

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `CreditCard` | smallint |  | Kredi kartı türü |
| `CreditAcct` | nvarchar | 15 | Kredi kartı hesabı |
| `VoucherNum` | nvarchar | 20 | Slip numarası |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstDue` | datetime |  | İlk ödeme tarihi |
| `CreditSum` | numeric | 19,6 | Toplam tutar |
| `CreditCur` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |

## VPM4

Hesaba yapılan ödemenin satırları

**Birincil anahtar:** `DocNum`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Tutar (döviz) |
| `GrossAmnt` | numeric | 19,6 | Brüt tutar |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatAmnt` | numeric | 19,6 | KDV tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## VPM6

Ödemenin stopaj satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `InvoiceId` | int |  | Kapatılan belge satırı |
| `Line` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

## OPDF

Kaydedilmemiş ödeme taslakları

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `ObjType` | nvarchar | 20 | Taslağın nesne türü (24: Tahsilat, 46: Ödeme) |
| `DocType` | char | 1 | Karşı taraf türü (C: Müşteri, S: Satıcı, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CashSum` | numeric | 19,6 | Nakit tutar |
| `TrsfrSum` | numeric | 19,6 | Havale tutarı |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `CreditSum` | numeric | 19,6 | Kredi kartı tutarı |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocTotal` | numeric | 19,6 | Ödeme toplamı (yerel para birimi) |
| `Comments` | nvarchar | 254 | Açıklama |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## PDF1

Ödeme taslağının çekleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası (`OPDF.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |

## PDF2

Ödeme taslağının kapatacağı belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası (`OPDF.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılacak belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılacak belgenin nesne türü |
| `SumApplied` | numeric | 19,6 | Kapatılacak tutar |
| `InstId` | smallint |  | Taksit numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |

## PDF4

Ödeme taslağının hesap satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası (`OPDF.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OCHH

Alınan çeklerin kartı (çek portföyü)

> Portföydeki çekler: `Canceled = 'N' AND Deposited = 'N'`. Ciro edilenleri ayırmak için `Converted` alanına da bakın.

**Birincil anahtar:** `CheckKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `CheckNum` | int |  | Çek numarası |
| `CheckDate` | datetime |  | Çek vadesi |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CardCode` | nvarchar | 15 | Çeki veren müşteri |
| `CardName` | nvarchar | 100 | Müşteri adı |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `BankCountr` | nvarchar | 3 | Bankanın ülkesi |
| `RcptNum` | int |  | Tahsilatın iç numarası |
| `RcptDate` | datetime |  | Tahsilat tarihi |
| `RcptLineId` | int |  | Tahsilattaki satır numarası |
| `Deposited` | char | 1 | Yatırılma durumu (N: Yatırılmadı, C: Nakit çek olarak yatırıldı, S: Vadeli olarak yatırıldı) * |
| `DpstAbs` | int |  | Yatırma belgesinin iç numarası |
| `BankAcct` | nvarchar | 15 | Çek hesabı |
| `Converted` | char | 1 | Ciro edildi mi (Y: Evet, N: Hayır) |
| `Vendor` | nvarchar | 15 | Ciro edilen satıcı |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `TransNum` | int |  | Muhasebe fişinin iç numarası |
| `OrigIssdBy` | nvarchar | 254 | Çeki ilk düzenleyen |
| `Project` | nvarchar | 20 | Proje kodu |
| `Details` | nvarchar | 20 | Ayrıntılar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `RcptNum` | [`ORCT`](#orct) | `RcptNum` = `DocEntry` |
| `DpstAbs` | [`ODPS`](#odps) | `DpstAbs` = `DeposId` |
| `BankAcct` | [`OACT`](01-finans.md#oact) | `BankAcct` = `AcctCode` |
| `Vendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `Vendor` = `CardCode` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OCHO

Verilen çekler (ödeme çekleri)

**Birincil anahtar:** `CheckKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `CheckNum` | int |  | Çek numarası |
| `CheckDate` | datetime |  | Çek tarihi |
| `PmntDate` | datetime |  | Ödeme tarihi |
| `PmntNum` | int |  | Ödemenin iç numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |
| `VendorName` | nvarchar | 100 | Satıcı adı |
| `CardOrAcct` | char | 1 | Muhataba mı, hesaba mı (C: Muhatap, A: Hesap) |
| `BankNum` | nvarchar | 30 | Banka kodu |
| `BankName` | nvarchar | 250 | Banka adı |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckAcct` | nvarchar | 15 | Çek hesabı |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `PrnConfrm` | char | 1 | Yazdırma onaylandı mı |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `TransNum` | int |  | Muhasebe fişinin iç numarası |
| `TotalWords` | nvarchar | 254 | Yazıyla tutar |
| `Details` | nvarchar | 50 | Ayrıntılar |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PmntNum` | [`OVPM`](#ovpm) | `PmntNum` = `DocEntry` |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `VendorCode` = `CardCode` |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | `CheckAcct` = `AcctCode` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## CHO1

Verilen çekin açıklama satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `LineId` | int |  | Satır numarası |
| `LineDitail` | nvarchar | 40 | Satır açıklaması |
| `LineMoney` | numeric | 19,6 | Satır tutarı |
| `LineCurr` | nvarchar | 3 | Para birimi |
| `LineAcct` | nvarchar | 15 | Hesap |
| `VatPercent` | numeric | 19,6 | KDV oranı (%) |
| `TotalLine` | numeric | 19,6 | Satır toplamı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CheckKey` | [`OCHO`](#ocho) | `CheckKey` = `CheckKey` |

## OBOE

Senetler ve poliçeler (alınan ve verilen)

**Birincil anahtar:** `BoeKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoeKey` | int |  | Senedin iç numarası |
| `BoeNum` | int |  | Senet numarası |
| `BoeType` | char | 1 | Yönü (I: Alınan, O: Verilen) |
| `BoeStatus` | char | 1 | Durum (G: Oluşturuldu, S: Gönderildi, D: Yatırıldı, P: Ödendi, C: İptal, L: Kapalı, F: Başarısız, V: Satıcıya verildi) |
| `DueDate` | datetime |  | Senet vadesi |
| `PmntDate` | datetime |  | Ödeme belgesinin tarihi |
| `PmntNum` | int |  | Ödeme veya tahsilat belgesinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 200 | Muhatap adı |
| `Currency` | nvarchar | 3 | Para birimi |
| `BoeSum` | numeric | 19,6 | Senet tutarı (yerel para birimi) |
| `BoeSumFC` | numeric | 19,6 | Senet tutarı (döviz) |
| `BoeSumSC` | numeric | 19,6 | Senet tutarı (sistem para birimi) |
| `BoeAcct` | nvarchar | 15 | Senet hesabı |
| `PayMethCod` | nvarchar | 15 | Ödeme yöntemi kodu |
| `BPBankCod` | nvarchar | 30 | Muhatabın banka kodu |
| `BPBankAct` | nvarchar | 50 | Muhatabın banka hesabı |
| `DepositNum` | int |  | Yatırma belgesinin iç numarası |
| `DepositTyp` | char | 1 | Yatırma türü (C: Tahsile verme, D: İskonto) |
| `TransNum` | int |  | Muhasebe fişinin iç numarası |
| `RefNum` | nvarchar | 254 | Referans numarası |
| `Comments` | nvarchar | 254 | Açıklama |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `BoeAcct` | [`OACT`](01-finans.md#oact) | `BoeAcct` = `AcctCode` |
| `PayMethCod` | [`OPYM`](#opym) | `PayMethCod` = `PayMethCod` |
| `DepositNum` | [`ODPS`](#odps) | `DepositNum` = `DeposId` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |

## OBOT

Senet durum değişikliği işlemleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `StatusFrom` | char | 1 | Önceki durum |
| `StatusTo` | char | 1 | Yeni durum |
| `TranDate` | datetime |  | İşlem tarihi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `Reconciled` | char | 1 | Mutabakat yapıldı mı (Y: Evet, N: Hayır) |
| `TransId` | int |  | Muhasebe fişinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |

## BOT1

Durumu değiştirilen senetler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İşlemin iç numarası |
| `BOEAbs` | int |  | Senedin iç numarası |
| `BOENumber` | int |  | Senet numarası |
| `BoeType` | char | 1 | Yönü (I: Alınan, O: Verilen) |
| `DueDate` | datetime |  | Senet vadesi |
| `BPBankCod` | nvarchar | 30 | Muhatabın banka kodu |
| `BPBankAct` | nvarchar | 50 | Muhatabın banka hesabı |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBOT`](#obot) | `AbsEntry` = `AbsEntry` |
| `BOEAbs` | [`OBOE`](#oboe) | `BOEAbs` = `BoeKey` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ODPS

Yatırma işlemleri: çek, nakit, kredi kartı veya senedin bankaya verilmesi

**Birincil anahtar:** `DeposId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeposId` | int |  | Yatırma belgesinin iç numarası |
| `DeposNum` | int |  | Yatırma belgesinin numarası |
| `DeposType` | char | 1 | Yatırılan ödeme aracı (K: Çek, C: Nakit, V: Kredi kartı, B: Senet) * |
| `DeposDate` | datetime |  | Yatırma tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `BanckAcct` | nvarchar | 15 | Banka hesabı (ana hesap) |
| `AllocAcct` | nvarchar | 15 | Kaynak hesap (kasa veya çek hesabı) |
| `DeposCurr` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `LocTotal` | numeric | 19,6 | Toplam (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Toplam (döviz) |
| `SysTotal` | numeric | 19,6 | Toplam (sistem para birimi) |
| `Comission` | numeric | 19,6 | Banka komisyonu |
| `ComissAct` | nvarchar | 15 | Komisyon hesabı |
| `ComissDate` | datetime |  | Komisyon tarihi |
| `VatTotal` | numeric | 19,6 | Komisyonun KDV'si |
| `DpsBank` | nvarchar | 30 | Bankanın adı |
| `DpostorNam` | nvarchar | 30 | Yatıran kişi |
| `ChkType` | char | 1 | Çek türü |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `CnclDps` | int |  | İptal eden belgenin iç numarası |
| `TransAbs` | int |  | Muhasebe fişinin iç numarası |
| `Memo` | nvarchar | 250 | Açıklama |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `Project` | nvarchar | 20 | Proje kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BanckAcct` | [`OACT`](01-finans.md#oact) | `BanckAcct` = `AcctCode` |
| `AllocAcct` | [`OACT`](01-finans.md#oact) | `AllocAcct` = `AcctCode` |
| `ComissAct` | [`OACT`](01-finans.md#oact) | `ComissAct` = `AcctCode` |
| `TransAbs` | [`OJDT`](01-finans.md#ojdt) | `TransAbs` = `TransId` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## DPS1

Yatırma belgesindeki çekler

**Birincil anahtar:** `DepositId`, `CheckKey` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DepositId` | int |  | Yatırma belgesinin iç numarası |
| `CheckKey` | int |  | Çekin iç numarası |
| `DepCancel` | char | 1 | Yatırma iptal edildi mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DepositId` | [`ODPS`](#odps) | `DepositId` = `DeposId` |
| `CheckKey` | [`OCHH`](#ochh) | `CheckKey` = `CheckKey` |

## ODPT

Vadeli çek yatırma işlemleri

**Birincil anahtar:** `DeposId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeposId` | int |  | Belgenin iç numarası |
| `DeposDate` | datetime |  | Yatırma tarihi |
| `BanckAcct` | nvarchar | 15 | Banka hesabı |
| `LocTotal` | numeric | 19,6 | Toplam (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Toplam (döviz) |
| `Memo` | nvarchar | 250 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BanckAcct` | [`OACT`](01-finans.md#oact) | `BanckAcct` = `AcctCode` |

## OBNK

Banka ekstresi satırları

**Birincil anahtar:** `AcctCode`, `Sequence`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Sequence` | int |  | Satır sırası |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `DueDate` | datetime |  | İşlem tarihi |
| `Ref` | nvarchar | 27 | Referans |
| `Memo` | nvarchar | 254 | Açıklama |
| `Memo2` | nvarchar | 254 | Ek açıklama |
| `DebAmount` | numeric | 19,6 | Borç (yerel para birimi) |
| `CredAmnt` | numeric | 19,6 | Alacak (yerel para birimi) |
| `DebAmntCur` | nvarchar | 3 | Borç (döviz) |
| `CredAmntCu` | nvarchar | 3 | Alacak (döviz) |
| `balance` | numeric | 19,6 | Bakiye |
| `BankMatch` | int |  | Mutabakat numarası |
| `ExternCode` | nvarchar | 30 | Banka işlem kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `StatemNo` | int |  | Ekstre numarası |
| `PaymCreat` | char | 1 | Ödeme belgesi oluşturuldu mu (Y: Evet, N: Hayır) |
| `LineStatus` | char | 1 | Satır durumu |
| `BSLineDate` | datetime |  | Ekstredeki kayıt tarihi |
| `BSValuDate` | datetime |  | Valör tarihi |
| `BPIBAN` | nvarchar | 50 | Muhatabın IBAN'ı |
| `JDTID` | int |  | Muhasebe fişinin iç numarası |
| `PmntID` | int |  | Ödeme belgesinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | `IdNumber` = `IdNumber` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `JDTID` | [`OJDT`](01-finans.md#ojdt) | `JDTID` = `TransId` |

## OBNH

Banka ekstresi başlıkları

**Birincil anahtar:** `IdNumber` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `ActKey` | int |  | Şirketin banka hesabının iç numarası |
| `BSFileNum` | nvarchar | 50 | Ekstre numarası |
| `BSDate` | datetime |  | Ekstre tarihi |
| `Status` | char | 1 | Ekstre durumu (E: Kesinleşti, D: Taslak, O: Eski) |
| `Currency` | nvarchar | 3 | Para birimi |
| `StrtBlncL` | numeric | 19,6 | Açılış bakiyesi (yerel para birimi) |
| `EndBlncL` | numeric | 19,6 | Kapanış bakiyesi (yerel para birimi) |
| `StrtBlncF` | numeric | 19,6 | Açılış bakiyesi (döviz) |
| `EndBlncF` | numeric | 19,6 | Kapanış bakiyesi (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActKey` | [`DSC1`](#dsc1) | `ActKey` = `AbsEntry` |

## BNK1

Ekstre satırının eşleştiği belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `BSLine` | int |  | Ekstre satırının sırası |
| `ListLineID` | smallint |  | Eşleşme satırı |
| `DocID` | nvarchar | 27 | Eşleşen belgenin iç numarası |
| `AmntLC` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AmnFC` | numeric | 19,6 | Tutar (döviz) |
| `IsDebit` | char | 1 | Yönü borç mu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | `IdNumber` = `IdNumber` |

## ODSC

Banka tanımları

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `BankName` | nvarchar | 250 | Banka adı |
| `CountryCod` | nvarchar | 3 | Bankanın ülkesi |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `DfltAcct` | nvarchar | 50 | Varsayılan banka hesabı |
| `DfltBranch` | nvarchar | 50 | Varsayılan şube |
| `DfltActKey` | int |  | Varsayılan hesabın iç numarası |
| `NextChckNo` | int |  | Sonraki çek numarası |
| `IBAN` | nvarchar | 50 | Varsayılan hesabın IBAN'ı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CountryCod` | [`OCRY`](02-is-ortaklari.md#ocry) | `CountryCod` = `Code` |
| `DfltActKey` | [`DSC1`](#dsc1) | `DfltActKey` = `AbsEntry` |

## DSC1

Şirketin banka hesapları

> Banka hesabının muhasebe hesabı `GLAccount` alanındadır. Banka bakiyesi bu hesabın `JDT1` satırlarından gelir.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Country` | nvarchar | 3 | Bankanın ülkesi |
| `Account` | nvarchar | 50 | Banka hesap numarası |
| `AcctName` | nvarchar | 250 | Hesap adı |
| `Branch` | nvarchar | 50 | Banka şubesi kodu |
| `BranchName` | nvarchar | 50 | Banka şubesi adı |
| `GLAccount` | nvarchar | 15 | Bağlı ana hesap |
| `GLIntriAct` | nvarchar | 15 | Ara (geçici) ana hesap |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `NextCheck` | int |  | Sonraki çek numarası |
| `MaxChkLine` | smallint |  | Çekteki en fazla satır sayısı |
| `BankCollec` | nvarchar | 15 | Tahsil hesabı |
| `BankDiscou` | nvarchar | 15 | İskonto hesabı |
| `DscntLimit` | numeric | 19,6 | İskonto limiti |
| `City` | nvarchar | 100 | Şehir |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `LockChk` | char | 1 | Çek yazdırma kilitli mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |
| `GLAccount` | [`OACT`](01-finans.md#oact) | `GLAccount` = `AcctCode` |

## OCRC

Kredi kartı türleri

**Birincil anahtar:** `CreditCard`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCard` | smallint |  | Kart türü numarası |
| `CardName` | nvarchar | 30 | Kart türü adı |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Phone` | nvarchar | 20 | Telefon |
| `CompanyId` | nvarchar | 20 | Şirket kimliği |
| `Country` | nvarchar | 3 | Ülke kodu |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## OCRP

Kredi kartı ödeme yöntemleri

**Birincil anahtar:** `CrTypeCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CrTypeCode` | smallint |  | Yöntem numarası |
| `CrTypeName` | nvarchar | 30 | Yöntem adı |
| `CreditCard` | smallint |  | Kart türü numarası |
| `DueTerms` | nvarchar | 8 | Vade koşulu |
| `MinCredit` | numeric | 19,6 | En düşük kredi tutarı |
| `MinToPay` | numeric | 19,6 | En düşük ödeme tutarı |
| `MaxValid` | numeric | 19,6 | Onaysız en yüksek tutar |
| `InstalMent` | char | 1 | Taksit yapılabilir mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OCRH

Kredi kartı slipleri

**Birincil anahtar:** `AbsId`, `Instance`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Slipin iç numarası |
| `Instance` | smallint |  | Örnek numarası |
| `CreditCard` | smallint |  | Kart türü numarası |
| `VoucherNum` | nvarchar | 27 | Slip numarası |
| `PayDate` | datetime |  | Ödeme tarihi |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstSum` | numeric | 19,6 | İlk taksit tutarı |
| `AddPmntSum` | numeric | 19,6 | Diğer taksitlerin tutarı |
| `CreditSum` | numeric | 19,6 | Toplam tutar |
| `CreditCurr` | nvarchar | 3 | Para birimi |
| `Deposited` | char | 1 | Bankaya aktarıldı mı |
| `DeposDate` | datetime |  | Aktarma tarihi |
| `RctAbs` | int |  | Tahsilatın iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |
| `RctAbs` | [`ORCT`](#orct) | `RctAbs` = `DocEntry` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |

## OCRV

Kredi kartı sliplerinin taksitleri

**Birincil anahtar:** `AbsId`, `PayId`, `Instance`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Slipin iç numarası |
| `PayId` | int |  | Taksit sırası |
| `Instance` | smallint |  | Örnek numarası |
| `CreditCard` | smallint |  | Kart türü numarası |
| `VoucherNum` | nvarchar | 27 | Slip numarası |
| `PayDate` | datetime |  | Taksit tarihi |
| `PayAmount` | numeric | 19,6 | Taksit tutarı |
| `CreditCurr` | nvarchar | 3 | Para birimi |
| `Deposited` | char | 1 | Bankaya aktarıldı mı |
| `DepNum` | int |  | Yatırma belgesinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsId` | [`OCRH`](#ocrh) | `AbsId` = `AbsId` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |

## OCDT

Kredi kartı ödeme vadeleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Vade kodu |
| `Name` | nvarchar | 30 | Vade adı |
| `After_Days` | smallint |  | Eklenen gün |
| `After_Mnth` | smallint |  | Eklenen ay |

## OPYM

Ödeme yöntemleri (toplu ödeme için)

**Birincil anahtar:** `PayMethCod`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PayMethCod` | nvarchar | 15 | Ödeme yöntemi kodu |
| `Descript` | nvarchar | 100 | Açıklama |
| `Type` | char | 1 | Yönü (I: Gelen, O: Giden) * |
| `BankTransf` | char | 1 | Ödeme aracı (çek, havale, senet) |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `MinAmount` | numeric | 19,6 | En düşük tutar |
| `MaxAmount` | numeric | 19,6 | En yüksek tutar |
| `BnkDflt` | nvarchar | 30 | Varsayılan banka kodu |
| `BankCountr` | nvarchar | 3 | Bankanın ülkesi |
| `DflAccount` | nvarchar | 50 | Varsayılan banka hesabı |
| `GLAccount` | nvarchar | 15 | Ana hesap |
| `Format` | nvarchar | 11 | Banka dosyası biçimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GLAccount` | [`OACT`](01-finans.md#oact) | `GLAccount` = `AcctCode` |

## PYM1

Ödeme yönteminin para birimi kısıtları

**Birincil anahtar:** `PymCode`, `CurrCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PymCode` | nvarchar | 15 | Ödeme yöntemi kodu |
| `CurrCode` | nvarchar | 3 | Para birimi kodu |
| `CurrName` | nvarchar | 20 | Para birimi adı |
| `Choose` | char | 1 | Seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrCode` | [`OCRN`](01-finans.md#ocrn) | `CurrCode` = `CurrCode` |

## OPYD

Ödeme koşusu varsayılanları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Kod |
| `Name` | nvarchar | 50 | Ad |
| `TolerDays` | smallint |  | Tolerans günü |
| `MinCashDis` | numeric | 19,6 | En düşük vade indirimi (%) |
| `UseMinPay` | char | 1 | En düşük tutar kullanılsın mı |
| `MinPayAR` | numeric | 19,6 | En düşük tahsilat tutarı |
| `MinPayAP` | numeric | 19,6 | En düşük ödeme tutarı |

## OPWZ

Ödeme sihirbazı çalıştırmaları

**Birincil anahtar:** `IdNumber`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Çalıştırma numarası |
| `WizardName` | nvarchar | 100 | Çalıştırma adı |
| `PmntDate` | datetime |  | Ödeme tarihi |
| `NextDate` | datetime |  | Sonraki ödeme tarihi |
| `OutgoType` | char | 1 | Giden ödemeler dahil mi |
| `IncomType` | char | 1 | Gelen ödemeler dahil mi |
| `CheckPmntM` | char | 1 | Çek yöntemi seçili mi |
| `BnkTrnsPmM` | char | 1 | Havale yöntemi seçili mi |
| `Status` | char | 1 | Durum |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `TotalOut` | numeric | 19,6 | Ödeme toplamı |
| `TotalIn` | numeric | 19,6 | Tahsilat toplamı |
| `SeriesOut` | int |  | Ödeme serisi |
| `SeriesIn` | int |  | Tahsilat serisi |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## PWZ1

Ödeme sihirbazında seçilen muhataplar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Çalıştırma numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CardType` | char | 1 | Muhatap türü (C: Müşteri, S: Satıcı) |
| `Checked` | char | 1 | Seçili mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## PWZ3

Ödeme sihirbazının önerdiği belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Çalıştırma numarası |
| `Line_ID` | int |  | Satır numarası |
| `PymNum` | int |  | Ödeme numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `PymMeth` | nvarchar | 15 | Ödeme yöntemi |
| `GLAccCode` | nvarchar | 15 | Ana hesap |
| `InvKey` | int |  | Belgenin iç numarası |
| `DocNum` | int |  | Belge numarası |
| `ObjType` | nvarchar | 20 | Belgenin nesne türü |
| `PostDate` | datetime |  | Kayıt tarihi |
| `TotalLoc` | numeric | 19,6 | Belge toplamı (yerel para birimi) |
| `DueBal` | numeric | 19,6 | Kalan tutar (yerel para birimi) |
| `DueBalFC` | numeric | 19,6 | Kalan tutar (döviz) |
| `PayAmount` | numeric | 19,6 | Ödenecek tutar (yerel para birimi) |
| `PayAmntFC` | numeric | 19,6 | Ödenecek tutar (döviz) |
| `DiscSum` | numeric | 19,6 | Vade indirimi tutarı |
| `InstId` | smallint |  | Taksit numarası |
| `Checked` | char | 1 | Seçili mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `PymMeth` | [`OPYM`](#opym) | `PymMeth` = `PayMethCod` |

## PWZ4

Ödeme sihirbazının oluşturduğu ödemeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Çalıştırma numarası |
| `PymNum` | int |  | Ödeme numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `PymMeth` | nvarchar | 15 | Ödeme yöntemi |
| `GLAccCode` | nvarchar | 15 | Ana hesap |
| `PymAmount` | numeric | 19,6 | Ödeme tutarı |
| `PymAmntFC` | numeric | 19,6 | Ödeme tutarı (döviz) |
| `RctId` | int |  | Oluşan ödeme veya tahsilatın iç numarası |
| `DocCurr` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## OPEX

Ödeme dosyasına aktarılan ödemeler

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PayRunDate` | datetime |  | Ödeme çalıştırma tarihi |
| `PaymWizCod` | int |  | Ödeme sihirbazı numarası |
| `VendorNum` | nvarchar | 15 | Satıcı kodu |
| `CustNum` | nvarchar | 15 | Müşteri kodu |
| `PayeeName` | nvarchar | 100 | Alacaklının adı |
| `PaymMethod` | nvarchar | 15 | Ödeme yöntemi |
| `PaymDocNum` | int |  | Ödeme belgesi numarası |
| `PayBnkCode` | nvarchar | 30 | Alıcı bankanın kodu |
| `PayBnkIBAN` | nvarchar | 50 | Alıcının IBAN'ı |
| `PymBnkCode` | nvarchar | 30 | Ödeyen bankanın kodu |
| `PymBnkIBAN` | nvarchar | 50 | Ödeyen hesabın IBAN'ı |
| `PymDocAmnt` | numeric | 19,6 | Ödeme tutarı |
| `PymDocCurr` | nvarchar | 3 | Ödeme para birimi |
| `Status` | char | 1 | Durum |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PaymWizCod` | [`OPWZ`](#opwz) | `PaymWizCod` = `IdNumber` |

## OBTC

Banka işlem kodları (iç kodlar)

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `InOpCode` | nvarchar | 15 | İç işlem kodu |
| `Descript` | nvarchar | 40 | Açıklama |
| `PstMethod` | char | 1 | Kayıt yöntemi |
| `ActFee` | nvarchar | 15 | Masraf hesabı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActFee` | [`OACT`](01-finans.md#oact) | `ActFee` = `AcctCode` |

## BNK2

Ekstre satırı için önerilen eşleşmeler

**Birincil anahtar:** `IdNumber`, `BSLine`, `ListLineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `BSLine` | int |  | Ekstre satırı |
| `ListLineID` | smallint |  | Öneri satırı |
| `DocType` | smallint |  | Belgenin nesne türü |
| `DocID` | nvarchar | 27 | Belgenin kimliği |
| `DocNum` | int |  | Belge numarası |
| `JdtLine` | int |  | Muhasebe fişi satırı |
| `Installmnt` | int |  | Taksit numarası |
| `GLAct` | nvarchar | 15 | Ana hesap veya muhatap kodu |
| `AmntLC` | numeric | 19,6 | Uygulanan tutar (yerel para birimi) |
| `AmntFC` | numeric | 19,6 | Uygulanan tutar (döviz) |
| `DueBal` | numeric | 19,6 | Kalan borç |
| `IsDebit` | char | 1 | Borç mu |
| `Selected` | char | 1 | Öneri seçildi mi |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | `IdNumber` = `IdNumber` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OMTC

Ekstre eşleştirme ölçütleri

**Birincil anahtar:** `MatchID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MatchID` | smallint |  | Ölçüt numarası |
| `MtcRule` | smallint |  | Eşleştirme kuralı |
| `MtcAlias` | nvarchar | 18 | Eşleştirilen alan |
| `Differnce` | int |  | Farka izin var mı |
| `DiffAmnt` | numeric | 19,6 | İzin verilen fark tutarı |
| `Round` | smallint |  | Yuvarlama yapılsın mı |
| `RuleIndex` | smallint |  | Kural sırası |

## BTC1

Banka işlem kodunun hesapları

**Birincil anahtar:** `AbsEntry`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Banka işlem kodunun iç numarası |
| `LineId` | smallint |  | Satır numarası |
| `GLAct` | nvarchar | 15 | Ana hesap |
| `Project` | nvarchar | 20 | Proje kodu |
| `PrftCenter` | nvarchar | 8 | 1. boyutun dağıtım kuralı |
| `VatCode` | nvarchar | 8 | KDV grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBTC`](#obtc) | `AbsEntry` = `AbsEntry` |
| `GLAct` | [`OACT`](01-finans.md#oact) | `GLAct` = `AcctCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `VatCode` | [`OVTG`](11-vergi.md#ovtg) | `VatCode` = `Code` |

## OBOC

Bankanın kendi işlem kodlarının grupları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `OpCodeCat` | nvarchar | 30 | İşlem kodu grubu |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## BOC1

Bankanın işlem kodu ile programdaki kodun eşleşmesi

**Birincil anahtar:** `AbsEntry`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Grubun iç numarası |
| `LineId` | smallint |  | Satır numarası |
| `ExOpCode` | nvarchar | 40 | Bankanın işlem kodu |
| `OPDscrpt` | nvarchar | 40 | Açıklama |
| `InOpCode` | int |  | Programdaki işlem kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBOC`](#oboc) | `AbsEntry` = `AbsEntry` |

## OSVR

Kaydedilmiş elle banka mutabakatları

**Birincil anahtar:** `acctCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `acctCode` | nvarchar | 15 | Ana hesap kodu |
| `statemntNo` | int |  | Ekstre numarası |
| `endDate` | datetime |  | Ekstre bitiş tarihi |
| `endBalanc` | numeric | 19,6 | Ekstre bitiş bakiyesi |
| `createDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `acctCode` | [`OACT`](01-finans.md#oact) | `acctCode` = `AcctCode` |

## SVR1

Kaydedilmiş mutabakatın fiş satırları

**Birincil anahtar:** `acctCode`, `transID`, `transLine` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `acctCode` | nvarchar | 15 | Ana hesap kodu |
| `transID` | int |  | Muhasebe fişinin iç numarası |
| `transLine` | int |  | Muhasebe fişinin satır numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `acctCode` | [`OSVR`](#osvr) | `acctCode` = `acctCode` |
| `transID` | [`OJDT`](01-finans.md#ojdt) | `transID` = `TransId` |

## OCHD

Ödeme çeki taslakları

**Birincil anahtar:** `CheckKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Taslağın iç numarası |
| `CheckNum` | int |  | Çek numarası |
| `CheckDate` | datetime |  | Çek tarihi |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |
| `VendorName` | nvarchar | 100 | Satıcı adı |
| `CardOrAcct` | char | 1 | Muhataba mı, hesaba mı (C: Muhatap, A: Hesap) |
| `BankNum` | nvarchar | 30 | Banka kodu |
| `BankName` | nvarchar | 250 | Banka adı |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `PmntDate` | datetime |  | Ödeme tarihi |
| `PmntNum` | int |  | Ödeme numarası |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `Details` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `VendorCode` = `CardCode` |

## CHD1

Ödeme çeki taslağının satırları

**Birincil anahtar:** `CheckKey`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Taslağın iç numarası |
| `LineId` | int |  | Satır numarası |
| `LineDitail` | nvarchar | 40 | Açıklama |
| `LineMoney` | numeric | 19,6 | Satır tutarı |
| `LineCurr` | nvarchar | 3 | Satırın para birimi |
| `LineAcct` | nvarchar | 15 | Satırın hesabı |
| `CredAcct` | nvarchar | 15 | Alacaklandırılan hesap |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CheckKey` | [`OCHD`](#ochd) | `CheckKey` = `CheckKey` |

## CHO2

Ödeme çeklerinin yazdırılma geçmişi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Kaydın numarası |
| `LineNum` | int |  | Satır numarası |
| `ChkNum` | int |  | Çek numarası |
| `Status` | char | 1 | Yazdırma durumu |
| `PrnBy` | smallint |  | Yazdıran kullanıcı |

## BOE1

Senedin satırları

**Birincil anahtar:** `BoeKey`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoeKey` | int |  | Senedin iç numarası |
| `LineId` | int |  | Satır numarası |
| `LineDitail` | nvarchar | 40 | Açıklama |
| `LineMoney` | numeric | 19,6 | Satır tutarı |
| `LineCurr` | nvarchar | 3 | Satırın para birimi |
| `LineAcct` | nvarchar | 15 | Satırın hesabı |
| `CredAcct` | nvarchar | 15 | Alacaklandırılan hesap |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BoeKey` | [`OBOE`](#oboe) | `BoeKey` = `BoeKey` |

## ODTY

Senet belge türleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `DocType` | nvarchar | 2 | Belge türü kodu |
| `DocDespt` | nvarchar | 20 | Açıklama |

## OIST

Senet talimatları

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `InstrCode` | nvarchar | 2 | Talimat kodu |
| `InstrDespt` | nvarchar | 128 | Açıklama |
| `IsCancel` | char | 1 | İptal talimatı mı |

## OPTF

Senet portföyleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PtfId` | nvarchar | 3 | Portföyün iç kodu |
| `PtfCode` | nvarchar | 2 | Portföy kodu |
| `PtfNum` | nvarchar | 4 | Portföy numarası |
| `PtfDespt` | nvarchar | 20 | Açıklama |

## OBST

Senet damga vergisi dilimleri

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Amount` | numeric | 19,6 | Senet tutarı sınırı |
| `StampTax` | numeric | 19,6 | Damga vergisi tutarı |

## OBCA

Banka masrafının kime ait olduğunu gösteren kodlar

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 3 | Paylaşım kodu |
| `Name` | nvarchar | 50 | Açıklama |

## OPWB

Ödeme sihirbazında kullanılan şirket banka hesapları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PWZAbsEntr` | int |  | Sihirbaz çalıştırmasının iç numarası |
| `BankKey` | int |  | Banka hesabının iç numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Account` | nvarchar | 50 | Banka hesap numarası |
| `AcctName` | nvarchar | 250 | Hesap adı |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `Country` | nvarchar | 3 | Ülke kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PWZAbsEntr` | [`OPWZ`](#opwz) | `PWZAbsEntr` = `IdNumber` |
| `BankKey` | [`DSC1`](#dsc1) | `BankKey` = `AbsEntry` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## PWZ2

Ödeme sihirbazında seçilen ödeme yöntemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Sihirbaz çalıştırmasının iç numarası |
| `PymCode` | nvarchar | 15 | Ödeme yöntemi kodu |
| `PymDisc` | nvarchar | 100 | Ödeme yöntemi açıklaması |
| `PymType` | char | 1 | Yönü (gelen veya giden) |
| `PaymenMean` | char | 1 | Ödeme aracı |
| `BnkAccount` | nvarchar | 15 | Banka ana hesabı |
| `BnkCode` | nvarchar | 30 | Banka kodu |
| `BnkAccNo` | nvarchar | 50 | Banka hesap numarası |
| `MaxIncom` | numeric | 19,6 | En yüksek tahsilat tutarı |
| `MaxOutgo` | numeric | 19,6 | En yüksek ödeme tutarı |
| `Balance` | numeric | 19,6 | Hesabın bakiyesi |
| `ExpectBal` | numeric | 19,6 | Beklenen bakiye |
| `Checked` | char | 1 | Seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `PymCode` | [`OPYM`](#opym) | `PymCode` = `PayMethCod` |
| `BnkAccount` | [`OACT`](01-finans.md#oact) | `BnkAccount` = `AcctCode` |

## PWZ5

Ödeme sihirbazının ödenemeyen belgeleri ve hata nedenleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Sihirbaz çalıştırmasının iç numarası |
| `Object` | nvarchar | 20 | Belgenin nesne türü |
| `InvID` | int |  | Belgenin iç numarası |
| `invNum` | int |  | Belge numarası |
| `InstlmntID` | smallint |  | Taksit numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `Amount` | numeric | 19,6 | Belge tutarı |
| `DueBal` | numeric | 19,6 | Kalan borç |
| `Currency` | nvarchar | 3 | Para birimi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `ValDate` | datetime |  | Vade tarihi |
| `ErrDisc` | nvarchar | 254 | Hata açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## PWZ6

Ödeme sihirbazının seçim ölçütleri

**Birincil anahtar:** `IdEntry`, `CondNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Sihirbaz çalıştırmasının iç numarası |
| `CondNum` | int |  | Ölçüt numarası |
| `SelFldID` | nvarchar | 100 | Ölçüt alanı |
| `FromString` | nvarchar | 200 | Başlangıç değeri (metin) |
| `ToString` | nvarchar | 200 | Bitiş değeri (metin) |
| `FromNumber` | int |  | Başlangıç değeri (sayı) |
| `ToNumber` | int |  | Bitiş değeri (sayı) |
| `FromMoney` | numeric | 19,6 | Başlangıç değeri (tutar) |
| `ToMoney` | numeric | 19,6 | Bitiş değeri (tutar) |
| `FromDate` | datetime |  | Başlangıç değeri (tarih) |
| `ToDate` | datetime |  | Bitiş değeri (tarih) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |

## PWZ7

Ödeme sihirbazında seçilen şubeler

**Birincil anahtar:** `IdNumber`, `BPLId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Sihirbaz çalıştırmasının iç numarası |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdNumber` | [`OPWZ`](#opwz) | `IdNumber` = `IdNumber` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## PYD1

Ödeme koşusunda izin verilen ödeme yöntemleri

**Birincil anahtar:** `PYDCode`, `PYMCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PYDCode` | nvarchar | 20 | Ödeme koşusu kodu |
| `PYMCode` | nvarchar | 15 | Ödeme yöntemi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PYDCode` | [`OPYD`](#opyd) | `PYDCode` = `Code` |
| `PYMCode` | [`OPYM`](#opym) | `PYMCode` = `PayMethCod` |

## PEX1

Ödeme dosyasına aktarılan belge satırları

**Birincil anahtar:** `AbsEntry`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Ödeme sonucunun iç numarası |
| `LineId` | int |  | Satır numarası |
| `PaymWizCod` | int |  | Ödeme sihirbazı numarası |
| `PayRunDate` | datetime |  | Ödeme koşusu tarihi |
| `PaymDocNum` | int |  | Ödeme belgesinin numarası |
| `PaymMethod` | nvarchar | 15 | Ödeme aracı |
| `VendorNum` | nvarchar | 15 | Satıcı kodu |
| `CustNum` | nvarchar | 15 | Müşteri kodu |
| `VendRefNum` | nvarchar | 100 | Satıcı referans numarası |
| `ObjType` | nvarchar | 20 | Ödenen belgenin nesne türü |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPEX`](#opex) | `AbsEntry` = `AbsEntry` |

## PDF3

Ödeme taslağının kredi kartı satırları

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası |
| `LineID` | int |  | Satır numarası |
| `CreditCard` | smallint |  | Kredi kartı türü |
| `CreditAcct` | nvarchar | 15 | Kredi kartı hesabı |
| `VoucherNum` | nvarchar | 20 | Slip numarası |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstDue` | datetime |  | İlk ödeme tarihi |
| `FirstSum` | numeric | 19,6 | İlk ödeme tutarı |
| `AddPmntSum` | numeric | 19,6 | Sonraki ödemelerin tutarı |
| `CreditSum` | numeric | 19,6 | Kart tutarı |
| `CreditCur` | nvarchar | 3 | Para birimi |
| `ConfNum` | nvarchar | 20 | Onay numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |
| `CreditAcct` | [`OACT`](01-finans.md#oact) | `CreditAcct` = `AcctCode` |

## RCT7

Tahsilatın kapattığı belgelerdeki vergi payı

**Birincil anahtar:** `DocNum`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası |
| `LineSeq` | int |  | Satır sırası |
| `InvoiceSeq` | int |  | Kapatılan belge satırının sırası |
| `ValueDate` | datetime |  | Vade tarihi |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |

## VPM7

Ödemenin kapattığı belgelerdeki vergi payı

**Birincil anahtar:** `DocNum`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası |
| `LineSeq` | int |  | Satır sırası |
| `InvoiceSeq` | int |  | Kapatılan belge satırının sırası |
| `ValueDate` | datetime |  | Vade tarihi |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |

## PDF7

Ödeme taslağının kapattığı belgelerdeki vergi payı

**Birincil anahtar:** `DocNum`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası |
| `LineSeq` | int |  | Satır sırası |
| `InvoiceSeq` | int |  | Kapatılan belge satırının sırası |
| `ValueDate` | datetime |  | Vade tarihi |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |
