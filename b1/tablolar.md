# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

`*` işaretli kod anlamları açık bir kaynakta doğrulanamadı; kendi sisteminizde kontrol edin. İşaretsiz olanların bir bölümü SAP Help Portal'da görüldü, kalanı yaygın kullanım bilgisine dayanır.

## Tablo adları nasıl okunur?

- `O` ile başlayanlar ana tablodur: `OINV` fatura başlığı, `OCRD` muhatap kartı.
- Aynı kısaltmanın sonuna rakam gelenler alt tablodur: `INV1` fatura satırı, `CRD1` muhatap adresi.
- `A` ile başlayanlar çoğunlukla geçmiş (değişiklik) tablosudur: `ACRD`, `OCRD` kayıtlarının eski hâllerini tutar. Hepsi [ayrı bir modüldedir](../moduller/20-gecmis.md).
- `@` ile başlayanlar kullanıcı tablosu, `U_` ile başlayanlar kullanıcı alanıdır.

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri ve satıcı kartı | [`OCRD`](../moduller/02-is-ortaklari.md#ocrd), [`CRD1`](../moduller/02-is-ortaklari.md#crd1), [`OCPR`](../moduller/02-is-ortaklari.md#ocpr) |
| Cari hareket ve bakiye | [`JDT1`](../moduller/01-finans.md#jdt1), [`OCRD`](../moduller/02-is-ortaklari.md#ocrd) |
| Cari kapatma (mutabakat) | [`OITR`](../moduller/01-finans.md#oitr), [`ITR1`](../moduller/01-finans.md#itr1) |
| Satış elemanı | [`OSLP`](../moduller/02-is-ortaklari.md#oslp) |
| Ödeme koşulu | [`OCTG`](../moduller/02-is-ortaklari.md#octg), [`CTG1`](../moduller/02-is-ortaklari.md#ctg1) |
| Satış teklifi | [`OQUT`](../moduller/03-satis.md#oqut), [`QUT1`](../moduller/03-satis.md#qut1) |
| Satış siparişi | [`ORDR`](../moduller/03-satis.md#ordr), [`RDR1`](../moduller/03-satis.md#rdr1) |
| Teslimat | [`ODLN`](../moduller/03-satis.md#odln), [`DLN1`](../moduller/03-satis.md#dln1) |
| Satış faturası ve taksitleri | [`OINV`](../moduller/03-satis.md#oinv), [`INV1`](../moduller/03-satis.md#inv1), [`INV6`](../moduller/03-satis.md#inv6) |
| Satış iadesi ve alacak dekontu | [`ORDN`](../moduller/03-satis.md#ordn), [`ORIN`](../moduller/03-satis.md#orin), [`RIN1`](../moduller/03-satis.md#rin1) |
| Satın alma talebi ve siparişi | [`OPRQ`](../moduller/04-satin-alma.md#oprq), [`OPOR`](../moduller/04-satin-alma.md#opor), [`POR1`](../moduller/04-satin-alma.md#por1) |
| Mal girişi | [`OPDN`](../moduller/04-satin-alma.md#opdn), [`PDN1`](../moduller/04-satin-alma.md#pdn1) |
| Satıcı faturası | [`OPCH`](../moduller/04-satin-alma.md#opch), [`PCH1`](../moduller/04-satin-alma.md#pch1) |
| Belge taslakları | [`ODRF`](../moduller/18-taslak.md#odrf), [`DRF1`](../moduller/18-taslak.md#drf1) |
| Stok kartı | [`OITM`](../moduller/05-stok.md#oitm), [`OITB`](../moduller/05-stok.md#oitb) |
| Depo bakiyesi | [`OITW`](../moduller/05-stok.md#oitw), [`OWHS`](../moduller/05-stok.md#owhs) |
| Stok hareketi | [`OINM`](../moduller/05-stok.md#oinm), [`OIVL`](../moduller/05-stok.md#oivl) |
| Parti ve seri numarası | [`OBTN`](../moduller/05-stok.md#obtn), [`OSRN`](../moduller/05-stok.md#osrn), [`OITL`](../moduller/05-stok.md#oitl), [`ITL1`](../moduller/05-stok.md#itl1) |
| Raf stoku | [`OBIN`](../moduller/05-stok.md#obin), [`OIBQ`](../moduller/05-stok.md#oibq) |
| Barkod | [`OBCD`](../moduller/05-stok.md#obcd) |
| Fiyat | [`OPLN`](../moduller/07-fiyat.md#opln), [`ITM1`](../moduller/07-fiyat.md#itm1), [`OSPP`](../moduller/07-fiyat.md#ospp) |
| Sayım | [`OINC`](../moduller/05-stok.md#oinc), [`INC1`](../moduller/05-stok.md#inc1) |
| Reçete ve üretim emri | [`OITT`](../moduller/09-uretim.md#oitt), [`ITT1`](../moduller/09-uretim.md#itt1), [`OWOR`](../moduller/09-uretim.md#owor), [`WOR1`](../moduller/09-uretim.md#wor1) |
| Hesap planı | [`OACT`](../moduller/01-finans.md#oact) |
| Muhasebe fişi | [`OJDT`](../moduller/01-finans.md#ojdt), [`JDT1`](../moduller/01-finans.md#jdt1) |
| Masraf merkezi ve dağıtım kuralı | [`OPRC`](../moduller/01-finans.md#oprc), [`OOCR`](../moduller/01-finans.md#oocr) |
| Döviz kuru | [`ORTT`](../moduller/01-finans.md#ortt) |
| Tahsilat ve ödeme | [`ORCT`](../moduller/08-banka.md#orct), [`RCT2`](../moduller/08-banka.md#rct2), [`OVPM`](../moduller/08-banka.md#ovpm), [`VPM2`](../moduller/08-banka.md#vpm2) |
| Çek ve senet | [`OCHH`](../moduller/08-banka.md#ochh), [`OCHO`](../moduller/08-banka.md#ocho), [`OBOE`](../moduller/08-banka.md#oboe) |
| Şirketin banka hesapları | [`DSC1`](../moduller/08-banka.md#dsc1) |
| Duran varlık | [`OITM`](../moduller/05-stok.md#oitm), [`ITM7`](../moduller/10-duran-varlik.md#itm7), [`ITM8`](../moduller/10-duran-varlik.md#itm8), [`ODPV`](../moduller/10-duran-varlik.md#odpv) |
| KDV ve stopaj | [`OVTG`](../moduller/11-vergi.md#ovtg), [`OWHT`](../moduller/11-vergi.md#owht) |
| Servis çağrısı | [`OSCL`](../moduller/13-servis.md#oscl), [`OINS`](../moduller/13-servis.md#oins) |
| Fırsat ve aktivite | [`OOPR`](../moduller/14-crm.md#oopr), [`OCLG`](../moduller/14-crm.md#oclg) |
| Çalışan | [`OHEM`](../moduller/15-insan-kaynaklari.md#ohem) |
| Kullanıcı ve yetki | [`OUSR`](../moduller/17-yonetim.md#ousr), [`USR3`](../moduller/17-yonetim.md#usr3) |
| Onay süreci | [`OWDD`](../moduller/17-yonetim.md#owdd), [`WDD1`](../moduller/17-yonetim.md#wdd1) |
| Kullanıcı alanları | [`CUFD`](../moduller/17-yonetim.md#cufd), [`OUTB`](../moduller/17-yonetim.md#outb) |
| Numara serileri | [`NNM1`](../moduller/17-yonetim.md#nnm1) |
| İthalat masrafı | [`OIPF`](../moduller/12-ithalat.md#oipf), [`IPF1`](../moduller/12-ithalat.md#ipf1) |
| Kart ve belge değişiklik geçmişi | [`ACRD`](../moduller/20-gecmis.md#acrd), [`AITM`](../moduller/20-gecmis.md#aitm), [`ADOC`](../moduller/20-gecmis.md#adoc) |
| Raf hareketleri | [`OBTL`](../moduller/05-stok.md#obtl) |
| Kur farkı değerlemesi | [`ORTM`](../moduller/01-finans.md#ortm), [`RTM1`](../moduller/01-finans.md#rtm1) |
| Onay vekilleri | [`OAAR`](../moduller/17-yonetim.md#oaar) |
| Zamanlanmış raporlar | [`OSRA`](../moduller/19-rapor-entegrasyon.md#osra) |
| Elektronik belge gönderimleri | [`ECM2`](../moduller/17-yonetim.md#ecm2), [`ECM3`](../moduller/19-rapor-entegrasyon.md#ecm3) |

## Belgeler nasıl bağlanır?

- Başlık ile satır `DocEntry` alanıyla bağlanır. `DocNum` ekrandaki numaradır ve seriye göre yinelenebilir; birleştirmede kullanmayın.
- Satırdaki `BaseType`, `BaseEntry` ve `BaseLine` satırın hangi belgeden kopyalandığını, `TargetType` ve `TrgetEntry` hangi belgeye aktarıldığını gösterir.
- Bir satır birden çok belgeye bölünebilir. `TrgetEntry` tek değer tuttuğu için akışı hedeften geriye doğru, `BaseEntry` ile izleyin.
- Belgenin muhasebe fişi başlıktaki `TransId` alanıdır. Fişten belgeye `OJDT.TransType` (nesne türü) ve `OJDT.CreatedBy` (`DocEntry`) ile dönülür.
- Tahsilatta (`RCT2`) ve ödemede (`VPM2`) `DocNum` ödemenin iç numarası, `DocEntry` kapatılan belgenin iç numarasıdır.

## Belge alt tabloları

Bütün pazarlama belgelerinde numaralar aynı anlama gelir. 13 ve üstündekilerin bir bölümü yalnızca kullanıldıkları belgeler için yazıldı. `INV` yerine belgenin kısaltmasını yazın.

| Numara | İçerik | Örnek |
|---|---|---|
| 1 | kalem ve hizmet satırları | [`INV1`](../moduller/03-satis.md#inv1) |
| 2 | ek masrafın satırlara dağılımı | [`INV2`](../moduller/03-satis.md#inv2) |
| 3 | belge düzeyindeki ek masraflar (nakliye, sigorta gibi) | [`INV3`](../moduller/03-satis.md#inv3) |
| 4 | vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar) | [`INV4`](../moduller/03-satis.md#inv4) |
| 5 | stopaj satırları | [`INV5`](../moduller/03-satis.md#inv5) |
| 6 | taksitler | [`INV6`](../moduller/03-satis.md#inv6) |
| 7 | sevkiyat paketleri | [`INV7`](../moduller/03-satis.md#inv7) |
| 8 | paketlerin içindeki kalemler | [`INV8`](../moduller/03-satis.md#inv8) |
| 9 | belgeden düşülen avans faturaları | [`INV9`](../moduller/03-satis.md#inv9) |
| 10 | metin ve ara toplam satırları | [`INV10`](../moduller/03-satis.md#inv10) |
| 11 | düşülen avansların KDV grubu bazında ayrıntısı | [`INV11`](../moduller/03-satis.md#inv11) |
| 12 | vergi eki ve parçalı adres bilgileri | [`INV12`](../moduller/03-satis.md#inv12) |
| 19 | satırların raf yeri dağılımı | [`INV19`](../moduller/03-satis.md#inv19) |
| 21 | ilişkili belge referansları | [`INV21`](../moduller/03-satis.md#inv21) |
| 13 | ek masrafların satırlara dağılmış hâli (vergi ve ödeme bilgisiyle) | [`INV13`](../moduller/03-satis.md#inv13) |
| 14 | montaj reçetesi bileşenleri | [`INV14`](../moduller/03-satis.md#inv14) |
| 15 | düşülen avansın vergi ayrıntısı | [`INV15`](../moduller/03-satis.md#inv15) |
| 16 | taslakta seçilen seri ve parti numaraları | [`DRF16`](../moduller/18-taslak.md#drf16) |
| 25 | KDV grubu bazında matrah ve vergi toplamı | [`INV25`](../moduller/03-satis.md#inv25) |

## Kod listeleri

### `ObjType`, `BaseType`, `TransType`: nesne türleri

Belge ve hareketler:

| Kod | Belge | Başlık | Satır |
|---|---|---|---|
| 23 | Satış teklifi | [`OQUT`](../moduller/03-satis.md#oqut) | [`QUT1`](../moduller/03-satis.md#qut1) |
| 17 | Satış siparişi | [`ORDR`](../moduller/03-satis.md#ordr) | [`RDR1`](../moduller/03-satis.md#rdr1) |
| 15 | Teslimat (irsaliye) | [`ODLN`](../moduller/03-satis.md#odln) | [`DLN1`](../moduller/03-satis.md#dln1) |
| 234000031 | Müşteri iade talebi | [`ORRR`](../moduller/03-satis.md#orrr) | [`RRR1`](../moduller/03-satis.md#rrr1) |
| 16 | Müşteri iadesi | [`ORDN`](../moduller/03-satis.md#ordn) | [`RDN1`](../moduller/03-satis.md#rdn1) |
| 203 | Müşteri avans faturası | [`ODPI`](../moduller/03-satis.md#odpi) | [`DPI1`](../moduller/03-satis.md#dpi1) |
| 13 | Müşteri faturası | [`OINV`](../moduller/03-satis.md#oinv) | [`INV1`](../moduller/03-satis.md#inv1) |
| 14 | Müşteri alacak dekontu (iade faturası) | [`ORIN`](../moduller/03-satis.md#orin) | [`RIN1`](../moduller/03-satis.md#rin1) |
| 165 | Müşteri düzeltme faturası | [`OCSI`](../moduller/03-satis.md#ocsi) | [`CSI1`](../moduller/03-satis.md#csi1) |
| 166 | Müşteri düzeltme faturasının iptali | [`OCSV`](../moduller/03-satis.md#ocsv) | [`CSV1`](../moduller/03-satis.md#csv1) |
| 1470000113 | Satın alma talebi | [`OPRQ`](../moduller/04-satin-alma.md#oprq) | [`PRQ1`](../moduller/04-satin-alma.md#prq1) |
| 540000006 | Satın alma teklifi | [`OPQT`](../moduller/04-satin-alma.md#opqt) | [`PQT1`](../moduller/04-satin-alma.md#pqt1) |
| 22 | Satın alma siparişi | [`OPOR`](../moduller/04-satin-alma.md#opor) | [`POR1`](../moduller/04-satin-alma.md#por1) |
| 20 | Mal girişi (satın alma irsaliyesi) | [`OPDN`](../moduller/04-satin-alma.md#opdn) | [`PDN1`](../moduller/04-satin-alma.md#pdn1) |
| 234000032 | Satıcıya iade talebi | [`OPRR`](../moduller/04-satin-alma.md#oprr) | [`PRR1`](../moduller/04-satin-alma.md#prr1) |
| 21 | Satıcıya iade | [`ORPD`](../moduller/04-satin-alma.md#orpd) | [`RPD1`](../moduller/04-satin-alma.md#rpd1) |
| 204 | Satıcı avans faturası | [`ODPO`](../moduller/04-satin-alma.md#odpo) | [`DPO1`](../moduller/04-satin-alma.md#dpo1) |
| 18 | Satıcı faturası | [`OPCH`](../moduller/04-satin-alma.md#opch) | [`PCH1`](../moduller/04-satin-alma.md#pch1) |
| 19 | Satıcı alacak dekontu | [`ORPC`](../moduller/04-satin-alma.md#orpc) | [`RPC1`](../moduller/04-satin-alma.md#rpc1) |
| 163 | Satıcı düzeltme faturası | [`OCPI`](../moduller/04-satin-alma.md#ocpi) | [`CPI1`](../moduller/04-satin-alma.md#cpi1) |
| 164 | Satıcı düzeltme faturasının iptali | [`OCPV`](../moduller/04-satin-alma.md#ocpv) | [`CPV1`](../moduller/04-satin-alma.md#cpv1) |
| 59 | Stok girişi | [`OIGN`](../moduller/06-stok-belgeleri.md#oign) | [`IGN1`](../moduller/06-stok-belgeleri.md#ign1) |
| 60 | Stok çıkışı | [`OIGE`](../moduller/06-stok-belgeleri.md#oige) | [`IGE1`](../moduller/06-stok-belgeleri.md#ige1) |
| 1250000001 | Depo transfer talebi | [`OWTQ`](../moduller/06-stok-belgeleri.md#owtq) | [`WTQ1`](../moduller/06-stok-belgeleri.md#wtq1) |
| 67 | Depo transferi | [`OWTR`](../moduller/06-stok-belgeleri.md#owtr) | [`WTR1`](../moduller/06-stok-belgeleri.md#wtr1) |
| 1470000065 | Stok sayım belgesi | [`OINC`](../moduller/05-stok.md#oinc) | [`INC1`](../moduller/05-stok.md#inc1) |
| 10000071 | Stok sayım farkı kaydı | [`OIQR`](../moduller/05-stok.md#oiqr) | [`IQR1`](../moduller/05-stok.md#iqr1) |
| 162 | Stok yeniden değerleme | [`OMRV`](../moduller/05-stok.md#omrv) | [`MRV1`](../moduller/05-stok.md#mrv1) |
| 69 | İthalat masrafı (landed cost) | [`OIPF`](../moduller/12-ithalat.md#oipf) | [`IPF1`](../moduller/12-ithalat.md#ipf1) |
| 202 | Üretim emri | [`OWOR`](../moduller/09-uretim.md#owor) | [`WOR1`](../moduller/09-uretim.md#wor1) |
| 24 | Tahsilat (gelen ödeme) | [`ORCT`](../moduller/08-banka.md#orct) | [`RCT2`](../moduller/08-banka.md#rct2) |
| 46 | Ödeme (giden ödeme) | [`OVPM`](../moduller/08-banka.md#ovpm) | [`VPM2`](../moduller/08-banka.md#vpm2) |
| 25 | Bankaya yatırma | [`ODPS`](../moduller/08-banka.md#odps) | [`DPS1`](../moduller/08-banka.md#dps1) |
| 57 | Ödeme çeki | [`OCHO`](../moduller/08-banka.md#ocho) | [`CHO1`](../moduller/08-banka.md#cho1) |
| 181 | Senet ve poliçe | [`OBOE`](../moduller/08-banka.md#oboe) |  |
| 182 | Senet durum değişikliği | [`OBOT`](../moduller/08-banka.md#obot) | [`BOT1`](../moduller/08-banka.md#bot1) |
| 30 | Muhasebe fişi | [`OJDT`](../moduller/01-finans.md#ojdt) | [`JDT1`](../moduller/01-finans.md#jdt1) |
| 28 | Fiş yığını | [`OBTF`](../moduller/01-finans.md#obtf) | [`BTF1`](../moduller/01-finans.md#btf1) |
| 112 | Belge taslağı | [`ODRF`](../moduller/18-taslak.md#odrf) | [`DRF1`](../moduller/18-taslak.md#drf1) |
| 140 | Tahsilat ve ödeme taslağı | [`OPDF`](../moduller/08-banka.md#opdf) | [`PDF2`](../moduller/08-banka.md#pdf2) |
| 156 | Ayırma (toplama) listesi | [`OPKL`](../moduller/05-stok.md#opkl) | [`PKL1`](../moduller/05-stok.md#pkl1) |
| 1470000049 | Aktifleştirme | [`OACQ`](../moduller/10-duran-varlik.md#oacq) | [`ACQ1`](../moduller/10-duran-varlik.md#acq1) |
| 1470000071 | Amortisman çalıştırması | [`ODRN`](../moduller/10-duran-varlik.md#odrn) | [`DRN1`](../moduller/10-duran-varlik.md#drn1) |

`TransType` alanında ayrıca `-2` açılış bakiyesi *, `-3` dönem sonu kapanışı * anlamına gelir. `BaseType = -1` satırın bir belgeden kopyalanmadığını gösterir.

Kartlar ve tanımlar:

| Kod | Tablo | Kayıt |
|---|---|---|
| 1 | [`OACT`](../moduller/01-finans.md#oact) | Hesap planı |
| 2 | [`OCRD`](../moduller/02-is-ortaklari.md#ocrd) | Muhatap ana verileri |
| 3 | [`ODSC`](../moduller/08-banka.md#odsc) | Banka tanımları |
| 4 | [`OITM`](../moduller/05-stok.md#oitm) | Kalem (stok) ana verileri |
| 5 | [`OVTG`](../moduller/11-vergi.md#ovtg) | KDV grupları (vergi grupları) |
| 6 | [`OPLN`](../moduller/07-fiyat.md#opln) | Fiyat listeleri |
| 7 | [`OSPP`](../moduller/07-fiyat.md#ospp) | Muhataba özel fiyatlar |
| 8 | [`OITG`](../moduller/05-stok.md#oitg) | Kalem özelliklerinin adları |
| 9 | [`ORTM`](../moduller/01-finans.md#ortm) | Kur farkı değerlemesi |
| 10 | [`OCRG`](../moduller/02-is-ortaklari.md#ocrg) | Müşteri ve satıcı grupları |
| 11 | [`OCPR`](../moduller/02-is-ortaklari.md#ocpr) | İlgili kişiler |
| 12 | [`OUSR`](../moduller/17-yonetim.md#ousr) | Program kullanıcıları |
| 26 | [`OMTH`](../moduller/01-finans.md#omth) | Dış mutabakat geçmişi (banka eşleme) |
| 27 | [`OCHH`](../moduller/08-banka.md#ochh) | Alınan çeklerin kartı (çek portföyü) |
| 29 | [`OBTD`](../moduller/01-finans.md#obtd) | Fiş yığınları listesi |
| 31 | [`OITW`](../moduller/05-stok.md#oitw) | Kalemin depo bazında miktarları ve hesapları (depo bakiyesi) |
| 32 | [`OADP`](../moduller/17-yonetim.md#oadp) | Yazdırma ayarları |
| 33 | [`OCLG`](../moduller/14-crm.md#oclg) | Aktiviteler |
| 34 | [`ORCR`](../moduller/01-finans.md#orcr) | Tekrarlayan muhasebe kayıtları |
| 35 | [`ONNM`](../moduller/17-yonetim.md#onnm) | Belge numaralama başlığı |
| 36 | [`OCRC`](../moduller/08-banka.md#ocrc) | Kredi kartı türleri |
| 37 | [`OCRN`](../moduller/01-finans.md#ocrn) | Para birimleri |
| 38 | [`OIDX`](../moduller/01-finans.md#oidx) | Endeksler (enflasyon düzeltmesi için) |
| 39 | [`OADM`](../moduller/17-yonetim.md#oadm) | Şirket ayarları |
| 40 | [`OCTG`](../moduller/02-is-ortaklari.md#octg) | Ödeme koşulları |
| 42 | [`OBNK`](../moduller/08-banka.md#obnk) | Banka ekstresi satırları |
| 43 | [`OMRC`](../moduller/05-stok.md#omrc) | Üreticiler |
| 44 | [`OCQG`](../moduller/02-is-ortaklari.md#ocqg) | Muhatap özelliklerinin adları |
| 45 | [`OTRC`](../moduller/01-finans.md#otrc) | Muhasebe işlem kodları |
| 48 | [`OALC`](../moduller/12-ithalat.md#oalc) | İthalat masrafı türleri |
| 49 | [`OSHP`](../moduller/02-is-ortaklari.md#oshp) | Sevkiyat türleri |
| 50 | [`OLGT`](../moduller/05-stok.md#olgt) | Uzunluk birimleri |
| 51 | [`OWGT`](../moduller/05-stok.md#owgt) | Ağırlık birimleri |
| 52 | [`OITB`](../moduller/05-stok.md#oitb) | Kalem grupları |
| 53 | [`OSLP`](../moduller/02-is-ortaklari.md#oslp) | Satış elemanları ve satın almacılar |
| 54 | [`OFLT`](../moduller/19-rapor-entegrasyon.md#oflt) | Kullanıcıların rapor seçim ölçütleri |
| 55 | [`OTRT`](../moduller/01-finans.md#otrt) | Kayıt şablonları |
| 56 | [`OARG`](../moduller/12-ithalat.md#oarg) | Gümrük grupları |
| 58 | [`OINM`](../moduller/05-stok.md#oinm) | Stok hareketleri görünümü (stok defteri) |
| 61 | [`OPRC`](../moduller/01-finans.md#oprc) | Masraf merkezleri |
| 62 | [`OOCR`](../moduller/01-finans.md#oocr) | Dağıtım kuralları |
| 63 | [`OPRJ`](../moduller/01-finans.md#oprj) | Proje kodları (muhasebe projesi) |
| 64 | [`OWHS`](../moduller/05-stok.md#owhs) | Depolar |
| 65 | [`OCOG`](../moduller/02-is-ortaklari.md#ocog) | Komisyon grupları |
| 66 | [`OITT`](../moduller/09-uretim.md#oitt) | Reçete (ürün ağacı) başlığı |
| 68 | [`OWKO`](../moduller/09-uretim.md#owko) | İş talimatları (eski üretim yapısı) |
| 70 | [`OCRP`](../moduller/08-banka.md#ocrp) | Kredi kartı ödeme yöntemleri |
| 71 | [`OCDT`](../moduller/08-banka.md#ocdt) | Kredi kartı ödeme vadeleri |
| 72 | [`OCRH`](../moduller/08-banka.md#ocrh) | Kredi kartı slipleri |
| 73 | [`OSCN`](../moduller/05-stok.md#oscn) | Muhatap katalog numaraları |
| 74 | [`OCRV`](../moduller/08-banka.md#ocrv) | Kredi kartı sliplerinin taksitleri |
| 75 | [`ORTT`](../moduller/01-finans.md#ortt) | Günlük döviz kurları |
| 76 | [`ODPT`](../moduller/08-banka.md#odpt) | Vadeli çek yatırma işlemleri |
| 77 | [`OBGT`](../moduller/01-finans.md#obgt) | Hesap bazında yıllık bütçe |
| 78 | [`OBGD`](../moduller/01-finans.md#obgd) | Bütçe dağıtım yöntemleri |
| 80 | [`OALT`](../moduller/17-yonetim.md#oalt) | Uyarı (alarm) tanımları |
| 81 | [`OALR`](../moduller/17-yonetim.md#oalr) | Gönderilen iç mesajlar ve uyarılar |
| 82 | [`OAIB`](../moduller/17-yonetim.md#oaib) | Kullanıcıların gelen kutusu |
| 83 | [`OAOB`](../moduller/17-yonetim.md#oaob) | Kullanıcıların giden kutusu |
| 84 | [`OCLS`](../moduller/14-crm.md#ocls) | Aktivite konuları |
| 85 | [`OSPG`](../moduller/07-fiyat.md#ospg) | Muhataba özel grup indirimleri (eski yapı) |
| 87 | [`OMLS`](../moduller/17-yonetim.md#omls) | Dağıtım listeleri |
| 91 | [`OBGS`](../moduller/01-finans.md#obgs) | Bütçe senaryoları |
| 93 | [`OUDG`](../moduller/17-yonetim.md#oudg) | Kullanıcı varsayılan değer grupları |
| 94 | [`OSRI`](../moduller/05-stok.md#osri) | Seri numaraları (eski yapı) |
| 95 | [`OFRT`](../moduller/01-finans.md#ofrt) | Mali tablo şablonları |
| 96 | [`OFRC`](../moduller/01-finans.md#ofrc) | Mali tablo şablonunun satırları (kategoriler) |
| 97 | [`OOPR`](../moduller/14-crm.md#oopr) | Satış fırsatları |
| 98 | [`OOIN`](../moduller/14-crm.md#ooin) | İlgi alanı tanımları |
| 99 | [`OOIR`](../moduller/14-crm.md#ooir) | İlgi düzeyi tanımları |
| 100 | [`OOSR`](../moduller/14-crm.md#oosr) | Bilgi kaynağı tanımları |
| 101 | [`OOST`](../moduller/14-crm.md#oost) | Fırsat aşamaları tanımı |
| 102 | [`OOFR`](../moduller/14-crm.md#oofr) | Fırsatın kapanma nedeni tanımları |
| 103 | [`OCLT`](../moduller/14-crm.md#oclt) | Aktivite türleri |
| 104 | [`OCLO`](../moduller/14-crm.md#oclo) | Toplantı yerleri |
| 106 | [`OIBT`](../moduller/05-stok.md#oibt) | Partilerin depo bazında miktarı (eski yapı) |
| 107 | [`OALI`](../moduller/05-stok.md#oali) | Alternatif kalemler |
| 108 | [`OPRT`](../moduller/14-crm.md#oprt) | Partner tanımları |
| 109 | [`OCMT`](../moduller/14-crm.md#ocmt) | Rakip tanımları |
| 111 | [`OFPR`](../moduller/01-finans.md#ofpr) | Kayıt dönemleri (mali dönemler) |
| 118 | [`OUBR`](../moduller/15-insan-kaynaklari.md#oubr) | Çalışan ve kullanıcı şubeleri |
| 119 | [`OUDP`](../moduller/15-insan-kaynaklari.md#oudp) | Departmanlar |
| 120 | [`OWST`](../moduller/17-yonetim.md#owst) | Onay aşamaları |
| 121 | [`OWTM`](../moduller/17-yonetim.md#owtm) | Onay şablonları |
| 122 | [`OWDD`](../moduller/17-yonetim.md#owdd) | Onay bekleyen ve onaylanan belgeler |
| 123 | [`OCHD`](../moduller/08-banka.md#ochd) | Ödeme çeki taslakları |
| 124 | [`CINF`](../moduller/17-yonetim.md#cinf) | Şirket veritabanının sürümü ve yerelleştirmesi |
| 125 | [`OEXD`](../moduller/12-ithalat.md#oexd) | Belgedeki ek masraf türleri (nakliye, ambalaj gibi) |
| 126 | [`OSTA`](../moduller/11-vergi.md#osta) | Vergi bileşenleri (vergi daireleri) |
| 127 | [`OSTT`](../moduller/11-vergi.md#ostt) | Vergi bileşeni türleri |
| 128 | [`OSTC`](../moduller/11-vergi.md#ostc) | Vergi kodları (vergi kodlu yerelleştirmeler) |
| 129 | [`OCRY`](../moduller/02-is-ortaklari.md#ocry) | Ülkeler |
| 130 | [`OCST`](../moduller/02-is-ortaklari.md#ocst) | İller veya eyaletler |
| 131 | [`OADF`](../moduller/02-is-ortaklari.md#oadf) | Adres biçimleri |
| 133 | [`OCDC`](../moduller/02-is-ortaklari.md#ocdc) | Vade (erken ödeme) indirimi tanımları |
| 134 | [`OQCN`](../moduller/17-yonetim.md#oqcn) | Sorgu kategorileri |
| 136 | [`ODMW`](../moduller/19-rapor-entegrasyon.md#odmw) | Veri aktarma (dışa verme) paketleri |
| 138 | [`OIDC`](../moduller/02-is-ortaklari.md#oidc) | Belge göstergeleri |
| 141 | [`OQWZ`](../moduller/19-rapor-entegrasyon.md#oqwz) | Sorgu sihirbazıyla hazırlanan sorgular |
| 142 | [`OASG`](../moduller/01-finans.md#oasg) | Hesap bölümü tanımları (bölümlü hesap planı) |
| 143 | [`OASC`](../moduller/01-finans.md#oasc) | Hesap bölümlerinin değerleri |
| 144 | [`OLCT`](../moduller/05-stok.md#olct) | Yerler (lokasyonlar) |
| 146 | [`OCYC`](../moduller/05-stok.md#ocyc) | Tekrar döngüleri (sayım, MRP gibi) |
| 147 | [`OPYM`](../moduller/08-banka.md#opym) | Ödeme yöntemleri (toplu ödeme için) |
| 149 | [`ORIT`](../moduller/11-vergi.md#orit) | İhtar faiz oranları |
| 150 | [`OBPP`](../moduller/02-is-ortaklari.md#obpp) | Muhatap öncelikleri |
| 151 | [`ODUN`](../moduller/02-is-ortaklari.md#odun) | İhtar seviyeleri |
| 152 | [`CUFD`](../moduller/17-yonetim.md#cufd) | Kullanıcı tanımlı alanlar (UDF) |
| 153 | [`OUTB`](../moduller/17-yonetim.md#outb) | Kullanıcı tanımlı tablolar (UDT) |
| 155 | [`OPYD`](../moduller/08-banka.md#opyd) | Ödeme koşusu varsayılanları |
| 157 | [`OPWZ`](../moduller/08-banka.md#opwz) | Ödeme sihirbazı çalıştırmaları |
| 158 | [`OPEX`](../moduller/08-banka.md#opex) | Ödeme dosyasına aktarılan ödemeler |
| 159 | [`OPYB`](../moduller/02-is-ortaklari.md#opyb) | Ödeme blokajı nedenleri |
| 160 | [`OUQR`](../moduller/17-yonetim.md#ouqr) | Kayıtlı kullanıcı sorguları |
| 161 | [`OCBI`](../moduller/01-finans.md#ocbi) | Merkez bankası göstergeleri |
| 167 | [`OSCS`](../moduller/13-servis.md#oscs) | Servis çağrısı durumları |
| 168 | [`OSCT`](../moduller/13-servis.md#osct) | Servis çağrısı türleri |
| 169 | [`OSCP`](../moduller/13-servis.md#oscp) | Servis sorun türleri |
| 170 | [`OCTT`](../moduller/13-servis.md#octt) | Servis sözleşmesi şablonları |
| 171 | [`OHEM`](../moduller/15-insan-kaynaklari.md#ohem) | Çalışan kartları |
| 172 | [`OHTY`](../moduller/15-insan-kaynaklari.md#ohty) | Çalışan türleri (roller) |
| 173 | [`OHST`](../moduller/15-insan-kaynaklari.md#ohst) | Çalışan durumları |
| 174 | [`OHTR`](../moduller/15-insan-kaynaklari.md#ohtr) | İşten ayrılma nedenleri |
| 175 | [`OHED`](../moduller/15-insan-kaynaklari.md#ohed) | Eğitim türleri |
| 176 | [`OINS`](../moduller/13-servis.md#oins) | Müşteri ekipman kartları (satılan seri numaralı ürünler) |
| 177 | [`OAGP`](../moduller/02-is-ortaklari.md#oagp) | Aracılar |
| 178 | [`OWHT`](../moduller/11-vergi.md#owht) | Stopaj kodları |
| 180 | [`OVTR`](../moduller/11-vergi.md#ovtr) | Kaydedilmiş vergi raporları |
| 183 | [`OFRM`](../moduller/19-rapor-entegrasyon.md#ofrm) | Elektronik dosya biçimleri (banka ve e-belge dosyaları) |
| 184 | [`OPID`](../moduller/01-finans.md#opid) | Dönem göstergeleri |
| 186 | [`OHLD`](../moduller/02-is-ortaklari.md#ohld) | Tatil takvimleri |
| 187 | [`OCRB`](../moduller/02-is-ortaklari.md#ocrb) | Muhatabın banka hesapları |
| 188 | [`OSST`](../moduller/13-servis.md#osst) | Çözüm durumları |
| 189 | [`OSLT`](../moduller/13-servis.md#oslt) | Çözüm bilgi bankası |
| 190 | [`OCTR`](../moduller/13-servis.md#octr) | Servis sözleşmeleri |
| 191 | [`OSCL`](../moduller/13-servis.md#oscl) | Servis çağrıları |
| 192 | [`OSCO`](../moduller/13-servis.md#osco) | Servis çağrısı kanalları (telefon, e-posta gibi) |
| 193 | [`OUKD`](../moduller/17-yonetim.md#oukd) | Kullanıcı tablolarına eklenen indeksler |
| 194 | [`OQUE`](../moduller/13-servis.md#oque) | Servis kuyrukları |
| 196 | [`ODUT`](../moduller/02-is-ortaklari.md#odut) | İhtar koşulları |
| 197 | [`ODWZ`](../moduller/11-vergi.md#odwz) | İhtar sihirbazı çalıştırmaları |
| 198 | [`OFCT`](../moduller/09-uretim.md#ofct) | Satış tahminleri başlığı |
| 199 | [`OMSN`](../moduller/09-uretim.md#omsn) | MRP senaryoları |
| 200 | [`OTER`](../moduller/02-is-ortaklari.md#oter) | Satış bölgeleri |
| 201 | [`OOND`](../moduller/02-is-ortaklari.md#oond) | Sektörler |
| 205 | [`OPKG`](../moduller/05-stok.md#opkg) | Paket türleri |
| 206 | [`OUDO`](../moduller/17-yonetim.md#oudo) | Kullanıcı tanımlı nesneler (UDO) |
| 207 | [`ODOW`](../moduller/17-yonetim.md#odow) | Veri sahipliği |
| 208 | [`ODOX`](../moduller/17-yonetim.md#odox) | Veri sahipliği istisnaları |
| 210 | [`OHPS`](../moduller/15-insan-kaynaklari.md#ohps) | Pozisyonlar |
| 211 | [`OHTM`](../moduller/15-insan-kaynaklari.md#ohtm) | Ekipler |
| 212 | [`OORL`](../moduller/14-crm.md#oorl) | İş ortağı ilişki türleri |
| 213 | [`ORCM`](../moduller/09-uretim.md#orcm) | MRP sipariş önerileri |
| 214 | [`OUPT`](../moduller/17-yonetim.md#oupt) | Yetki ağacı |
| 215 | [`OPDT`](../moduller/17-yonetim.md#opdt) | Belgelere eklenen hazır metinler |
| 216 | [`OBOX`](../moduller/11-vergi.md#obox) | Beyanname kutusu tanımları |
| 217 | [`OCLA`](../moduller/14-crm.md#ocla) | Görev durumları |
| 220 | [`OACP`](../moduller/01-finans.md#oacp) | Dönem kategorileri |
| 221 | [`OATC`](../moduller/17-yonetim.md#oatc) | Ek dosya kaydı başlığı |
| 222 | [`OGFL`](../moduller/19-rapor-entegrasyon.md#ogfl) | Kullanıcıların ekran tablosu süzgeçleri |
| 223 | [`OLNG`](../moduller/17-yonetim.md#olng) | Diller |
| 224 | [`OMLT`](../moduller/17-yonetim.md#omlt) | Çok dilli alan çevirileri başlığı |
| 230 | [`OSVR`](../moduller/08-banka.md#osvr) | Kaydedilmiş elle banka mutabakatları |
| 231 | [`DSC1`](../moduller/08-banka.md#dsc1) | Şirketin banka hesapları |
| 232 | [`RDOC`](../moduller/17-yonetim.md#rdoc) | Yazdırma tasarımları (PLD ve Crystal Reports) |
| 233 | [`ODGP`](../moduller/17-yonetim.md#odgp) | Belge üretme sihirbazı parametre setleri |
| 238 | [`OACG`](../moduller/01-finans.md#oacg) | Ana hesap kategorileri (rapor sınıfları) |
| 239 | [`OBCA`](../moduller/08-banka.md#obca) | Banka masrafının kime ait olduğunu gösteren kodlar |
| 241 | [`OCFT`](../moduller/01-finans.md#ocft) | Nakit akışı hareketleri |
| 242 | [`OCFW`](../moduller/01-finans.md#ocfw) | Nakit akışı kalemleri |
| 247 | [`OBPL`](../moduller/17-yonetim.md#obpl) | Şubeler (iş yerleri) |
| 251 | [`ODIM`](../moduller/01-finans.md#odim) | Maliyet muhasebesi boyutları |
| 265 | [`OCNT`](../moduller/02-is-ortaklari.md#ocnt) | İlçe tanımları |
| 267 | [`ODTY`](../moduller/08-banka.md#odty) | Senet belge türleri |
| 268 | [`OPTF`](../moduller/08-banka.md#optf) | Senet portföyleri |
| 269 | [`OIST`](../moduller/08-banka.md#oist) | Senet talimatları |
| 290 | [`ORSC`](../moduller/09-uretim.md#orsc) | Kaynaklar |
| 291 | [`ORSG`](../moduller/09-uretim.md#orsg) | Kaynak özelliklerinin adları |
| 292 | [`ORSB`](../moduller/09-uretim.md#orsb) | Kaynak grupları |
| 321 | [`OITR`](../moduller/01-finans.md#oitr) | İç mutabakat (kapatma) başlığı |
| 1179 | [`ODRF`](../moduller/18-taslak.md#odrf) | Depo transferi taslağı |
| 10000044 | [`OBTN`](../moduller/05-stok.md#obtn) | Parti (lot) kartları |
| 10000045 | [`OSRN`](../moduller/05-stok.md#osrn) | Seri numarası kartları |
| 10000062 | [`OIVK`](../moduller/05-stok.md#oivk) | Değerleme katmanlarının sıra numaraları |
| 10000196 | [`RTYP`](../moduller/17-yonetim.md#rtyp) | Yazdırma tasarımlarının belge türleri |
| 10000197 | [`OUGP`](../moduller/05-stok.md#ougp) | Ölçü birimi grupları |
| 10000199 | [`OUOM`](../moduller/05-stok.md#ouom) | Ölçü birimleri |
| 10000203 | [`OBFC`](../moduller/05-stok.md#obfc) | Raf yeri alanlarının ayarı (alt seviye ve özellik adları) |
| 10000204 | [`OBAT`](../moduller/05-stok.md#obat) | Raf yeri özelliklerinin değerleri |
| 10000205 | [`OBSL`](../moduller/05-stok.md#obsl) | Raf yeri alt seviyelerinin değerleri |
| 10000206 | [`OBIN`](../moduller/05-stok.md#obin) | Depo raf yerleri |
| 231000000 | [`OUGR`](../moduller/17-yonetim.md#ougr) | Yetki grupları |
| 234000004 | [`OEGP`](../moduller/02-is-ortaklari.md#oegp) | E-posta grupları |
| 234000021 | [`OPMG`](../moduller/16-proje.md#opmg) | Proje kartları (proje yönetimi modülü) |
| 310000001 | [`OIQI`](../moduller/05-stok.md#oiqi) | Stok açılış bakiyesi belgesi başlığı |
| 310000008 | [`OBTW`](../moduller/05-stok.md#obtw) | Partinin depodaki ek özellikleri |
| 540000040 | [`ORCP`](../moduller/17-yonetim.md#orcp) | Yinelenen işlem şablonları (abonelik faturası gibi) |
| 540000042 | [`OCCT`](../moduller/01-finans.md#occt) | Masraf merkezi türleri |
| 540000048 | [`OACR`](../moduller/01-finans.md#oacr) | Tahakkuk türleri |
| 1210000000 | [`OCPT`](../moduller/07-fiyat.md#ocpt) | Kampanya türleri |
| 1250000025 | [`OOAT`](../moduller/07-fiyat.md#ooat) | Çerçeve (blanket) anlaşmalar |
| 1320000000 | [`OKPI`](../moduller/19-rapor-entegrasyon.md#okpi) | Performans göstergeleri (KPI) |
| 1320000002 | [`OTGG`](../moduller/07-fiyat.md#otgg) | Hedef gruplar |
| 1320000012 | [`OCPN`](../moduller/07-fiyat.md#ocpn) | Pazarlama kampanyaları |
| 1470000000 | [`ODTP`](../moduller/10-duran-varlik.md#odtp) | Amortisman türleri |
| 1470000002 | [`OADT`](../moduller/10-duran-varlik.md#oadt) | Duran varlık hesap belirleme |
| 1470000003 | [`ODPA`](../moduller/10-duran-varlik.md#odpa) | Amortisman alanları (yasal, IFRS gibi ayrı değerleme görünümleri) |
| 1470000004 | [`ODPP`](../moduller/10-duran-varlik.md#odpp) | Amortisman türü havuzları |
| 1470000032 | [`OACS`](../moduller/10-duran-varlik.md#oacs) | Duran varlık sınıfları |
| 1470000046 | [`OAGS`](../moduller/10-duran-varlik.md#oags) | Duran varlık grupları |
| 1470000048 | [`ODMC`](../moduller/05-stok.md#odmc) | Gelişmiş hesap belirlemede kullanılan ölçütler (stok) |
| 1470000057 | [`OGAR`](../moduller/01-finans.md#ogar) | Gelişmiş hesap belirleme kuralları |
| 1470000060 | [`OACD`](../moduller/10-duran-varlik.md#oacd) | Aktifleştirme alacak dekontu |
| 1470000062 | [`OBCD`](../moduller/05-stok.md#obcd) | Barkodlar |
| 1470000077 | [`OEDG`](../moduller/07-fiyat.md#oedg) | İndirim grupları |
| 1470000092 | [`OCCS`](../moduller/05-stok.md#occs) | Depo sayım döngüsü ayarı |

### `CANCELED`: belgenin iptal durumu

| Kod | Anlamı |
|---|---|
| `N` | Geçerli belge |
| `Y` | İptal edilmiş belge |
| `C` | Başka bir belgeyi iptal eden belge |

Bir belge iptal edilince silinmez: eskisi `Y` olur, yanına `C` işaretli ters belge yazılır. `CANCELED = 'N'` ikisini de dışarıda bırakır. `CANCELED <> 'Y'` yazarsanız ters belge raporda kalır. Tahsilat ve ödemede alanın adı `Canceled` olur, yalnızca `N` ve `Y` değerlerini alır.

### `DocStatus`, `LineStatus`: belge ve satır durumu

| Kod | Anlamı |
|---|---|
| `O` | Açık |
| `C` | Kapalı |

Kapalı, işin bittiği anlamına gelir; iptal demek değildir. Fatura tamamen ödenince kapanır.

### `DocType`: belge türü

Pazarlama belgelerinde:

| Kod | Anlamı |
|---|---|
| `I` | Kalemli belge |
| `S` | Hizmet belgesi (satırda kalem kodu yoktur) |

Tahsilat ve ödemede (`ORCT`, `OVPM`) aynı adlı alan karşı tarafı gösterir: `C` müşteri, `S` satıcı, `A` ana hesap.

### `CardType`: muhatap türü

| Kod | Anlamı |
|---|---|
| `C` | Müşteri |
| `S` | Satıcı |
| `L` | Potansiyel müşteri |

### `ItemType`: kalem türü

| Kod | Anlamı |
|---|---|
| `I` | Kalem |
| `L` | İşçilik |
| `T` | Seyahat |
| `F` | Duran varlık |

### `EvalSystem`: maliyet yöntemi

| Kod | Anlamı |
|---|---|
| `A` | Hareketli ortalama |
| `F` | FIFO |
| `S` | Standart maliyet |
| `B` | Seri/parti |

### `TreeType`: reçete türü

| Kod | Anlamı |
|---|---|
| `N` | Reçete yok |
| `P` | Üretim |
| `S` | Satış |
| `A` | Montaj |
| `T` | Şablon |

### `OWOR.Status`: üretim emri durumu

| Kod | Anlamı |
|---|---|
| `P` | Planlandı |
| `R` | Onaylandı (üretime açık) |
| `L` | Kapandı |
| `C` | İptal |

### `WddStatus`: onay durumu

| Kod | Anlamı |
|---|---|
| `-` | Onay süreci yok |
| `W` | Bekliyor |
| `Y` | Onaylandı |
| `N` | Reddedildi |
| `P` | Belge oluşturuldu |
| `A` | Onaylayan oluşturdu |
| `C` | İptal |

### `OFPR.PeriodStat`: dönem durumu

| Kod | Anlamı |
|---|---|
| `N` | Açık |
| `S` | Satış hariç açık |
| `C` | Dönem kapanışı |
| `Y` | Kilitli |
| `A` | Arşivlendi |

### `OBOE.BoeStatus`: poliçe ve senet durumu

| Kod | Anlamı |
|---|---|
| `G` | Oluşturuldu |
| `S` | Gönderildi |
| `D` | Yatırıldı |
| `P` | Ödendi |
| `C` | İptal |
| `L` | Kapalı |
| `F` | Başarısız |
| `V` | Satıcıya verildi |

### `OPKL.Status`: ayırma (toplama) listesi durumu

| Kod | Anlamı |
|---|---|
| `R` | Ayırmaya verildi |
| `P` | Kısmen toplandı |
| `Y` | Toplandı |
| `D` | Kısmen teslim edildi |
| `C` | Kapalı |

### `OSCL.status`: servis çağrısı durumu

| Kod | Anlamı |
|---|---|
| `-3` | Açık |
| `-2` | Beklemede * |
| `-1` | Kapalı * |

Kendi tanımladığınız durumlar artı numara alır; tamamı [`OSCS`](../moduller/13-servis.md#oscs) tablosundadır.

### `OCLG.Action`: aktivite çeşidi

| Kod | Anlamı |
|---|---|
| `C` | Telefon |
| `M` | Toplantı |
| `T` | Görev |
| `E` | Not |
| `P` | Kampanya |
| `N` | Diğer |

### `OOPR.Status`: fırsat durumu

| Kod | Anlamı |
|---|---|
| `O` | Açık |
| `W` | Kazanıldı |
| `L` | Kaybedildi |

## Değişiklik geçmişi nasıl okunur?

- Kart ve belgelerin eski hâlleri `A` ile başlayan tablolarda durur: `ACRD` (muhatap), `AITM` (kalem), `ADOC` ve `ADO1` (bütün belgeler).
- Aynı kaydın hâlleri `LogInstanc` ile sıralanır. Kim ve ne zaman sorusunun cevabı `UserSign2` ve `UpdateDate` alanlarındadır.
- Güncel hâl ana tablodadır. Karşılaştırma için [muhatap kartı değişiklikleri](raporlar/15-muhatap-kart-degisiklikleri.sql) raporunu örnek alın.
- Geçmiş kayıtları temizlenmiş olabilir; temizlikler [`OCLC`](../moduller/17-yonetim.md#oclc) tablosunda görülür.

## Tutar, para birimi ve saat alanları

- Son eki olmayan tutar yerel para birimidir (`DocTotal`). `FC` döviz, `Sy` veya `SC` sistem para birimidir (`DocTotalFC`, `DocTotalSy`). Satırda döviz tutarı `TotalFrgn` alanındadır.
- Yerel para birimi `OADM.MainCurncy`, sistem para birimi `OADM.SysCurrncy` alanındadır.
- Saatler sayı olarak durur: `DocTime = 930` saat 09:30, `CreateTS = 93015` saat 09:30:15 demektir.
- `Y`/`N` alanları tek karakterlik metindir, bit değildir.
