# Stok ve Depo Modülü

[← Ana sayfa](../README.md) · 87 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OITM`](#oitm) | Kalem (stok) ana verileri: malzeme, hizmet ve duran varlık kartları | 326 |
| [`OITW`](#oitw) | Kalemin depo bazında miktarları ve hesapları (depo bakiyesi) | 75 |
| [`ITW1`](#itw1) | Kalemin depoda sayım döngüsü ayarı | 7 |
| [`OITB`](#oitb) | Kalem grupları | 82 |
| [`OITG`](#oitg) | Kalem özelliklerinin adları | 2 |
| [`OMRC`](#omrc) | Üreticiler | 2 |
| [`OWHS`](#owhs) | Depolar | 103 |
| [`OLCT`](#olct) | Yerler (lokasyonlar) | 10 |
| [`OINM`](#oinm) | Stok hareketleri görünümü (stok defteri) | 21 |
| [`OIVL`](#oivl) | Stok değerleme hareketleri | 26 |
| [`IVL1`](#ivl1) | Stok değerleme katmanları | 8 |
| [`OIVK`](#oivk) | Değerleme katmanlarının sıra numaraları | 4 |
| [`OILM`](#oilm) | Stok hareket günlüğü: hareketin belge ve muhatap bilgileri | 29 |
| [`ILM1`](#ilm1) | Hareket günlüğünün seri/parti ayrıntısı | 5 |
| [`OITL`](#oitl) | Seri/parti hareketleri başlığı | 25 |
| [`ITL1`](#itl1) | Seri/parti hareketlerinin ayrıntısı | 8 |
| [`OBTN`](#obtn) | Parti (lot) kartları | 19 |
| [`OBTQ`](#obtq) | Partilerin depo bazında miktarı | 8 |
| [`OBTW`](#obtw) | Partinin depodaki ek özellikleri | 6 |
| [`OSRN`](#osrn) | Seri numarası kartları | 17 |
| [`OSRQ`](#osrq) | Seri numaralarının depo bazında miktarı | 8 |
| [`OIBT`](#oibt) | Partilerin depo bazında miktarı (eski yapı) | 5 |
| [`OSRI`](#osri) | Seri numaraları (eski yapı) | 6 |
| [`OBIN`](#obin) | Depo raf yerleri | 21 |
| [`OBSL`](#obsl) | Raf yeri alt seviyelerinin değerleri | 5 |
| [`OBFC`](#obfc) | Raf yeri alanlarının ayarı (alt seviye ve özellik adları) | 6 |
| [`OBAT`](#obat) | Raf yeri özelliklerinin değerleri | 4 |
| [`OIBQ`](#oibq) | Kalemin raf bazında miktarı | 7 |
| [`OBBQ`](#obbq) | Partinin raf bazında miktarı | 6 |
| [`OSBQ`](#osbq) | Seri numarasının raf bazında miktarı | 6 |
| [`OINC`](#oinc) | Stok sayım belgesi başlığı | 17 |
| [`INC1`](#inc1) | Stok sayım belgesi satırları | 25 |
| [`INC2`](#inc2) | Sayım satırının ölçü birimi ayrıntısı | 8 |
| [`INC3`](#inc3) | Sayım satırının seri/parti ayrıntısı | 8 |
| [`OIQR`](#oiqr) | Stok sayım farkı kaydı (stok kaydetme) başlığı | 21 |
| [`IQR1`](#iqr1) | Stok sayım farkı satırları | 19 |
| [`OIQI`](#oiqi) | Stok açılış bakiyesi belgesi başlığı | 15 |
| [`IQI1`](#iqi1) | Stok açılış bakiyesi satırları | 13 |
| [`OMRV`](#omrv) | Stok yeniden değerleme başlığı | 17 |
| [`MRV1`](#mrv1) | Stok yeniden değerleme satırları | 16 |
| [`MRV2`](#mrv2) | Yeniden değerlemenin FIFO katmanları | 9 |
| [`OPKL`](#opkl) | Ayırma (toplama) listesi başlığı | 10 |
| [`PKL1`](#pkl1) | Ayırma listesi satırları | 8 |
| [`PKL2`](#pkl2) | Ayırma satırının raf ve seri/parti ayrıntısı | 9 |
| [`OBCD`](#obcd) | Barkodlar | 5 |
| [`OUOM`](#ouom) | Ölçü birimleri | 10 |
| [`OUGP`](#ougp) | Ölçü birimi grupları | 5 |
| [`UGP1`](#ugp1) | Ölçü birimi grubunun çevrimleri | 6 |
| [`OLGT`](#olgt) | Uzunluk birimleri | 5 |
| [`OWGT`](#owgt) | Ağırlık birimleri | 4 |
| [`ITM2`](#itm2) | Kalemin satıcıları | 2 |
| [`ITM4`](#itm4) | Kalemin ölçü birimine göre paketleri | 10 |
| [`ITM12`](#itm12) | Kalemin ölçü birimi bazında ölçü ve ağırlıkları | 10 |
| [`OPKG`](#opkg) | Paket türleri | 7 |
| [`OALI`](#oali) | Alternatif kalemler | 4 |
| [`OSCN`](#oscn) | Muhatap katalog numaraları | 5 |
| [`OCYC`](#ocyc) | Tekrar döngüleri (sayım, MRP gibi) | 9 |
| [`OCCS`](#occs) | Depo sayım döngüsü ayarı | 3 |
| [`INC4`](#inc4) | Stok sayımında ekip hâlinde sayanlar | 6 |
| [`INC8`](#inc8) | Stok sayımında bireysel sayanlar | 6 |
| [`INC5`](#inc5) | Stok sayımında ekip hâlinde sayılan miktarlar | 4 |
| [`INC9`](#inc9) | Stok sayımında bireysel sayılan miktarlar | 4 |
| [`INC6`](#inc6) | Stok sayımında ekip hâlinde sayılan miktarların ölçü birimi ayrıntısı | 6 |
| [`INC10`](#inc10) | Stok sayımında bireysel sayılan miktarların ölçü birimi ayrıntısı | 6 |
| [`INC7`](#inc7) | Stok sayımında ekip hâlinde sayılan seri ve partiler | 8 |
| [`INC11`](#inc11) | Stok sayımında bireysel sayılan seri ve partiler | 8 |
| [`INC12`](#inc12) | Stok sayımında ilişkili belge referansları | 8 |
| [`OICD`](#oicd) | Stok sayım taslakları | 17 |
| [`ICD1`](#icd1) | Stok sayım taslağı satırları | 16 |
| [`OIPD`](#oipd) | Stok sayım farkı taslakları | 17 |
| [`IPD1`](#ipd1) | Stok sayım farkı taslakları: satırlar | 16 |
| [`OIOD`](#oiod) | Açılış stoku taslakları | 17 |
| [`IOD1`](#iod1) | Açılış stoku taslakları: satırlar | 16 |
| [`IQR2`](#iqr2) | Sayım farkı kaydının ölçü birimi ayrıntısı | 8 |
| [`IQR3`](#iqr3) | Sayım farkı kaydının seri ve parti ayrıntısı | 7 |
| [`IQI2`](#iqi2) | Açılış stokunun seri ve parti ayrıntısı | 7 |
| [`CCS1`](#ccs1) | Dönemsel sayım planının depo bazındaki ayarları ve sıradaki sayım tarihi | 9 |
| [`OIGW`](#oigw) | Kalem grubunun depodaki varsayılan rafı | 7 |
| [`IVL2`](#ivl2) | Üretimde kullanılan bileşenlerin stok değerleme ayrıntısı | 14 |
| [`OSRW`](#osrw) | Seri numarasının depodaki ek özellikleri | 7 |
| [`OBTL`](#obtl) | Raf hareketleri: stok hareketinin raf bazında ayrıntısı | 6 |
| [`MRV3`](#mrv3) | Stok yeniden değerlemenin seri ve parti ayrıntısı | 12 |
| [`OBVL`](#obvl) | Seri ve parti değerleme kayıtları (seri/parti maliyet yöntemi) | 17 |
| [`ODBN`](#odbn) | Taslak belgelerdeki parti kartları | 13 |
| [`ODSN`](#odsn) | Taslak belgelerdeki seri numarası kartları | 13 |
| [`ITM10`](#itm10) | Kalemin Intrastat bilgileri (AB ticaret bildirimi) | 10 |
| [`ODMC`](#odmc) | Gelişmiş hesap belirlemede kullanılan ölçütler (stok) | 7 |

## OITM

Kalem (stok) ana verileri: malzeme, hizmet ve duran varlık kartları

> `OnHand`, `IsCommited` ve `OnOrder` bütün depoların toplamıdır. Depo bazında miktar `OITW` tablosundadır.

> Kullanılabilir miktar: `OnHand - IsCommited + OnOrder`.

**Birincil anahtar:** `ItemCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `FrgnName` | nvarchar | 100 | Yabancı dildeki ad |
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `ItemType` | char | 1 | Kart türü (I: Kalem, L: İşçilik, T: Seyahat, F: Duran varlık) |
| `CodeBars` | nvarchar | 254 | Varsayılan barkod |
| `InvntItem` | char | 1 | Stok kalemi mi (Y: Evet, N: Hayır) |
| `SellItem` | char | 1 | Satış kalemi mi (Y: Evet, N: Hayır) |
| `PrchseItem` | char | 1 | Satın alma kalemi mi (Y: Evet, N: Hayır) |
| `OnHand` | numeric | 19,6 | Eldeki miktar (bütün depolar) |
| `IsCommited` | numeric | 19,6 | Müşteri siparişine ve üretime ayrılan miktar |
| `OnOrder` | numeric | 19,6 | Satıcıdan ve üretimden beklenen miktar |
| `AvgPrice` | numeric | 19,6 | Birim maliyet |
| `StockValue` | numeric | 19,6 | Toplam stok değeri |
| `LastPurPrc` | numeric | 19,6 | Son satın alma fiyatı |
| `LastPurCur` | nvarchar | 3 | Son satın alma fiyatının para birimi |
| `LastPurDat` | datetime |  | Son satın alma tarihi |
| `LstEvlPric` | numeric | 19,6 | Son hesaplanan maliyet |
| `LstEvlDate` | datetime |  | Son maliyet hesaplama tarihi |
| `EvalSystem` | char | 1 | Maliyet yöntemi (A: Hareketli ortalama, F: FIFO, S: Standart, B: Seri/parti) |
| `ByWh` | char | 1 | Stok seviyeleri depo bazında mı yönetiliyor (Y: Evet, N: Hayır) |
| `GLMethod` | char | 1 | Muhasebe hesabı nereden alınacak (W: Depo, C: Kalem grubu, L: Kalem) |
| `ManBtchNum` | char | 1 | Parti takibi var mı (Y: Evet, N: Hayır) |
| `ManSerNum` | char | 1 | Seri numarası takibi var mı (Y: Evet, N: Hayır) |
| `MngMethod` | char | 1 | Seri/parti yönetim yöntemi (A: Her işlemde, R: Yalnızca çıkışta) |
| `DfltWH` | nvarchar | 8 | Varsayılan depo |
| `CardCode` | nvarchar | 15 | Tercih edilen satıcı |
| `SuppCatNum` | nvarchar | 50 | Üreticinin katalog numarası |
| `FirmCode` | smallint |  | Üretici numarası |
| `VatGourpSa` | nvarchar | 8 | Satış KDV grubu |
| `VatGroupPu` | nvarchar | 8 | Satın alma KDV grubu |
| `VATLiable` | char | 1 | Vergiye tabi mi (Y: Evet, N: Hayır) |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `InvntryUom` | nvarchar | 100 | Stok ölçü birimi adı |
| `SalUnitMsr` | nvarchar | 100 | Satış ölçü birimi adı |
| `NumInSale` | numeric | 19,6 | Satış birimindeki stok birimi sayısı |
| `SalPackMsr` | nvarchar | 30 | Satış paketi adı |
| `SalPackUn` | numeric | 19,6 | Satış paketindeki miktar |
| `BuyUnitMsr` | nvarchar | 100 | Satın alma ölçü birimi adı |
| `NumInBuy` | numeric | 19,6 | Satın alma birimindeki stok birimi sayısı |
| `UgpEntry` | int |  | Ölçü birimi grubunun iç numarası |
| `IUoMEntry` | int |  | Stok ölçü biriminin iç numarası |
| `SUoMEntry` | int |  | Satış ölçü biriminin iç numarası |
| `PUoMEntry` | int |  | Satın alma ölçü biriminin iç numarası |
| `MinLevel` | numeric | 19,6 | En düşük stok seviyesi |
| `MaxLevel` | numeric | 19,6 | En yüksek stok seviyesi |
| `ReorderQty` | numeric | 19,6 | Yeniden sipariş miktarı |
| `PlaningSys` | char | 1 | Planlama yöntemi (M: MRP, N: Yok) |
| `PrcrmntMtd` | char | 1 | Tedarik yöntemi (B: Satın alma, M: Üretim) |
| `OrdrMulti` | numeric | 19,6 | Sipariş katı |
| `MinOrdrQty` | numeric | 19,6 | En düşük sipariş miktarı |
| `LeadTime` | int |  | Tedarik süresi (gün) |
| `OrdrIntrvl` | smallint |  | Sipariş aralığı |
| `TreeType` | char | 1 | Reçete türü (N: Reçete yok, P: Üretim, S: Satış, A: Montaj, T: Şablon) |
| `IssueMthd` | char | 1 | Üretime çıkış yöntemi (M: Elle, B: Otomatik düşüm) |
| `Phantom` | char | 1 | Hayali kalem mi (Y: Evet, N: Hayır) |
| `CstGrpCode` | smallint |  | Gümrük grubu |
| `CountryOrg` | nvarchar | 3 | Menşe ülke |
| `ShipType` | smallint |  | Sevkiyat türü |
| `SWeight1` | numeric | 19,6 | Satış birimi ağırlığı |
| `SVolume` | numeric | 19,6 | Satış birimi hacmi |
| `SLength1` | numeric | 19,6 | Satış birimi uzunluğu |
| `SWidth1` | numeric | 19,6 | Satış birimi genişliği |
| `SHeight1` | numeric | 19,6 | Satış birimi yüksekliği |
| `AssetItem` | char | 1 | Duran varlık mı (Y: Evet, N: Hayır) |
| `AssetClass` | nvarchar | 20 | Duran varlık sınıfı |
| `AssetGroup` | nvarchar | 15 | Duran varlık grubu |
| `InventryNo` | nvarchar | 12 | Duran varlık envanter numarası |
| `AssetSerNo` | nvarchar | 32 | Duran varlık seri numarası |
| `Employee` | int |  | Duran varlığı kullanan çalışan |
| `Technician` | int |  | Sorumlu teknisyen |
| `Location` | int |  | Bulunduğu yer |
| `CapDate` | datetime |  | Aktifleştirme tarihi |
| `validFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `validFrom` | datetime |  | Etkin dönemin başı |
| `validTo` | datetime |  | Etkin dönemin sonu |
| `frozenFor` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `frozenFrom` | datetime |  | Pasif dönemin başı |
| `QryGroup1` | char | 1 | 1 numaralı özellik işaretli mi (Y/N); 64'e kadar devam eder |
| `SWW` | nvarchar | 16 | Ek tanımlayıcı |
| `UserText` | ntext |  | Notlar |
| `PicturName` | nvarchar | 200 | Resim dosyası |
| `NoDiscount` | char | 1 | İndirim uygulanmasın mı (Y: Evet, N: Hayır) |
| `Deleted` | char | 1 | Silinme işareti |
| `Series` | int |  | Numara serisi |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `DocEntry` | int |  | Kaydın iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `IncomeAcct` | nvarchar | 15 | Gelir hesabı |
| `ExmptIncom` | nvarchar | 15 | Vergiden muaf gelir hesabı |
| `CustomPer` | numeric | 19,6 | Gümrük oranı (%) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `MnufctTime` | int |  | Üretim süresi (gün) |
| `WholSlsTax` | char | 1 | Toptan satış vergi oranı (%) |
| `RetilrTax` | char | 1 | Perakende satış vergi oranı (%) |
| `SpcialDisc` | numeric | 19,6 | Özel indirim (%) |
| `DscountCod` | smallint |  | İndirim kodu |
| `TrackSales` | char | 1 | Satışı izleniyor mu |
| `Consig` | numeric | 19,6 | Konsinye miktar |
| `QueryGroup` | int |  | Özelliklerin birleşik değeri |
| `Counted` | numeric | 19,6 | Sayılan miktar |
| `OpenBlnc` | numeric | 19,6 | Açılış stoku |
| `FREE` | char | 1 | Bedelsiz mi |
| `Transfered` | char | 1 | Sonraki yıla aktarıldı mı (Y: Evet, N: Hayır) |
| `BlncTrnsfr` | char | 1 | Bakiye sonraki yıla aktarıldı mı |
| `SerialNum` | nvarchar | 17 | Seri numarası (metin) |
| `CommisPcnt` | numeric | 19,6 | Kalem komisyon oranı (%) |
| `CommisSum` | numeric | 19,6 | Kalem komisyon tutarı |
| `CommisGrp` | smallint |  | Komisyon grubu |
| `TreeQty` | numeric | 19,6 | Reçetedeki üretim miktarı |
| `ExitCur` | nvarchar | 3 | Çıkış fiyatının para birimi |
| `ExitPrice` | numeric | 19,6 | Çıkış fiyatı |
| `ExitWH` | nvarchar | 8 | Çıkış deposu |
| `WasCounted` | char | 1 | Sayıldı mı (Y: Evet, N: Hayır) |
| `SHght1Unit` | smallint |  | Satış birimi yüksekliği 1'in birimi |
| `SHeight2` | numeric | 19,6 | Satış birimi yüksekliği 2 |
| `SHght2Unit` | smallint |  | Satış birimi yüksekliği 2'nin birimi |
| `SWdth1Unit` | smallint |  | Satış birimi genişliği 1'in birimi |
| `SWidth2` | numeric | 19,6 | Satış birimi genişliği 2 |
| `SWdth2Unit` | smallint |  | Satış birimi genişliği 2'nin birimi |
| `SLen1Unit` | smallint |  | Satış birimi uzunluğu 1'in birimi |
| `Slength2` | numeric | 19,6 | Satış birimi uzunluğu 2 |
| `SLen2Unit` | smallint |  | Satış birimi uzunluğu 2'nin birimi |
| `SVolUnit` | smallint |  | Satış birimi hacminin birimi |
| `SWght1Unit` | smallint |  | Satış birimi ağırlığı 1'in birimi |
| `SWeight2` | numeric | 19,6 | Satış birimi ağırlığı 2 |
| `SWght2Unit` | smallint |  | Satış birimi ağırlığı 2'nin birimi |
| `BHeight1` | numeric | 19,6 | Alış birimi yüksekliği 1 |
| `BHght1Unit` | smallint |  | Alış birimi yüksekliği 1'in birimi |
| `BHeight2` | numeric | 19,6 | Alış birimi yüksekliği 2 |
| `BHght2Unit` | smallint |  | Alış birimi yüksekliği 2'nin birimi |
| `BWidth1` | numeric | 19,6 | Alış birimi genişliği 1 |
| `BWdth1Unit` | smallint |  | Alış birimi genişliği 1'in birimi |
| `BWidth2` | numeric | 19,6 | Alış birimi genişliği 2 |
| `BWdth2Unit` | smallint |  | Alış birimi genişliği 2'nin birimi |
| `BLength1` | numeric | 19,6 | Alış birimi uzunluğu 1 |
| `BLen1Unit` | smallint |  | Alış birimi uzunluğu 1'in birimi |
| `Blength2` | numeric | 19,6 | Alış birimi uzunluğu 2 |
| `BLen2Unit` | smallint |  | Alış birimi uzunluğu 2'nin birimi |
| `BVolume` | numeric | 19,6 | Alış birimi hacmi |
| `BVolUnit` | smallint |  | Alış birimi hacminin birimi |
| `BWeight1` | numeric | 19,6 | Alış birimi ağırlığı 1 |
| `BWght1Unit` | smallint |  | Alış birimi ağırlığı 1'in birimi |
| `BWeight2` | numeric | 19,6 | Alış birimi ağırlığı 2 |
| `BWght2Unit` | smallint |  | Alış birimi ağırlığı 2'nin birimi |
| `FixCurrCms` | nvarchar | 3 | Sabit komisyonun para birimi |
| `LstSalDate` | datetime |  | Son satış tarihi |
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
| `ExportCode` | nvarchar | 20 | Dışa aktarma kodu |
| `SalFactor1` | numeric | 19,6 | Satış miktarı çarpanı 1 |
| `SalFactor2` | numeric | 19,6 | Satış miktarı çarpanı 2 |
| `SalFactor3` | numeric | 19,6 | Satış miktarı çarpanı 3 |
| `SalFactor4` | numeric | 19,6 | Satış miktarı çarpanı 4 |
| `PurFactor1` | numeric | 19,6 | Alış miktarı çarpanı 1 |
| `PurFactor2` | numeric | 19,6 | Alış miktarı çarpanı 2 |
| `PurFactor3` | numeric | 19,6 | Alış miktarı çarpanı 3 |
| `PurFactor4` | numeric | 19,6 | Alış miktarı çarpanı 4 |
| `SalFormula` | nvarchar | 40 | Satış miktarı formülü |
| `PurFormula` | nvarchar | 40 | Alış miktarı formülü |
| `PurPackMsr` | nvarchar | 30 | Alış paketinin birimi |
| `PurPackUn` | numeric | 19,6 | Alış paketindeki miktar |
| `SCNCounter` | smallint |  | Katalog numarası sayacı (teknik) |
| `ManOutOnly` | char | 1 | Seri numarası yalnızca çıkışta mı izleniyor |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `frozenTo` | datetime |  | Pasif dönemin sonu |
| `BlockOut` | char | 1 | Çıkışta seri numarası zorunlu mu |
| `ValidComm` | nvarchar | 30 | Etkin olma açıklaması |
| `FrozenComm` | nvarchar | 30 | Pasif olma açıklaması |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `ExpensAcct` | nvarchar | 15 | Gider hesabı |
| `FrgnInAcct` | nvarchar | 15 | Yurt dışı gelir hesabı |
| `ECInAcct` | nvarchar | 15 | AB gelir hesabı |
| `FrgnExpAcc` | nvarchar | 15 | Yurt dışı gider hesabı |
| `ECExpAcc` | nvarchar | 15 | AB gider hesabı |
| `TaxType` | char | 1 | Vergi türü |
| `WarrntTmpl` | nvarchar | 20 | Garanti (sözleşme) şablonu |
| `BaseUnit` | nvarchar | 20 | Temel birim adı |
| `FREE1` | char | 1 | Verim (%) |
| `PricingPrc` | numeric | 19,6 | Fiyatlandırma oranı (%) |
| `ReorderPnt` | numeric | 19,6 | Yeniden sipariş noktası |
| `IndirctTax` | char | 1 | Dolaylı vergiye tabi mi |
| `TaxCodeAR` | nvarchar | 8 | Satış vergi kodu |
| `TaxCodeAP` | nvarchar | 8 | Satın alma vergi kodu |
| `OSvcCode` | int |  | Verilen hizmet kodu (Brezilya) |
| `ISvcCode` | int |  | Alınan hizmet kodu (Brezilya) |
| `ServiceGrp` | int |  | Hizmet grubu (Brezilya) |
| `NCMCode` | int |  | Mal sınıfı kodu (Brezilya, NCM) |
| `MatType` | nvarchar | 3 | Malzeme türü (Brezilya) |
| `MatGrp` | int |  | Malzeme grubu (Brezilya) |
| `ProductSrc` | nvarchar | 2 | Ürünün kaynağı (Brezilya) |
| `ServiceCtg` | int |  | Hizmet kategorisi (Hindistan) |
| `ItemClass` | char | 1 | Hizmet mi, malzeme mi |
| `Excisable` | char | 1 | Özel tüketim vergisine tabi mi (Hindistan) |
| `ChapterID` | int |  | Gümrük tarife bölümü (Hindistan) |
| `NotifyASN` | nvarchar | 40 | Muafiyet bildirimi sıra numarası (Hindistan) |
| `ProAssNum` | nvarchar | 20 | Geçici değerleme numarası (Hindistan) |
| `AssblValue` | numeric | 19,6 | Vergiye esas değer (Hindistan) |
| `DNFEntry` | int |  | DNF kodunun iç numarası (Brezilya) |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `Spec` | nvarchar | 30 | Kalem özelliği |
| `TaxCtg` | nvarchar | 4 | Vergi kategorisi |
| `Number` | int |  | Numara |
| `FuelCode` | int |  | Yakıt kodu (Brezilya) |
| `BeverTblC` | nvarchar | 2 | İçecek tablosu kodu (Brezilya) |
| `BeverGrpC` | nvarchar | 2 | İçecek grubu kodu (Brezilya) |
| `BeverTM` | int |  | İçecek markası (Brezilya) |
| `Attachment` | ntext |  | Ek dosya yolu |
| `ToleranDay` | int |  | Tolerans günü |
| `IssuePriBy` | smallint |  | Çıkış önceliği (seri/parti veya raf) |
| `StatAsset` | char | 1 | Varlık şirkete mi ait |
| `Cession` | char | 1 | Bedelsiz kullanıma mı verildi |
| `DeacAftUL` | char | 1 | Faydalı ömür bitince pasif olsun mu |
| `AsstStatus` | char | 1 | Duran varlığın durumu (yeni, etkin veya pasif gibi) |
| `AcqDate` | datetime |  | Alış tarihi |
| `RetDate` | datetime |  | Elden çıkarma tarihi |
| `GLPickMeth` | char | 1 | Muhasebe hesabını seçme yöntemi |
| `MgrByQty` | char | 1 | Varlık miktarla mı yönetiliyor |
| `AssetRmk1` | nvarchar | 100 | Varlık açıklaması 1 |
| `AssetRmk2` | nvarchar | 100 | Varlık açıklaması 2 |
| `AssetAmnt1` | numeric | 19,6 | Varlık tutarı 1 |
| `AssetAmnt2` | numeric | 19,6 | Varlık tutarı 2 |
| `DeprGroup` | nvarchar | 15 | Amortisman grubu |
| `CntUnitMsr` | nvarchar | 100 | Sayım ölçü birimi adı |
| `NumInCnt` | numeric | 19,6 | Sayım birimindeki stok birimi sayısı |
| `INUoMEntry` | int |  | Sayım ölçü biriminin iç numarası |
| `OneBOneRec` | char | 1 | Her girişte ayrı parti mi açılsın |
| `RuleCode` | nvarchar | 2 | Kontrol kuralı kodu |
| `ScsCode` | nvarchar | 10 | Standart mal sınıfı kodu |
| `SpProdType` | nvarchar | 2 | Özel ürün türü |
| `IWeight1` | numeric | 19,6 | Stok birimi ağırlığı 1 |
| `IWght1Unit` | smallint |  | Stok birimi ağırlığı 1'in birimi |
| `IWeight2` | numeric | 19,6 | Stok birimi ağırlığı 2 |
| `IWght2Unit` | smallint |  | Stok birimi ağırlığı 2'nin birimi |
| `CompoWH` | char | 1 | Üretim bileşenlerinin alınacağı depo |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `VirtAstItm` | char | 1 | Sanal duran varlık mı |
| `SouVirAsst` | nvarchar | 50 | Kaynak sanal duran varlık |
| `InCostRoll` | char | 1 | Üretim maliyeti toplamına girsin mi |
| `PrdStdCst` | numeric | 19,6 | Üretim standart maliyeti |
| `EnAstSeri` | char | 1 | Duran varlıkta seri numarası zorunlu mu |
| `LinkRsc` | nvarchar | 50 | Bağlı üretim kaynağı |
| `OnHldPert` | numeric | 19,6 | Bekletilen yatırım malı vergisi oranı (Hindistan) |
| `onHldLimt` | numeric | 19,6 | Bekletilen yatırım malı vergisi sınırı (Hindistan) |
| `PriceUnit` | int |  | Fiyatın geçerli olduğu ölçü birimi |
| `GSTRelevnt` | char | 1 | Mal ve hizmet vergisine tabi mi (Hindistan) |
| `SACEntry` | int |  | Hizmet hesap kodunun iç numarası (Hindistan) |
| `GstTaxCtg` | char | 1 | Mal ve hizmet vergisi sınıfı (Hindistan) |
| `AssVal4WTR` | numeric | 19,6 | Transferde vergiye esas değer (Hindistan) |
| `ExcImpQUoM` | int |  | İthal miktarın ölçü birimi |
| `ExcFixAmnt` | numeric | 19,6 | Sabit özel tüketim vergisi tutarı |
| `ExcRate` | numeric | 19,6 | Özel tüketim vergisi oranı (%) |
| `SOIExc` | char | 1 | İthalat beyanında özel tüketim vergisine tabi mi |
| `TNVED` | nvarchar | 10 | Gümrük mal kodu (Rusya) |
| `Imported` | char | 1 | İthal kalem mi |
| `AutoBatch` | char | 1 | Parti numarası kendiliğinden mi verilsin |
| `CstmActing` | char | 1 | Vergiyi alıcı mı hesaplıyor |
| `DataVers` | int |  | Veri sürümü (teknik) |
| `LegalText` | nvarchar |  | Yasal metin |
| `QRCodeSrc` | ntext |  | Karekodun kaynak metni |
| `Traceable` | char |  | İzlenebilir ürün mü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItmsGrpCod` | [`OITB`](#oitb) | `ItmsGrpCod` = `ItmsGrpCod` |
| `LastPurCur` | [`OCRN`](01-finans.md#ocrn) | `LastPurCur` = `CurrCode` |
| `DfltWH` | [`OWHS`](#owhs) | `DfltWH` = `WhsCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `FirmCode` | [`OMRC`](#omrc) | `FirmCode` = `FirmCode` |
| `VatGourpSa` | [`OVTG`](11-vergi.md#ovtg) | `VatGourpSa` = `Code` |
| `VatGroupPu` | [`OVTG`](11-vergi.md#ovtg) | `VatGroupPu` = `Code` |
| `UgpEntry` | [`OUGP`](#ougp) | `UgpEntry` = `UgpEntry` |
| `IUoMEntry` | [`OUOM`](#ouom) | `IUoMEntry` = `UomEntry` |
| `CstGrpCode` | [`OARG`](12-ithalat.md#oarg) | `CstGrpCode` = `CstGrpCode` |
| `ShipType` | [`OSHP`](02-is-ortaklari.md#oshp) | `ShipType` = `TrnspCode` |
| `AssetClass` | [`OACS`](10-duran-varlik.md#oacs) | `AssetClass` = `Code` |
| `AssetGroup` | [`OAGS`](10-duran-varlik.md#oags) | `AssetGroup` = `Code` |
| `Employee` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `Employee` = `empID` |
| `Location` | [`OLCT`](#olct) | `Location` = `Code` |
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## OITW

Kalemin depo bazında miktarları ve hesapları (depo bakiyesi)

> Her kalem için her depoda bir satır vardır; miktarı sıfır olanları ayrıca eleyin.

**Birincil anahtar:** `ItemCode`, `WhsCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `OnHand` | numeric | 19,6 | Eldeki miktar |
| `IsCommited` | numeric | 19,6 | Ayrılan miktar |
| `OnOrder` | numeric | 19,6 | Beklenen miktar |
| `AvgPrice` | numeric | 19,6 | Depodaki birim maliyet |
| `StockValue` | numeric | 19,6 | Depodaki stok değeri |
| `MinStock` | numeric | 19,6 | En düşük stok |
| `MaxStock` | numeric | 19,6 | En yüksek stok |
| `MinOrder` | numeric | 19,6 | En düşük sipariş miktarı |
| `Counted` | numeric | 19,6 | Sayılan miktar |
| `WasCounted` | char | 1 | Sayıldı mı (Y: Evet, N: Hayır) |
| `Consig` | numeric | 19,6 | Konsinye miktar |
| `Locked` | char | 1 | Kalem bu depoda kilitli mi (Y: Evet, N: Hayır) |
| `BalInvntAc` | nvarchar | 15 | Stok hesabı |
| `SaleCostAc` | nvarchar | 15 | Satılan malın maliyeti hesabı |
| `TransferAc` | nvarchar | 15 | Dağıtım hesabı |
| `RevenuesAc` | nvarchar | 15 | Gelir hesabı |
| `VarianceAc` | nvarchar | 15 | Sapma hesabı |
| `PriceDifAc` | nvarchar | 15 | Fiyat farkı hesabı |
| `ReturnAc` | nvarchar | 15 | Satış iade hesabı |
| `ExpensesAc` | nvarchar | 15 | Gider hesabı |
| `DftBinAbs` | int |  | Varsayılan raf yerinin iç numarası |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `DecreasAc` | nvarchar | 15 | Stok azalış karşı hesabı |
| `IncreasAc` | nvarchar | 15 | Stok artış karşı hesabı |
| `EURevenuAc` | nvarchar | 15 | AB gelir hesabı |
| `EUExpensAc` | nvarchar | 15 | AB gider hesabı |
| `FrRevenuAc` | nvarchar | 15 | Yurt dışı gelir hesabı |
| `FrExpensAc` | nvarchar | 15 | Yurt dışı gider hesabı |
| `ExmptIncom` | nvarchar | 15 | Vergiden muaf gelir hesabı |
| `ExchangeAc` | nvarchar | 15 | Kur farkı hesabı |
| `BalanceAcc` | nvarchar | 15 | Mal ara (takas) hesabı |
| `PurchaseAc` | nvarchar | 15 | Satın alma hesabı |
| `PAReturnAc` | nvarchar | 15 | Satın alma iade hesabı |
| `PurchOfsAc` | nvarchar | 15 | Satın alma karşı hesabı |
| `ShpdGdsAct` | nvarchar | 15 | Sevk edilen mallar hesabı |
| `VatRevAct` | nvarchar | 15 | Gelirdeki KDV hesabı |
| `DecresGlAc` | nvarchar | 15 | Stok azalış ana hesabı |
| `IncresGlAc` | nvarchar | 15 | Stok artış ana hesabı |
| `StokRvlAct` | nvarchar | 15 | Stok enflasyon düzeltme hesabı |
| `StkOffsAct` | nvarchar | 15 | Stok enflasyon karşı hesabı |
| `WipAcct` | nvarchar | 15 | Yarı mamul (üretim) hesabı |
| `WipVarAcct` | nvarchar | 15 | Üretim fark hesabı |
| `CostRvlAct` | nvarchar | 15 | Maliyet enflasyon düzeltme hesabı |
| `CstOffsAct` | nvarchar | 15 | Maliyet enflasyon karşı hesabı |
| `ExpClrAct` | nvarchar | 15 | Gider ara hesabı |
| `ExpOfstAct` | nvarchar | 15 | Gider karşı hesabı |
| `Object` | nvarchar | 20 | Nesne türü kodu |
| `logInstanc` | int |  | Geçmiş kaydı numarası |
| `createDate` | datetime |  | Oluşturulma tarihi |
| `userSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `updateDate` | datetime |  | Son değişiklik tarihi |
| `ARCMAct` | nvarchar | 15 | Satış alacak dekontu hesabı |
| `ARCMFrnAct` | nvarchar | 15 | Satış alacak dekontu hesabı (yurt dışı) |
| `ARCMEUAct` | nvarchar | 15 | Satış alacak dekontu hesabı (AB) |
| `ARCMExpAct` | nvarchar | 15 | Vergiden muaf alacak dekontu hesabı |
| `APCMAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı |
| `APCMFrnAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı (yurt dışı) |
| `APCMEUAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı (AB) |
| `RevRetAct` | nvarchar | 15 | Satış iade gelir hesabı |
| `NegStckAct` | nvarchar | 15 | Eksi stok düzeltme hesabı |
| `StkInTnAct` | nvarchar | 15 | Yoldaki mal hesabı |
| `PurBalAct` | nvarchar | 15 | Satın alma bakiye hesabı |
| `WhICenAct` | nvarchar | 15 | Giriş CENVAT hesabı (Hindistan) |
| `WhOCenAct` | nvarchar | 15 | Çıkış CENVAT hesabı (Hindistan) |
| `WipOffset` | nvarchar | 15 | Üretim karşı kâr/zarar hesabı |
| `StockOffst` | nvarchar | 15 | Stok karşı kâr/zarar hesabı |
| `DftBinEnfd` | char | 1 | Varsayılan raf zorunlu mu |
| `Freezed` | char | 1 | Sayım için donduruldu mu (Y: Evet, N: Hayır) |
| `FreezeDoc` | int |  | Donduran sayım belgesinin iç numarası |
| `FreeChrgSA` | nvarchar | 15 | Bedelsiz satış hesabı |
| `FreeChrgPU` | nvarchar | 15 | Bedelsiz satın alma hesabı |
| `IndEscala` | char |  | Üretim ölçeği göstergesi (Brezilya) |
| `CNJPMan` | nvarchar |  | Üreticinin vergi numarası (Brezilya) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `BalInvntAc` | [`OACT`](01-finans.md#oact) | `BalInvntAc` = `AcctCode` |
| `DftBinAbs` | [`OBIN`](#obin) | `DftBinAbs` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## ITW1

Kalemin depoda sayım döngüsü ayarı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `CycleCode` | smallint |  | Sayım döngüsü |
| `Alert` | char | 1 | Uyarı verilsin mi (Y: Evet, N: Hayır) |
| `NextDate` | datetime |  | Sonraki sayım tarihi |
| `DestUser` | smallint |  | Uyarılacak kullanıcı |
| `BinAbs` | int |  | Raf yerinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `CycleCode` | [`OCYC`](#ocyc) | `CycleCode` = `Code` |
| `DestUser` | [`OUSR`](17-yonetim.md#ousr) | `DestUser` = `USERID` |
| `BinAbs` | [`OBIN`](#obin) | `BinAbs` = `AbsEntry` |

## OITB

Kalem grupları

**Birincil anahtar:** `ItmsGrpCod`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `ItmsGrpNam` | nvarchar | 20 | Kalem grubu adı |
| `InvntSys` | char | 1 | Varsayılan maliyet yöntemi |
| `BalInvntAc` | nvarchar | 15 | Stok hesabı |
| `SaleCostAc` | nvarchar | 15 | Satılan malın maliyeti hesabı |
| `TransferAc` | nvarchar | 15 | Dağıtım hesabı |
| `RevenuesAc` | nvarchar | 15 | Gelir hesabı |
| `ExpensesAc` | nvarchar | 15 | Gider hesabı |
| `ReturnAc` | nvarchar | 15 | Satış iade hesabı |
| `PriceDifAc` | nvarchar | 15 | Fiyat farkı hesabı |
| `PlaningSys` | char | 1 | Planlama yöntemi (M: MRP, N: Yok) |
| `PrcrmntMtd` | char | 1 | Tedarik yöntemi (B: Satın alma, M: Üretim) |
| `LeadTime` | int |  | Tedarik süresi (gün) |
| `MinOrdrQty` | numeric | 19,6 | En düşük sipariş miktarı |
| `CycleCode` | smallint |  | Sayım döngüsü |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `VarianceAc` | nvarchar | 15 | Sapma hesabı |
| `DecreasAc` | nvarchar | 15 | Stok azalış karşı hesabı |
| `IncreasAc` | nvarchar | 15 | Stok artış karşı hesabı |
| `EURevenuAc` | nvarchar | 15 | AB gelir hesabı |
| `EUExpensAc` | nvarchar | 15 | AB gider hesabı |
| `FrRevenuAc` | nvarchar | 15 | Yurt dışı gelir hesabı |
| `FrExpensAc` | nvarchar | 15 | Yurt dışı gider hesabı |
| `ExmptIncom` | nvarchar | 15 | Vergiden muaf gelir hesabı |
| `Alert` | char | 1 | Uyarı verilsin mi |
| `ExchangeAc` | nvarchar | 15 | Kur farkı hesabı |
| `BalanceAcc` | nvarchar | 15 | Mal ara (takas) hesabı |
| `PurchaseAc` | nvarchar | 15 | Satın alma hesabı |
| `PAReturnAc` | nvarchar | 15 | Satın alma iade hesabı |
| `PurchOfsAc` | nvarchar | 15 | Satın alma karşı hesabı |
| `ShpdGdsAct` | nvarchar | 15 | Sevk edilen mallar hesabı |
| `VatRevAct` | nvarchar | 15 | Gelirdeki KDV hesabı |
| `DecresGlAc` | nvarchar | 15 | Stok azalış ana hesabı |
| `IncresGlAc` | nvarchar | 15 | Stok artış ana hesabı |
| `OrdrIntrvl` | smallint |  | Sipariş aralığı |
| `OrdrMulti` | numeric | 19,6 | Sipariş katı |
| `StokRvlAct` | nvarchar | 15 | Stok enflasyon düzeltme hesabı |
| `StkOffsAct` | nvarchar | 15 | Stok enflasyon karşı hesabı |
| `WipAcct` | nvarchar | 15 | Yarı mamul (üretim) hesabı |
| `WipVarAcct` | nvarchar | 15 | Üretim fark hesabı |
| `CostRvlAct` | nvarchar | 15 | Maliyet enflasyon düzeltme hesabı |
| `CstOffsAct` | nvarchar | 15 | Maliyet enflasyon karşı hesabı |
| `ExpClrAct` | nvarchar | 15 | Gider ara hesabı |
| `ExpOfstAct` | nvarchar | 15 | Gider karşı hesabı |
| `Object` | nvarchar | 20 | Nesne türü kodu |
| `logInstanc` | int |  | Geçmiş kaydı numarası |
| `createDate` | datetime |  | Oluşturulma tarihi |
| `userSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `updateDate` | datetime |  | Son değişiklik tarihi |
| `ARCMAct` | nvarchar | 15 | Satış alacak dekontu hesabı |
| `ARCMFrnAct` | nvarchar | 15 | Satış alacak dekontu hesabı (yurt dışı) |
| `ARCMEUAct` | nvarchar | 15 | Satış alacak dekontu hesabı (AB) |
| `ARCMExpAct` | nvarchar | 15 | Vergiden muaf alacak dekontu hesabı |
| `APCMAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı |
| `APCMFrnAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı (yurt dışı) |
| `APCMEUAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı (AB) |
| `RevRetAct` | nvarchar | 15 | Satış iade gelir hesabı |
| `ItemClass` | char | 1 | Hizmet mi, malzeme mi |
| `OSvcCode` | int |  | Verilen hizmet kodu (Brezilya) |
| `ISvcCode` | int |  | Alınan hizmet kodu (Brezilya) |
| `ServiceGrp` | int |  | Hizmet grubu (Brezilya) |
| `NCMCode` | int |  | Mal sınıfı kodu (Brezilya, NCM) |
| `MatType` | nvarchar | 3 | Malzeme türü (Brezilya) |
| `MatGrp` | int |  | Malzeme grubu (Brezilya) |
| `ProductSrc` | nvarchar | 2 | Ürünün kaynağı (Brezilya) |
| `NegStckAct` | nvarchar | 15 | Eksi stok düzeltme hesabı |
| `StkInTnAct` | nvarchar | 15 | Yoldaki mal hesabı |
| `PurBalAct` | nvarchar | 15 | Satın alma bakiye hesabı |
| `WhICenAct` | nvarchar | 15 | Giriş CENVAT hesabı (Hindistan) |
| `WhOCenAct` | nvarchar | 15 | Çıkış CENVAT hesabı (Hindistan) |
| `WipOffset` | nvarchar | 15 | Üretim karşı kâr/zarar hesabı |
| `StockOffst` | nvarchar | 15 | Stok karşı kâr/zarar hesabı |
| `UgpEntry` | int |  | Ölçü birimi grubunun iç numarası |
| `IUoMEntry` | int |  | Varsayılan stok ölçü biriminin iç numarası |
| `ToleranDay` | int |  | Tolerans günü |
| `RuleCode` | nvarchar | 2 | Kontrol kuralı kodu |
| `CompoWH` | char | 1 | Üretim bileşenlerinin alınacağı depo |
| `FreeChrgSA` | nvarchar | 15 | Bedelsiz satış hesabı |
| `FreeChrgPU` | nvarchar | 15 | Bedelsiz satın alma hesabı |
| `RawMtrl` | char | 1 | Hammadde grubu mu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BalInvntAc` | [`OACT`](01-finans.md#oact) | `BalInvntAc` = `AcctCode` |
| `CycleCode` | [`OCYC`](#ocyc) | `CycleCode` = `Code` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |
| `UgpEntry` | [`OUGP`](#ougp) | `UgpEntry` = `UgpEntry` |

## OITG

Kalem özelliklerinin adları

> `OITM.QryGroup1` ile `QryGroup64` arasındaki alanların anlamı buradadır.

**Birincil anahtar:** `ItmsTypCod`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItmsTypCod` | smallint |  | Özellik numarası (1-64) |
| `ItmsGrpNam` | nvarchar | 50 | Özellik adı |

## OMRC

Üreticiler

**Birincil anahtar:** `FirmCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FirmCode` | smallint |  | Üretici numarası |
| `FirmName` | nvarchar | 30 | Üretici adı |

## OWHS

Depolar

**Birincil anahtar:** `WhsCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `WhsName` | nvarchar | 100 | Depo adı |
| `Location` | int |  | Yer (lokasyon) numarası |
| `Inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `DropShip` | char | 1 | Doğrudan teslimat deposu mu (Y: Evet, N: Hayır) |
| `Nettable` | char | 1 | MRP ihtiyaç hesabında kullanılsın mı (Y: Evet, N: Hayır) |
| `BinActivat` | char | 1 | Raf yönetimi açık mı (Y: Evet, N: Hayır) |
| `DftBinAbs` | int |  | Varsayılan raf yerinin iç numarası |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `Block` | nvarchar | 100 | Mahalle |
| `City` | nvarchar | 100 | Şehir |
| `County` | nvarchar | 100 | İlçe |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `Country` | nvarchar | 3 | Ülke kodu |
| `State` | nvarchar | 3 | İl veya eyalet kodu |
| `BPLid` | int |  | Şube numarası |
| `BalInvntAc` | nvarchar | 15 | Stok hesabı |
| `SaleCostAc` | nvarchar | 15 | Satılan malın maliyeti hesabı |
| `TransferAc` | nvarchar | 15 | Dağıtım hesabı |
| `RevenuesAc` | nvarchar | 15 | Gelir hesabı |
| `ExpensesAc` | nvarchar | 15 | Gider hesabı |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `IntrnalKey` | int |  | Kaydın iç numarası |
| `Grp_Code` | nvarchar | 4 | Grup kodu |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `VarianceAc` | nvarchar | 15 | Sapma hesabı |
| `DecreasAc` | nvarchar | 15 | Stok azalış karşı hesabı |
| `IncreasAc` | nvarchar | 15 | Stok artış karşı hesabı |
| `ReturnAc` | nvarchar | 15 | Satış iade hesabı |
| `EURevenuAc` | nvarchar | 15 | AB gelir hesabı |
| `EUExpensAc` | nvarchar | 15 | AB gider hesabı |
| `FrRevenuAc` | nvarchar | 15 | Yurt dışı gelir hesabı |
| `FrExpensAc` | nvarchar | 15 | Yurt dışı gider hesabı |
| `ExmptIncom` | nvarchar | 15 | Vergiden muaf gelir hesabı |
| `UseTax` | char | 1 | Kullanım vergisine izin var mı (ABD) |
| `PriceDifAc` | nvarchar | 15 | Fiyat farkı hesabı |
| `ExchangeAc` | nvarchar | 15 | Kur farkı hesabı |
| `BalanceAcc` | nvarchar | 15 | Mal ara (takas) hesabı |
| `PurchaseAc` | nvarchar | 15 | Satın alma hesabı |
| `PAReturnAc` | nvarchar | 15 | Satın alma iade hesabı |
| `PurchOfsAc` | nvarchar | 15 | Satın alma karşı hesabı |
| `FedTaxID` | nvarchar | 32 | Vergi numarası |
| `Building` | ntext |  | Bina bilgisi |
| `ShpdGdsAct` | nvarchar | 15 | Sevk edilen mallar hesabı |
| `VatRevAct` | nvarchar | 15 | Gelirdeki KDV hesabı |
| `DecresGlAc` | nvarchar | 15 | Stok azalış ana hesabı |
| `IncresGlAc` | nvarchar | 15 | Stok artış ana hesabı |
| `StokRvlAct` | nvarchar | 15 | Stok enflasyon düzeltme hesabı |
| `StkOffsAct` | nvarchar | 15 | Stok enflasyon karşı hesabı |
| `WipAcct` | nvarchar | 15 | Yarı mamul (üretim) hesabı |
| `WipVarAcct` | nvarchar | 15 | Üretim fark hesabı |
| `CostRvlAct` | nvarchar | 15 | Maliyet enflasyon düzeltme hesabı |
| `CstOffsAct` | nvarchar | 15 | Maliyet enflasyon karşı hesabı |
| `ExpClrAct` | nvarchar | 15 | Gider ara hesabı |
| `ExpOfstAct` | nvarchar | 15 | Gider karşı hesabı |
| `objType` | nvarchar | 20 | Nesne türü kodu |
| `logInstanc` | int |  | Geçmiş kaydı numarası |
| `createDate` | datetime |  | Oluşturulma tarihi |
| `userSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `updateDate` | datetime |  | Son değişiklik tarihi |
| `ARCMAct` | nvarchar | 15 | Satış alacak dekontu hesabı |
| `ARCMFrnAct` | nvarchar | 15 | Satış alacak dekontu hesabı (yurt dışı) |
| `ARCMEUAct` | nvarchar | 15 | Satış alacak dekontu hesabı (AB) |
| `ARCMExpAct` | nvarchar | 15 | Vergiden muaf alacak dekontu hesabı |
| `APCMAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı |
| `APCMFrnAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı (yurt dışı) |
| `APCMEUAct` | nvarchar | 15 | Satın alma alacak dekontu hesabı (AB) |
| `RevRetAct` | nvarchar | 15 | Satış iade gelir hesabı |
| `OwnerCode` | char | 1 | Belge sahibi çalışanın numarası |
| `NegStckAct` | nvarchar | 15 | Eksi stok düzeltme hesabı |
| `StkInTnAct` | nvarchar | 15 | Yoldaki mal hesabı |
| `AddrType` | nvarchar | 100 | Adres türü (cadde, bulvar gibi) |
| `StreetNo` | nvarchar | 100 | Kapı numarası |
| `PurBalAct` | nvarchar | 15 | Satın alma bakiye hesabı |
| `Excisable` | char | 1 | Özel tüketim vergisine tabi mi (Hindistan) |
| `WhICenAct` | nvarchar | 15 | Giriş CENVAT hesabı (Hindistan) |
| `WhOCenAct` | nvarchar | 15 | Çıkış CENVAT hesabı (Hindistan) |
| `WhShipTo` | nvarchar | 100 | Teslimat adı |
| `WipOffset` | nvarchar | 15 | Üretim karşı kâr/zarar hesabı |
| `StockOffst` | nvarchar | 15 | Stok karşı kâr/zarar hesabı |
| `StorKeeper` | int |  | Depo sorumlusu |
| `Shipper` | nvarchar | 15 | Sevk eden |
| `BinSeptor` | nvarchar | 5 | Raf kodu ayırıcısı |
| `DftBinEnfd` | char | 1 | Varsayılan raf zorunlu mu |
| `AutoIssMtd` | smallint |  | Otomatik çıkış yöntemi |
| `ManageSnB` | char | 1 | Doğrudan teslimatta seri/parti izlensin mi |
| `RecItemsBy` | smallint |  | Giriş rafı seçme yöntemi |
| `RecBinEnab` | char | 1 | Giriş rafı kullanılıyor mu |
| `GlblLocNum` | nvarchar | 50 | Küresel yer numarası (GLN) |
| `RecvEmpBin` | char | 1 | Giriş yalnızca boş rafa mı yapılsın |
| `RecvMaxQty` | char | 1 | Raf en yüksek miktarına kadar mı kabul edilsin |
| `AutoRecvMd` | smallint |  | Otomatik giriş yöntemi |
| `RecvMaxWT` | char | 1 | Raf en yüksek ağırlığına kadar mı kabul edilsin |
| `RecvUpTo` | nvarchar | 6 | Kabul sınırı |
| `FreeChrgSA` | nvarchar | 15 | Bedelsiz satış hesabı |
| `FreeChrgPU` | nvarchar | 15 | Bedelsiz satın alma hesabı |
| `TaxOffice` | nvarchar | 50 | Vergi dairesi |
| `Address2` | nvarchar | 50 | Adres adı 2 |
| `Address3` | nvarchar | 50 | Adres adı 3 |
| `External` | char | 1 | Dış depo mu |
| `LegalText` | nvarchar |  | Yasal metin |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location` | [`OLCT`](#olct) | `Location` = `Code` |
| `DftBinAbs` | [`OBIN`](#obin) | `DftBinAbs` = `AbsEntry` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |
| `BPLid` | [`OBPL`](17-yonetim.md#obpl) | `BPLid` = `BPLId` |
| `BalInvntAc` | [`OACT`](01-finans.md#oact) | `BalInvntAc` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |

## OLCT

Yerler (lokasyonlar)

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Yer numarası |
| `Location` | nvarchar | 100 | Yer adı |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `Block` | nvarchar | 100 | Mahalle |
| `Building` | ntext |  | Bina bilgisi |
| `City` | nvarchar | 100 | Şehir |
| `County` | nvarchar | 100 | İlçe |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `State` | nvarchar | 3 | İl veya eyalet kodu |
| `Country` | nvarchar | 3 | Ülke kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## OINM

Stok hareketleri görünümü (stok defteri)

> Yeni sürümlerde tablo değil görünümdür; `OIVL`, `OILM` ve bağlı tablolardan oluşur. Rapor için en kolay kaynaktır.

> İptal alanı yoktur. İptal eden belge ters yönde yeni bir hareket yazar, bu yüzden toplam doğru çıkar.

**Birincil anahtar:** `TransNum`, `Instance`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransNum` | - |  | Hareket numarası |
| `Instance` | - |  | Örnek numarası |
| `TransType` | - |  | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `CreatedBy` | - |  | İşlemi oluşturan belgenin iç numarası |
| `BASE_REF` | - |  | İşlemi oluşturan belgenin numarası |
| `DocLineNum` | - |  | Belgenin satır numarası |
| `DocDate` | - |  | Kayıt tarihi (muhasebe tarihi) |
| `ItemCode` | - |  | Kalem (stok) kodu |
| `Dscription` | - |  | Kalem veya hizmet açıklaması * |
| `Warehouse` | - |  | Depo kodu |
| `InQty` | - |  | Giriş miktarı |
| `OutQty` | - |  | Çıkış miktarı |
| `CalcPrice` | - |  | Hesaplanan birim maliyet |
| `TransValue` | - |  | Hareketin stok değerine etkisi (giriş artı, çıkış eksi) |
| `Balance` | - |  | Hareketten sonraki stok değeri bakiyesi * |
| `Price` | - |  | Belgedeki birim fiyat * |
| `Currency` | - |  | Para birimi * |
| `CardCode` | - |  | Muhatap kodu * |
| `CardName` | - |  | Muhatap adı * |
| `Comments` | - |  | Açıklama * |
| `JrnlMemo` | - |  | Muhasebe fişi açıklaması * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `Warehouse` | [`OWHS`](#owhs) | `Warehouse` = `WhsCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## OIVL

Stok değerleme hareketleri

> Belge satırı başına bir veya daha çok satır olabilir (örneğin FIFO katmanları). Ayrıntı `IVL1` tablosundadır.

**Birincil anahtar:** `TransSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransSeq` | int |  | Hareket sıra numarası |
| `TransType` | int |  | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `CreatedBy` | int |  | İşlemi oluşturan belgenin iç numarası |
| `BASE_REF` | nvarchar | 11 | İşlemi oluşturan belgenin numarası |
| `DocLineNum` | int |  | Belgenin satır numarası |
| `SubLineNum` | int |  | Alt satır numarası |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `InQty` | numeric | 19,6 | Giriş miktarı |
| `OutQty` | numeric | 19,6 | Çıkış miktarı |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `SumStock` | numeric | 19,6 | Hareketin stok değeri toplamı * |
| `OpenStock` | numeric | 19,6 | Kapanmamış stok değeri * |
| `CostMethod` | char | 1 | Maliyet yöntemi |
| `LocType` | int |  | Yer türü (64: Depo) |
| `LocCode` | nvarchar | 8 | Yer (depo) kodu |
| `InvntAct` | nvarchar | 15 | Stok hesabı |
| `CostAct` | nvarchar | 15 | Maliyet hesabı |
| `PriceDiff` | numeric | 19,6 | Fiyat farkı |
| `Expenses` | numeric | 19,6 | Ek masraf tutarı |
| `MessageID` | int |  | Hareket günlüğünün numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTime` | smallint |  | Oluşturulma saati |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `LocCode` | [`OWHS`](#owhs) | `LocCode` = `WhsCode` |
| `InvntAct` | [`OACT`](01-finans.md#oact) | `InvntAct` = `AcctCode` |
| `MessageID` | [`OILM`](#oilm) | `MessageID` = `MessageID` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## IVL1

Stok değerleme katmanları

**Birincil anahtar:** `TransSeq`, `LayerID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransSeq` | int |  | Hareket sıra numarası |
| `LayerID` | int |  | Katman numarası |
| `CalcPrice` | numeric | 19,6 | Hesaplanan birim maliyet |
| `TransValue` | numeric | 19,6 | Hareketin stok değerine etkisi |
| `Balance` | numeric | 19,6 | Hareketten sonraki stok değeri bakiyesi * |
| `LayerInQty` | numeric | 19,6 | Katmana giren miktar |
| `LayerOutQ` | numeric | 19,6 | Katmandan çıkan miktar |
| `RevalTotal` | numeric | 19,6 | Yeniden değerleme tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransSeq` | [`OIVL`](#oivl) | `TransSeq` = `TransSeq` |

## OIVK

Değerleme katmanlarının sıra numaraları

**Birincil anahtar:** `TransSeq`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransSeq` | int |  | Hareket sıra numarası |
| `LayerID` | int |  | Katman numarası |
| `RootID` | int |  | Kök katman numarası |
| `TransNum` | int |  | Hareket numarası (`OINM.TransNum`) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransSeq` | [`OIVL`](#oivl) | `TransSeq` = `TransSeq` |
| `TransNum` | [`OINM`](#oinm) | `TransNum` = `TransNum` |

## OILM

Stok hareket günlüğü: hareketin belge ve muhatap bilgileri

**Birincil anahtar:** `MessageID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MessageID` | int |  | Günlük kaydının numarası |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `TransType` | int |  | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `DocLineNum` | int |  | Belgenin satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 100 | Kalem veya hizmet açıklaması |
| `Quantity` | numeric | 19,6 | Miktar |
| `EffectQty` | numeric | 19,6 | Stoka etki eden miktar |
| `LocType` | smallint |  | Yer türü (64: Depo) |
| `LocCode` | nvarchar | 8 | Yer (depo) kodu |
| `TotalLC` | numeric | 19,6 | Toplam (yerel para birimi) |
| `TotalFC` | numeric | 19,6 | Toplam (döviz) |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `BPCardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `ActionType` | int |  | İşlem türü (giriş, çıkış, değerleme gibi) |
| `AccumType` | int |  | Birikim türü |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 100 | Referans 2 |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `SlpCode` | int |  | Satış elemanı kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `LocCode` | [`OWHS`](#owhs) | `LocCode` = `WhsCode` |
| `BPCardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BPCardCode` = `CardCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |

## ILM1

Hareket günlüğünün seri/parti ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MessageID` | int |  | Günlük kaydının numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Seri veya partinin sistem numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `MdAbsEntry` | int |  | Seri veya parti kartının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `MessageID` | [`OILM`](#oilm) | `MessageID` = `MessageID` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## OITL

Seri/parti hareketleri başlığı

> Bir belge satırındaki seri veya partileri bulmak için: `DocType`, `DocEntry` ve `DocLine` ile bu tabloyu, `LogEntry` ile `ITL1`'i, `MdAbsEntry` ile `OBTN` veya `OSRN`'yi bağlayın.

**Birincil anahtar:** `LogEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogEntry` | int |  | Hareketin numarası |
| `TransId` | int |  | Hareket grubu numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ManagedBy` | int |  | Takip türü (10000044: Parti, 10000045: Seri) |
| `DocType` | int |  | Belgenin nesne türü |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLine` | int |  | Belgenin satır numarası |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `ApplyType` | int |  | Uygulanan belgenin nesne türü |
| `ApplyEntry` | int |  | Uygulanan belgenin iç numarası |
| `ApplyLine` | int |  | Uygulanan belgenin satır numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `DocQty` | numeric | 19,6 | Belgedeki miktar |
| `StockQty` | numeric | 19,6 | Stok miktarı |
| `DefinedQty` | numeric | 19,6 | Tanımlanan miktar |
| `StockEff` | int |  | Stok etkisi (1: Stoku etkiler) * |
| `LocType` | smallint |  | Yer türü (64: Depo) |
| `LocCode` | nvarchar | 8 | Yer (depo) kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `LocCode` | [`OWHS`](#owhs) | `LocCode` = `WhsCode` |

## ITL1

Seri/parti hareketlerinin ayrıntısı

**Birincil anahtar:** `LogEntry`, `ItemCode`, `SysNumber` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogEntry` | int |  | Hareketin numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Seri veya partinin sistem numarası |
| `Quantity` | numeric | 19,6 | Miktar (giriş artı, çıkış eksi) |
| `AllocQty` | numeric | 19,6 | Ayrılan miktar |
| `MdAbsEntry` | int |  | Seri veya parti kartının iç numarası |
| `ReleaseQty` | numeric | 19,6 | Ayırmaya verilen miktar |
| `PickedQty` | numeric | 19,6 | Toplanan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `LogEntry` | [`OITL`](#oitl) | `LogEntry` = `LogEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `SysNumber` | [`OSRN`](#osrn) | `SysNumber` = `SysNumber`, ItemCode de eşit, OITL.ManagedBy = 10000045 |
| `MdAbsEntry` | [`OBTN`](#obtn) | `MdAbsEntry` = `AbsEntry`, OITL.ManagedBy = 10000044 |

## OBTN

Parti (lot) kartları

> Partinin depodaki miktarı burada değil `OBTQ` tablosundadır.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Sistem numarası (kalem içinde sıra) |
| `DistNumber` | nvarchar | 36 | Parti numarası |
| `MnfSerial` | nvarchar | 36 | Parti özelliği 1 |
| `LotNumber` | nvarchar | 36 | Parti özelliği 2 |
| `ExpDate` | datetime |  | Son kullanma tarihi |
| `MnfDate` | datetime |  | Üretim tarihi |
| `InDate` | datetime |  | Giriş tarihi |
| `GrntStart` | datetime |  | Garanti başlangıcı |
| `GrntExp` | datetime |  | Garanti bitişi |
| `Status` | char | 1 | Durum (0: Serbest, 1: Erişim yok, 2: Kilitli) |
| `Location` | nvarchar | 100 | Yer bilgisi |
| `CostTotal` | numeric | 19,6 | Toplam maliyet |
| `Quantity` | numeric | 19,6 | Toplam giriş miktarı |
| `QuantOut` | numeric | 19,6 | Toplam çıkış miktarı |
| `itemName` | nvarchar | 100 | Kalem adı |
| `Notes` | ntext |  | Notlar |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## OBTQ

Partilerin depo bazında miktarı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `MdAbsEntry` | int |  | Parti kartının iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Partinin sistem numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Eldeki miktar |
| `CommitQty` | numeric | 19,6 | Ayrılan miktar |
| `CountQty` | numeric | 19,6 | Sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `MdAbsEntry` | [`OBTN`](#obtn) | `MdAbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OBTW

Partinin depodaki ek özellikleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `MdAbsEntry` | int |  | Parti kartının iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Partinin sistem numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Location` | nvarchar | 100 | Yer bilgisi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `MdAbsEntry` | [`OBTN`](#obtn) | `MdAbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OSRN

Seri numarası kartları

> Seri numarasının hangi depoda olduğu `OSRQ` tablosundadır (`Quantity` 1 ise oradadır).

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Sistem numarası (kalem içinde sıra) |
| `DistNumber` | nvarchar | 36 | Seri numarası |
| `MnfSerial` | nvarchar | 36 | Üreticinin seri numarası |
| `LotNumber` | nvarchar | 36 | Lot numarası |
| `ExpDate` | datetime |  | Son kullanma tarihi |
| `MnfDate` | datetime |  | Üretim tarihi |
| `InDate` | datetime |  | Giriş tarihi |
| `GrntStart` | datetime |  | Garanti başlangıcı |
| `GrntExp` | datetime |  | Garanti bitişi |
| `Status` | char | 1 | Durum |
| `Location` | nvarchar | 100 | Yer bilgisi |
| `CostTotal` | numeric | 19,6 | Toplam maliyet |
| `itemName` | nvarchar | 100 | Kalem adı |
| `Notes` | ntext |  | Notlar |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## OSRQ

Seri numaralarının depo bazında miktarı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `MdAbsEntry` | int |  | Seri kartının iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Serinin sistem numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Eldeki miktar (0 veya 1) |
| `CommitQty` | numeric | 19,6 | Ayrılan miktar |
| `CountQty` | numeric | 19,6 | Sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `MdAbsEntry` | [`OSRN`](#osrn) | `MdAbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OIBT

Partilerin depo bazında miktarı (eski yapı)

> Yeni sürümlerde geriye uyumluluk için görünümdür. Yeni raporlarda `OBTN` ve `OBTQ` kullanın.

**Birincil anahtar:** `ItemCode`, `BatchNum`, `WhsCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | - |  | Kalem (stok) kodu |
| `BatchNum` | - |  | Parti numarası |
| `WhsCode` | - |  | Depo kodu |
| `Quantity` | - |  | Eldeki miktar * |
| `ExpDate` | - |  | Son kullanma tarihi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OSRI

Seri numaraları (eski yapı)

> Yeni sürümlerde geriye uyumluluk için görünümdür. Yeni raporlarda `OSRN` ve `OSRQ` kullanın.

**Birincil anahtar:** `ItemCode`, `SysSerial`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | - |  | Kalem (stok) kodu |
| `SysSerial` | - |  | Sistem seri numarası |
| `IntrSerial` | - |  | İç seri numarası * |
| `SuppSerial` | - |  | Üreticinin seri numarası * |
| `WhsCode` | - |  | Depo kodu * |
| `Status` | - |  | Durum (0: Depoda, 1: Çıkış yapıldı) * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OBIN

Depo raf yerleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `BinCode` | nvarchar | 228 | Raf yeri kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `SysBin` | char | 1 | Sistem rafı mı (Y: Evet, N: Hayır) |
| `SL1Code` | nvarchar | 50 | 1. alt seviye kodu (koridor gibi) |
| `SL2Code` | nvarchar | 50 | 2. alt seviye kodu |
| `SL3Code` | nvarchar | 50 | 3. alt seviye kodu |
| `SL4Code` | nvarchar | 50 | 4. alt seviye kodu |
| `Descr` | nvarchar | 50 | Açıklama |
| `BarCode` | nvarchar | 100 | Barkod |
| `Attr1Val` | nvarchar | 20 | 1. özellik değeri |
| `Attr2Val` | nvarchar | 20 | 2. özellik değeri |
| `Disabled` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `ReceiveBin` | char | 1 | Mal kabul rafı mı (Y: Evet, N: Hayır) |
| `NoAutoAllc` | char | 1 | Otomatik dağılım dışı mı (Y: Evet, N: Hayır) |
| `ItmRtrictT` | smallint |  | Kalem kısıtı türü |
| `RtrictType` | smallint |  | İşlem kısıtı türü |
| `MinLevel` | numeric | 19,6 | En düşük miktar |
| `MaxLevel` | numeric | 19,6 | En yüksek miktar |
| `MaxWeight1` | numeric | 19,6 | En yüksek ağırlık |
| `Deleted` | char | 1 | Silinme işareti |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OBSL

Raf yeri alt seviyelerinin değerleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `FldAbs` | int |  | Alanın iç numarası |
| `SLCode` | nvarchar | 50 | Alt seviye kodu |
| `Descr` | nvarchar | 50 | Açıklama |
| `Deleted` | char | 1 | Silinme işareti |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FldAbs` | [`OBFC`](#obfc) | `FldAbs` = `AbsEntry` |

## OBFC

Raf yeri alanlarının ayarı (alt seviye ve özellik adları)

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `FldType` | char | 1 | Alan türü (alt seviye veya özellik) |
| `FldNum` | smallint |  | Alan sırası |
| `DispName` | nvarchar | 20 | Görünen ad |
| `DftName` | nvarchar | 20 | Varsayılan ad |
| `Activated` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

## OBAT

Raf yeri özelliklerinin değerleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `FldAbs` | int |  | Alanın iç numarası |
| `AttrValue` | nvarchar | 20 | Özellik değeri |
| `Deleted` | char | 1 | Silinme işareti |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FldAbs` | [`OBFC`](#obfc) | `FldAbs` = `AbsEntry` |

## OIBQ

Kalemin raf bazında miktarı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `OnHandQty` | numeric | 19,6 | Raftaki miktar |
| `Freezed` | char | 1 | Sayım için donduruldu mu (Y: Evet, N: Hayır) |
| `FreezeDoc` | int |  | Donduran sayım belgesinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `BinAbs` | [`OBIN`](#obin) | `BinAbs` = `AbsEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `FreezeDoc` | [`OINC`](#oinc) | `FreezeDoc` = `DocEntry` |

## OBBQ

Partinin raf bazında miktarı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SnBMDAbs` | int |  | Parti kartının iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `OnHandQty` | numeric | 19,6 | Raftaki miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `SnBMDAbs` | [`OBTN`](#obtn) | `SnBMDAbs` = `AbsEntry` |
| `BinAbs` | [`OBIN`](#obin) | `BinAbs` = `AbsEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OSBQ

Seri numarasının raf bazında miktarı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SnBMDAbs` | int |  | Seri kartının iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `OnHandQty` | numeric | 19,6 | Raftaki miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `SnBMDAbs` | [`OSRN`](#osrn) | `SnBMDAbs` = `AbsEntry` |
| `BinAbs` | [`OBIN`](#obin) | `BinAbs` = `AbsEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OINC

Stok sayım belgesi başlığı

> Sayım belgesi stoku değiştirmez. Fark, sayımdan oluşturulan `OIQR` belgesiyle kayda alınır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `CountDate` | datetime |  | Sayım tarihi |
| `Time` | int |  | Sayım saati |
| `CountType` | char | 1 | Sayım türü (tek veya çok sayan) |
| `Taker1Type` | int |  | 1. sayanın türü (kullanıcı veya çalışan) |
| `Taker1Id` | int |  | 1. sayanın numarası |
| `Taker2Type` | int |  | 2. sayanın türü |
| `Taker2Id` | int |  | 2. sayanın numarası |
| `Status` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `Remarks` | ntext |  | Açıklama |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## INC1

Stok sayım belgesi satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemDesc` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `InWhsQty` | numeric | 19,6 | Sayım tarihindeki sistem miktarı |
| `Counted` | char | 1 | Sayıldı mı (Y: Evet, N: Hayır) |
| `CountQty` | numeric | 19,6 | Sayılan miktar |
| `Difference` | numeric | 19,6 | Fark |
| `DiffPercen` | numeric | 19,6 | Fark (%) |
| `InvUoM` | char | 1 | Stok ölçü birimi |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `BarCode` | nvarchar | 254 | Barkod |
| `Freeze` | char | 1 | Kalem dondurulsun mu (Y: Evet, N: Hayır) |
| `CountDate` | datetime |  | Sayım tarihi |
| `CountTime` | int |  | Sayım saati |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `TargetType` | int |  | Hedef belgenin nesne türü |
| `TargetEntr` | int |  | Hedef belgenin iç numarası |
| `TargetLine` | int |  | Hedef belgenin satır numarası |
| `Remark` | nvarchar | 254 | Açıklama |
| `ProjCode` | nvarchar | 20 | Proje kodu |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `BinEntry` | [`OBIN`](#obin) | `BinEntry` = `AbsEntry` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |

## INC2

Sayım satırının ölçü birimi ayrıntısı

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `BarCode` | nvarchar | 254 | Barkod |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle miktar |
| `ItmsPerUnt` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `CountQty` | numeric | 19,6 | Sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC3

Sayım satırının seri/parti ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti sırası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `ObjId` | int |  | Takip türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `Quantity` | numeric | 19,6 | Sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OIQR

Stok sayım farkı kaydı (stok kaydetme) başlığı

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `CountDate` | datetime |  | Sayım tarihi |
| `PriceSrc` | int |  | Fiyat kaynağı |
| `PriceList` | int |  | Fiyat listesi numarası |
| `IOffIncAcc` | nvarchar | 15 | Sayım fazlası hesabı |
| `DOffDecAcc` | nvarchar | 15 | Sayım noksanı hesabı |
| `JdtNum` | int |  | Muhasebe fişinin iç numarası |
| `DocTotal` | numeric | 19,6 | Belge toplamı |
| `Reference` | nvarchar | 11 | Referans 1 |
| `Reference2` | nvarchar | 11 | Referans 2 |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `Status` | char | 1 | Durum |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | `IOffIncAcc` = `AcctCode` |
| `DOffDecAcc` | [`OACT`](01-finans.md#oact) | `DOffDecAcc` = `AcctCode` |
| `JdtNum` | [`OJDT`](01-finans.md#ojdt) | `JdtNum` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## IQR1

Stok sayım farkı satırları

**Birincil anahtar:** `DocEntry`, `DocLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `OnHandBef` | numeric | 19,6 | Kayıttan önceki miktar |
| `CountQty` | numeric | 19,6 | Sayılan miktar |
| `Quantity` | numeric | 19,6 | Fark miktarı |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocTotal` | numeric | 19,6 | Satır tutarı |
| `InvntryUom` | nvarchar | 100 | Stok ölçü birimi |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Remark` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQR`](#oiqr) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `BinEntry` | [`OBIN`](#obin) | `BinEntry` = `AbsEntry` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OIQI

Stok açılış bakiyesi belgesi başlığı

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `PriceSrc` | char | 1 | Fiyat kaynağı |
| `PriceList` | int |  | Fiyat listesi numarası |
| `IOffIncAcc` | nvarchar | 15 | Açılış fazlası hesabı |
| `DOffDecAcc` | nvarchar | 15 | Açılış noksanı hesabı |
| `JdtNum` | int |  | Muhasebe fişinin iç numarası |
| `DocTotal` | numeric | 19,6 | Belge toplamı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | `IOffIncAcc` = `AcctCode` |
| `JdtNum` | [`OJDT`](01-finans.md#ojdt) | `JdtNum` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |

## IQI1

Stok açılış bakiyesi satırları

**Birincil anahtar:** `DocEntry`, `DocLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `OnHandBef` | numeric | 19,6 | Kayıttan önceki miktar |
| `Quantity` | numeric | 19,6 | Açılış miktarı |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocTotal` | numeric | 19,6 | Satır tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQI`](#oiqi) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `BinEntry` | [`OBIN`](#obin) | `BinEntry` = `AbsEntry` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OMRV

Stok yeniden değerleme başlığı

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `RevalType` | char | 1 | Değerleme türü (P: Fiyat değişikliği, M: Borç/alacak) |
| `RIncmAcct` | nvarchar | 15 | Değer artışı hesabı |
| `RExpnAcct` | nvarchar | 15 | Değer azalışı hesabı |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `RIncmAcct` | [`OACT`](01-finans.md#oact) | `RIncmAcct` = `AcctCode` |
| `RExpnAcct` | [`OACT`](01-finans.md#oact) | `RExpnAcct` = `AcctCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## MRV1

Stok yeniden değerleme satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 100 | Kalem veya hizmet açıklaması |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `ROnHand` | numeric | 19,6 | Eldeki miktar |
| `RActPrice` | numeric | 19,6 | Mevcut maliyet |
| `Price` | numeric | 19,6 | Yeni fiyat |
| `LineTotal` | numeric | 19,6 | Satır tutarı |
| `RToStock` | numeric | 19,6 | Stok değerine eklenen veya düşülen tutar |
| `EvalSystem` | char | 1 | Maliyet yöntemi |
| `RIncmAcct` | nvarchar | 15 | Değer artışı hesabı |
| `RDcrmAcct` | nvarchar | 15 | Değer azalışı hesabı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMRV`](#omrv) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## MRV2

Yeniden değerlemenin FIFO katmanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BaseLine` | int |  | Değerleme satırının numarası |
| `LineNum` | int |  | Satır numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `Price` | numeric | 19,6 | Yeni fiyat |
| `RActPrice` | numeric | 19,6 | Mevcut maliyet |
| `RToStock` | numeric | 19,6 | Stok değerine eklenen veya düşülen tutar |
| `IVLTransSe` | int |  | Değerleme hareketinin sıra numarası |
| `IVLLayerID` | int |  | Katman numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMRV`](#omrv) | `DocEntry` = `DocEntry` |
| `IVLTransSe` | [`OIVL`](#oivl) | `IVLTransSe` = `TransSeq` |

## OPKL

Ayırma (toplama) listesi başlığı

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Ayırma listesi numarası |
| `Name` | nvarchar | 155 | Toplayan kişi |
| `PickDate` | datetime |  | Ayırma tarihi |
| `Status` | char | 1 | Durum (R: Ayırmaya verildi, P: Kısmen toplandı, Y: Toplandı, D: Kısmen teslim edildi, C: Kapalı) |
| `OwnerCode` | smallint |  | Sahibi kullanıcının numarası |
| `OwnerName` | nvarchar | 155 | Sahibinin adı |
| `Remarks` | ntext |  | Açıklama |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OwnerCode` | [`OUSR`](17-yonetim.md#ousr) | `OwnerCode` = `USERID` |

## PKL1

Ayırma listesi satırları

**Birincil anahtar:** `AbsEntry`, `PickEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Ayırma listesi numarası |
| `PickEntry` | int |  | Satır numarası |
| `OrderEntry` | int |  | Sipariş belgesinin iç numarası |
| `OrderLine` | int |  | Sipariş satırının numarası |
| `BaseObject` | int |  | Sipariş belgesinin nesne türü (17: Satış siparişi, 13: Ayrılmış fatura, 202: Üretim emri) |
| `RelQtty` | numeric | 19,6 | Ayırmaya verilen miktar |
| `PickQtty` | numeric | 19,6 | Toplanan miktar |
| `PickStatus` | char | 1 | Satır durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPKL`](#opkl) | `AbsEntry` = `AbsEntry` |
| `OrderEntry` | [`ORDR`](03-satis.md#ordr) | `OrderEntry` = `DocEntry`, BaseObject = 17 |

## PKL2

Ayırma satırının raf ve seri/parti ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Ayırma listesi numarası |
| `PickEntry` | int |  | Satır numarası |
| `Pkl2LinNum` | int |  | Ayrıntı satırının numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `ManagedBy` | int |  | Takip türü |
| `SnBEntry` | int |  | Seri veya parti kartının iç numarası |
| `RelQtty` | numeric | 19,6 | Ayırmaya verilen miktar |
| `PickQtty` | numeric | 19,6 | Toplanan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPKL`](#opkl) | `AbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `BinAbs` | [`OBIN`](#obin) | `BinAbs` = `AbsEntry` |

## OBCD

Barkodlar

> Bir kalemin her ölçü birimi için birden çok barkodu olabilir. Varsayılan barkod ayrıca `OITM.CodeBars` alanındadır.

**Birincil anahtar:** `BcdEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BcdEntry` | int |  | Barkodun iç numarası |
| `BcdCode` | nvarchar | 254 | Barkod |
| `BcdName` | nvarchar | 100 | Barkod açıklaması |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](#ouom) | `UomEntry` = `UomEntry` |

## OUOM

Ölçü birimleri

> `UomEntry = -1` elle (grupsuz) ölçü birimidir.

**Birincil anahtar:** `UomEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomName` | nvarchar | 100 | Ölçü birimi adı |
| `Length1` | numeric | 19,6 | Uzunluk |
| `Width1` | numeric | 19,6 | Genişlik |
| `Height1` | numeric | 19,6 | Yükseklik |
| `Volume` | numeric | 19,6 | Hacim |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `IntSymbol` | nvarchar | 20 | Uluslararası sembol |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OUGP

Ölçü birimi grupları

**Birincil anahtar:** `UgpEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UgpEntry` | int |  | Ölçü birimi grubunun iç numarası |
| `UgpCode` | nvarchar | 20 | Grup kodu |
| `UgpName` | nvarchar | 100 | Grup adı |
| `BaseUom` | int |  | Temel ölçü biriminin iç numarası |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BaseUom` | [`OUOM`](#ouom) | `BaseUom` = `UomEntry` |

## UGP1

Ölçü birimi grubunun çevrimleri

> Çevrim: `AltQty` adet `UomEntry` birimi, `BaseQty` adet temel birime eşittir.

**Birincil anahtar:** `UgpEntry`, `UomEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UgpEntry` | int |  | Ölçü birimi grubunun iç numarası |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `AltQty` | numeric | 19,6 | Alternatif birimdeki miktar |
| `BaseQty` | numeric | 19,6 | Temel birimdeki karşılığı |
| `LineNum` | int |  | Satır numarası |
| `IsActive` | char |  | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UgpEntry` | [`OUGP`](#ougp) | `UgpEntry` = `UgpEntry` |
| `UomEntry` | [`OUOM`](#ouom) | `UomEntry` = `UomEntry` |

## OLGT

Uzunluk birimleri

**Birincil anahtar:** `UnitCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UnitCode` | smallint |  | Birim numarası |
| `UnitDisply` | nvarchar | 2 | Birim kısaltması |
| `UnitName` | nvarchar | 20 | Birim adı |
| `SizeInMM` | numeric | 19,6 | Milimetre karşılığı |
| `VolDisply` | nvarchar | 3 | Hacim birimi gösterimi |

## OWGT

Ağırlık birimleri

**Birincil anahtar:** `UnitCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UnitCode` | smallint |  | Birim numarası |
| `UnitDisply` | nvarchar | 2 | Birim kısaltması |
| `UnitName` | nvarchar | 20 | Birim adı |
| `WightInMG` | numeric | 19,6 | Miligram karşılığı |

## ITM2

Kalemin satıcıları

**Birincil anahtar:** `ItemCode`, `VendorCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `VendorCode` = `CardCode` |

## ITM4

Kalemin ölçü birimine göre paketleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `UomType` | char | 1 | Birim kullanım türü (satış, satın alma, stok) |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `PkgCode` | int |  | Paket türü numarası |
| `QtyPerPack` | numeric | 19,6 | Paketteki miktar |
| `Length1` | numeric | 19,6 | Uzunluk |
| `Width1` | numeric | 19,6 | Genişlik |
| `Height1` | numeric | 19,6 | Yükseklik |
| `Volume` | numeric | 19,6 | Hacim |
| `Weight1` | numeric | 19,6 | Ağırlık |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](#ouom) | `UomEntry` = `UomEntry` |
| `PkgCode` | [`OPKG`](#opkg) | `PkgCode` = `PkgCode` |

## ITM12

Kalemin ölçü birimi bazında ölçü ve ağırlıkları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `UomType` | char | 1 | Birim kullanım türü (satış, satın alma, stok) |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `BcdEntDft` | int |  | Varsayılan barkodun iç numarası |
| `PkgCodeDft` | int |  | Varsayılan paket türü |
| `Length1` | numeric | 19,6 | Uzunluk |
| `Width1` | numeric | 19,6 | Genişlik |
| `Height1` | numeric | 19,6 | Yükseklik |
| `Volume` | numeric | 19,6 | Hacim |
| `Weight1` | numeric | 19,6 | Ağırlık |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](#ouom) | `UomEntry` = `UomEntry` |
| `BcdEntDft` | [`OBCD`](#obcd) | `BcdEntDft` = `BcdEntry` |

## OPKG

Paket türleri

**Birincil anahtar:** `PkgCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PkgCode` | int |  | Paket türü numarası |
| `PkgType` | nvarchar | 30 | Paket türü adı |
| `Length1` | numeric | 19,6 | Uzunluk |
| `Width1` | numeric | 19,6 | Genişlik |
| `Height1` | numeric | 19,6 | Yükseklik |
| `Volume` | numeric | 19,6 | Hacim |
| `Weight1` | numeric | 19,6 | Ağırlık |

## OALI

Alternatif kalemler

**Birincil anahtar:** `OrigItem`, `AltItem`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrigItem` | nvarchar | 50 | Asıl kalem kodu |
| `AltItem` | nvarchar | 50 | Alternatif kalem kodu |
| `Match` | numeric | 19,6 | Uygunluk oranı (%) |
| `Remarks` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrigItem` | [`OITM`](#oitm) | `OrigItem` = `ItemCode` |
| `AltItem` | [`OITM`](#oitm) | `AltItem` = `ItemCode` |

## OSCN

Muhatap katalog numaraları

**Birincil anahtar:** `ItemCode`, `CardCode`, `Substitute`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Substitute` | nvarchar | 50 | Muhatabın kullandığı kalem kodu |
| `Descriptio` | nvarchar |  | Açıklama |
| `IsDefault` | char |  | Varsayılan mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## OCYC

Tekrar döngüleri (sayım, MRP gibi)

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | smallint |  | Döngü numarası |
| `Name` | nvarchar | 20 | Döngü adı |
| `Frequency` | char | 1 | Tekrar sıklığı |
| `Day` | int |  | Gün |
| `Hour` | int |  | Saat |
| `NextDate` | datetime |  | Sonraki tarih |
| `Interval` | int |  | Aralık |
| `EndType` | char | 1 | Bitiş türü |
| `SeEndDat` | datetime |  | Bitiş tarihi |

## OCCS

Depo sayım döngüsü ayarı

**Birincil anahtar:** `WhsCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `CycleType` | char | 1 | Döngü türü |
| `CycleBy` | smallint |  | Döngünün neye göre belirlendiği |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## INC4

Stok sayımında ekip hâlinde sayanlar

**Birincil anahtar:** `DocEntry`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `CounterNum` | int |  | Sayanın sırası |
| `CounteType` | int |  | Sayanın türü (12: Kullanıcı, 171: Çalışan) |
| `CounterId` | int |  | Sayanın numarası |
| `CounteName` | nvarchar | 155 | Sayanın adı |
| `VisOrder` | int |  | Satırın ekrandaki sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC8

Stok sayımında bireysel sayanlar

**Birincil anahtar:** `DocEntry`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `CounterNum` | int |  | Sayanın sırası |
| `CounteType` | int |  | Sayanın türü (12: Kullanıcı, 171: Çalışan) |
| `CounterId` | int |  | Sayanın numarası |
| `CounteName` | nvarchar | 155 | Sayanın adı |
| `VisOrder` | int |  | Satırın ekrandaki sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC5

Stok sayımında ekip hâlinde sayılan miktarlar

**Birincil anahtar:** `DocEntry`, `LineNum`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `TotalQty` | numeric | 19,6 | Saydığı miktar (stok birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC9

Stok sayımında bireysel sayılan miktarlar

**Birincil anahtar:** `DocEntry`, `LineNum`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `TotalQty` | numeric | 19,6 | Saydığı miktar (stok birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC6

Stok sayımında ekip hâlinde sayılan miktarların ölçü birimi ayrıntısı

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `InvtQty` | numeric | 19,6 | Stok birimiyle sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC10

Stok sayımında bireysel sayılan miktarların ölçü birimi ayrıntısı

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `InvtQty` | numeric | 19,6 | Stok birimiyle sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## INC7

Stok sayımında ekip hâlinde sayılan seri ve partiler

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `CounterNum` | int |  | Sayanın sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## INC11

Stok sayımında bireysel sayılan seri ve partiler

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex`, `CounterNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `CounterNum` | int |  | Sayanın sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## INC12

Stok sayımında ilişkili belge referansları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `RefDocEntr` | int |  | Referans belgenin iç numarası |
| `RefDocNum` | int |  | Referans belgenin numarası |
| `RefObjType` | nvarchar |  | Referans belgenin nesne türü |
| `ExtDocNum` | nvarchar |  | Dış belge numarası |
| `IssueDate` | datetime |  | Referans belgenin tarihi |
| `Remark` | nvarchar |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | `DocEntry` = `DocEntry` |

## OICD

Stok sayım taslakları

> Onaya giren veya henüz kaydedilmemiş sayımlardır. Yapısı `OINC` ile aynıdır.

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `CountDate` | datetime |  | Sayım tarihi |
| `Time` | int |  | Sayım saati |
| `CountType` | char | 1 | Sayım türü (tek sayan veya birden çok sayan) |
| `Taker1Type` | int |  | Sayanın türü (12: Kullanıcı, 171: Çalışan) |
| `Taker1Id` | int |  | Sayanın numarası |
| `Status` | char | 1 | Durum (O: Açık, C: Kapalı) |
| `WddStatus` | char | 1 | Onay durumu |
| `DiffQty` | numeric | 19,6 | Toplam fark miktarı |
| `DiffPercen` | numeric | 19,6 | Toplam fark (%) |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `Remarks` | ntext |  | Açıklama |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ICD1

Stok sayım taslağı satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemDesc` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `Freeze` | char | 1 | Kalem donduruldu mu |
| `InWhsQty` | numeric | 19,6 | Sayım tarihindeki depo miktarı |
| `Counted` | char | 1 | Sayıldı mı |
| `CountQty` | numeric | 19,6 | Sayılan miktar |
| `Difference` | numeric | 19,6 | Fark |
| `DiffPercen` | numeric | 19,6 | Fark (%) |
| `InvUoM` | char | 1 | Stok ölçü birimi |
| `BarCode` | nvarchar | 254 | Barkod |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `Remark` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OICD`](#oicd) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `BinEntry` | [`OBIN`](#obin) | `BinEntry` = `AbsEntry` |

## OIPD

Stok sayım farkı taslakları

> Onaya giren veya kaydedilmemiş sayım farklarıdır. Yapısı `OIQR` ile aynıdır.

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `Status` | char | 1 | Durum |
| `WddStatus` | char | 1 | Onay durumu |
| `IOffIncAcc` | nvarchar | 15 | Artış karşı hesabı |
| `DOffDecAcc` | nvarchar | 15 | Azalış karşı hesabı |
| `PriceSrc` | int |  | Fiyat kaynağı |
| `PriceList` | int |  | Fiyat listesi numarası |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `Reference` | nvarchar | 11 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `JdtNum` | int |  | Muhasebe fişinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | `IOffIncAcc` = `AcctCode` |
| `DOffDecAcc` | [`OACT`](01-finans.md#oact) | `DOffDecAcc` = `AcctCode` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## IPD1

Stok sayım farkı taslakları: satırlar

**Birincil anahtar:** `DocEntry`, `DocLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `OnHandBef` | numeric | 19,6 | Kayıttan önceki miktar |
| `Quantity` | numeric | 19,6 | Miktar farkı |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocTotal` | numeric | 19,6 | Satır tutarı |
| `IOffIncAcc` | nvarchar | 15 | Artış karşı hesabı |
| `DOffDecAcc` | nvarchar | 15 | Azalış karşı hesabı |
| `BarCode` | nvarchar | 254 | Barkod |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIPD`](#oipd) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OIOD

Açılış stoku taslakları

> Onaya giren veya kaydedilmemiş açılış stoku belgeleridir. Yapısı `OIQI` ile aynıdır.

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `Status` | char | 1 | Durum |
| `WddStatus` | char | 1 | Onay durumu |
| `IOffIncAcc` | nvarchar | 15 | Artış karşı hesabı |
| `DOffDecAcc` | nvarchar | 15 | Azalış karşı hesabı |
| `PriceSrc` | char | 1 | Fiyat kaynağı |
| `PriceList` | int |  | Fiyat listesi numarası |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `Reference` | nvarchar | 11 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `JdtNum` | int |  | Muhasebe fişinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | `IOffIncAcc` = `AcctCode` |
| `DOffDecAcc` | [`OACT`](01-finans.md#oact) | `DOffDecAcc` = `AcctCode` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## IOD1

Açılış stoku taslakları: satırlar

**Birincil anahtar:** `DocEntry`, `DocLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `OnHandBef` | numeric | 19,6 | Kayıttan önceki miktar |
| `Quantity` | numeric | 19,6 | Miktar farkı |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocTotal` | numeric | 19,6 | Satır tutarı |
| `IOffIncAcc` | nvarchar | 15 | Artış karşı hesabı |
| `DOffDecAcc` | nvarchar | 15 | Azalış karşı hesabı |
| `BarCode` | nvarchar | 254 | Barkod |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIOD`](#oiod) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## IQR2

Sayım farkı kaydının ölçü birimi ayrıntısı

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `BarCode` | nvarchar | 254 | Barkod |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `ItmsPerUnt` | numeric | 19,6 | Birimdeki stok birimi sayısı |
| `CountQty` | numeric | 19,6 | Stok birimiyle sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQR`](#oiqr) | `DocEntry` = `DocEntry` |

## IQR3

Sayım farkı kaydının seri ve parti ayrıntısı

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQR`](#oiqr) | `DocEntry` = `DocEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## IQI2

Açılış stokunun seri ve parti ayrıntısı

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQI`](#oiqi) | `DocEntry` = `DocEntry` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## CCS1

Dönemsel sayım planının depo bazındaki ayarları ve sıradaki sayım tarihi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Entry` | int |  | Sayım planının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `CycleCode` | smallint |  | Sayım döngüsü kodu |
| `NextDate` | datetime |  | Sıradaki sayım tarihi |
| `Time` | smallint |  | Uyarı saati |
| `Alert` | char | 1 | Uyarı verilsin mi |
| `DestUser` | smallint |  | Uyarılacak kullanıcı |
| `ExcldZrQty` | char | 1 | Stoku sıfır olanlar atlansın mı |
| `Alerted` | char | 1 | Uyarı gönderildi mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `CycleCode` | [`OCYC`](#ocyc) | `CycleCode` = `Code` |
| `DestUser` | [`OUSR`](17-yonetim.md#ousr) | `DestUser` = `USERID` |

## OIGW

Kalem grubunun depodaki varsayılan rafı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `DftBinAbs` | int |  | Varsayılan raf yerinin iç numarası |
| `DftBinEnfd` | char | 1 | Varsayılan raf zorunlu mu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItmsGrpCod` | [`OITB`](#oitb) | `ItmsGrpCod` = `ItmsGrpCod` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |
| `DftBinAbs` | [`OBIN`](#obin) | `DftBinAbs` = `AbsEntry` |

## IVL2

Üretimde kullanılan bileşenlerin stok değerleme ayrıntısı

**Birincil anahtar:** `Transseq`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Transseq` | int |  | Stok değerleme hareketinin numarası |
| `LineID` | int |  | Satır numarası |
| `MessageID` | int |  | Stok kaydının mesaj numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemType` | int |  | Bileşen türü (4: Kalem, 290: Kaynak) * |
| `POLine` | int |  | Üretim emrinin satır numarası |
| `LocCode` | nvarchar | 8 | Yer (depo) kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `TotalLC` | numeric | 19,6 | Tutar (yerel para birimi) |
| `LayerId` | int |  | FIFO katman numarası |
| `BaseType` | int |  | Kaynak hareketin nesne türü |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `StgSeqNum` | int |  | Üretim aşamasının sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transseq` | [`OIVL`](#oivl) | `Transseq` = `TransSeq` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## OSRW

Seri numarasının depodaki ek özellikleri

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `MdAbsEntry` | int |  | Seri numarası kartının iç numarası |
| `SysNumber` | int |  | Seri numarasının sistem numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Location` | nvarchar | 100 | Depodaki yer |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `MdAbsEntry` | [`OSRN`](#osrn) | `MdAbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](#owhs) | `WhsCode` = `WhsCode` |

## OBTL

Raf hareketleri: stok hareketinin raf bazında ayrıntısı

> Raf stokunun nasıl oluştuğunu gösterir. Güncel raf miktarı `OIBQ` tablosundadır.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `MessageID` | int |  | Stok kaydının mesaj numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `SnBMDAbs` | int |  | Seri veya parti kartının iç numarası |
| `Quantity` | numeric | 19,6 | Miktar (giriş artı, çıkış eksi) |
| `ITLEntry` | int |  | Seri/parti hareketinin numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `MessageID` | [`OILM`](#oilm) | `MessageID` = `MessageID` |
| `BinAbs` | [`OBIN`](#obin) | `BinAbs` = `AbsEntry` |
| `ITLEntry` | [`OITL`](#oitl) | `ITLEntry` = `LogEntry` |

## MRV3

Stok yeniden değerlemenin seri ve parti ayrıntısı

**Birincil anahtar:** `DocEntry`, `BaseLine`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BaseLine` | int |  | Değerleme belgesinin satır numarası |
| `LineNum` | int |  | Satır numarası |
| `SNBNum` | nvarchar | 36 | Seri veya parti numarası |
| `SnbSysNum` | int |  | Seri veya partinin sistem numarası |
| `SnbAbsEnt` | int |  | Seri veya parti kartının iç numarası |
| `SnbQty` | numeric | 19,6 | Miktar |
| `CurrCost` | numeric | 19,6 | Eski maliyet |
| `NewCost` | numeric | 19,6 | Yeni maliyet |
| `DebCred` | numeric | 19,6 | Borç veya alacak tutarı |
| `RToStock` | numeric | 19,6 | Stoka yazılan değerleme tutarı |
| `ExpiryDate` | datetime |  | Son kullanma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMRV`](#omrv) | `DocEntry` = `DocEntry` |

## OBVL

Seri ve parti değerleme kayıtları (seri/parti maliyet yöntemi)

> Yalnızca maliyet yöntemi seri/parti olan kalemlerde dolar (`OITM.EvalSystem = 'B'`).

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Seri veya partinin sistem numarası |
| `DistNumber` | nvarchar | 36 | Seri veya parti numarası |
| `MdAbsEntry` | int |  | Seri veya parti kartının iç numarası |
| `ManagedBy` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `DocType` | int |  | Hareketin nesne türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DocLineNum` | int |  | Belgenin satır numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `CalcPrice` | numeric | 19,6 | Hesaplanan birim maliyet |
| `TransValue` | numeric | 19,6 | Hareketin değeri |
| `InvValue` | numeric | 19,6 | Stok değeri |
| `CogsValue` | numeric | 19,6 | Satılan malın maliyeti |
| `PriceDiff` | numeric | 19,6 | Fiyat farkı |
| `Balance` | numeric | 19,6 | Partinin değer bakiyesi |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## ODBN

Taslak belgelerdeki parti kartları

> Belge kaydedilince kart `OBTN` tablosuna yazılır.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `itemName` | nvarchar | 100 | Kalem adı |
| `SysNumber` | int |  | Sistem numarası |
| `DistNumber` | nvarchar | 36 | Seri veya parti numarası |
| `MnfSerial` | nvarchar | 36 | Üretici seri numarası veya parti özniteliği 1 |
| `LotNumber` | nvarchar | 36 | Lot numarası veya parti özniteliği 2 |
| `ExpDate` | datetime |  | Son kullanma tarihi |
| `MnfDate` | datetime |  | Üretim tarihi |
| `InDate` | datetime |  | Giriş tarihi |
| `Status` | char | 1 | Durum (0: Serbest, 1: Erişim yok, 2: Kilitli) |
| `Quantity` | numeric | 19,6 | Miktar |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## ODSN

Taslak belgelerdeki seri numarası kartları

> Belge kaydedilince kart `OSRN` tablosuna yazılır.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `itemName` | nvarchar | 100 | Kalem adı |
| `SysNumber` | int |  | Sistem numarası |
| `DistNumber` | nvarchar | 36 | Seri veya parti numarası |
| `MnfSerial` | nvarchar | 36 | Üretici seri numarası veya parti özniteliği 1 |
| `LotNumber` | nvarchar | 36 | Lot numarası veya parti özniteliği 2 |
| `ExpDate` | datetime |  | Son kullanma tarihi |
| `MnfDate` | datetime |  | Üretim tarihi |
| `InDate` | datetime |  | Giriş tarihi |
| `Status` | char | 1 | Durum (0: Serbest, 1: Erişim yok, 2: Kilitli) |
| `Quantity` | numeric | 19,6 | Miktar |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## ITM10

Kalemin Intrastat bilgileri (AB ticaret bildirimi)

> Yalnızca AB yerelleştirmelerinde kullanılır.

**Birincil anahtar:** `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ISCommCode` | int |  | Mal kodu |
| `ISOriCntry` | nvarchar | 3 | Menşe ülke |
| `ISFactor` | numeric | 19,6 | Ek ölçü birimi çarpanı |
| `ISNaTraImp` | int |  | İthalatta işlem türü |
| `ISNaTraExp` | int |  | İhracatta işlem türü |
| `ISStProImp` | int |  | İthalat istatistik işlem kodu |
| `ISStProExp` | int |  | İhracat istatistik işlem kodu |
| `ISSerCode` | int |  | Hizmet kodu |
| `ISItemType` | char | 1 | Kalem türü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | `ItemCode` = `ItemCode` |

## ODMC

Gelişmiş hesap belirlemede kullanılan ölçütler (stok)

> Muhasebe hesabını kalem, depo, muhatap grubu gibi ölçütlere göre seçen kurallar `OGAR` tablosundadır.

**Birincil anahtar:** `DmcId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DmcId` | smallint |  | Ölçüt numarası |
| `DmcAlias` | nvarchar | 100 | Ölçüt alanı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Priority` | smallint |  | Öncelik sırası |
| `AdvRulCol` | smallint |  | Kural tablosundaki karşılık alanı |
| `IsUDF` | char | 1 | Kullanıcı tanımlı alan mı |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
