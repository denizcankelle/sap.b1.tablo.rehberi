# Geçmiş (Değişiklik Kayıtları) Modülü

[← Ana sayfa](../README.md) · 221 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AACT`](#aact) | OACT geçmişi: hesap planı: ana hesap kartları | 13 |
| [`AJDT`](#ajdt) | OJDT geçmişi: muhasebe fişi başlığı (yevmiye kaydı) | 13 |
| [`AJD1`](#ajd1) | JDT1 geçmişi: muhasebe fişi satırları | 12 |
| [`AJD2`](#ajd2) | JDT2 geçmişi: muhasebe fişinin stopaj satırları | 11 |
| [`AFPR`](#afpr) | OFPR geçmişi: kayıt dönemleri (mali dönemler) | 13 |
| [`AACP`](#aacp) | OACP geçmişi: dönem kategorileri: mali yıl ve o yılın varsayılan hesapları | 13 |
| [`ARTT`](#artt) | ORTT geçmişi: günlük döviz kurları | 8 |
| [`APRC`](#aprc) | OPRC geçmişi: masraf merkezleri | 13 |
| [`AOCR`](#aocr) | OOCR geçmişi: dağıtım kuralları | 12 |
| [`AOC1`](#aoc1) | OCR1 geçmişi: dağıtım kuralının masraf merkezleri | 10 |
| [`APRJ`](#aprj) | OPRJ geçmişi: proje kodları (muhasebe projesi) | 10 |
| [`AGAR`](#agar) | OGAR geçmişi: gelişmiş hesap belirleme kuralları | 13 |
| [`ARTS`](#arts) | ORTS geçmişi: rapor için tutulan enflasyon endeksi ve döviz kurları | 8 |
| [`AMDR`](#amdr) | OMDR geçmişi: elle dağıtım kuralı: belge satırında tek seferlik masraf merkezi dağılımı | 13 |
| [`AMDR1`](#amdr1) | MDR1 geçmişi: elle dağıtım kuralının masraf merkezleri | 10 |
| [`ACEM`](#acem) | OCEM geçmişi: maliyet unsurları | 7 |
| [`ACPA1`](#acpa1) | CPA1 geçmişi: mali yılın yarı mamul hesap eşleştirmesi | 5 |
| [`ACRD`](#acrd) | OCRD geçmişi: muhatap ana verileri: müşteri, satıcı ve potansiyel müşteri kartları | 14 |
| [`ACR1`](#acr1) | CRD1 geçmişi: muhatabın fatura ve teslimat adresleri | 13 |
| [`ACR2`](#acr2) | CRD2 geçmişi: muhatabın kullanabildiği ödeme yöntemleri | 4 |
| [`ACR4`](#acr4) | CRD4 geçmişi: muhatap için izin verilen stopaj kodları | 3 |
| [`ACR5`](#acr5) | CRD5 geçmişi: muhatabın ödeme tarihleri | 3 |
| [`ACR7`](#acr7) | CRD7 geçmişi: muhatap adreslerinin ülkeye özel vergi kimlikleri | 9 |
| [`ACRB`](#acrb) | OCRB geçmişi: muhatabın banka hesapları | 13 |
| [`ACPR`](#acpr) | OCPR geçmişi: ilgili kişiler | 12 |
| [`ACTG`](#actg) | OCTG geçmişi: ödeme koşulları | 13 |
| [`ATG1`](#atg1) | CTG1 geçmişi: ödeme koşulunun taksitleri | 6 |
| [`ADOC`](#adoc) | Belge geçmişi: bütün belge türlerinin eski hâlleri | 21 |
| [`ADO1`](#ado1) | Belge geçmişi: kalem ve hizmet satırları | 15 |
| [`ADO2`](#ado2) | Belge geçmişi: ek masrafın satırlara dağılımı | 13 |
| [`ADO3`](#ado3) | Belge geçmişi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi) | 12 |
| [`ADO4`](#ado4) | Belge geçmişi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar) | 12 |
| [`ADO5`](#ado5) | Belge geçmişi: stopaj satırları | 12 |
| [`ADO6`](#ado6) | Belge geçmişi: taksitler | 12 |
| [`ADO7`](#ado7) | Belge geçmişi: sevkiyat paketleri | 7 |
| [`ADO8`](#ado8) | Belge geçmişi: paketlerin içindeki kalemler | 9 |
| [`ADO9`](#ado9) | Belge geçmişi: belgeden düşülen avans faturaları | 12 |
| [`ADO10`](#ado10) | Belge geçmişi: metin ve ara toplam satırları | 8 |
| [`ADO11`](#ado11) | Belge geçmişi: düşülen avansların KDV grubu bazında ayrıntısı | 12 |
| [`ADO12`](#ado12) | Belge geçmişi: vergi eki ve parçalı adres bilgileri | 11 |
| [`ADO19`](#ado19) | Belge geçmişi: satırların raf yeri dağılımı | 12 |
| [`ADO21`](#ado21) | Belge geçmişi: ilişkili belge referansları | 11 |
| [`ADO13`](#ado13) | Belge geçmişi: ek masrafların satırlara dağılmış hâli (vergi ve ödeme bilgisiyle) | 13 |
| [`ADO14`](#ado14) | Belge geçmişi: montaj reçetesi bileşenleri | 11 |
| [`ADO15`](#ado15) | Belge geçmişi: düşülen avansın vergi ayrıntısı | 11 |
| [`ADO25`](#ado25) | Belge geçmişi: KDV grubu bazında matrah ve vergi toplamı | 11 |
| [`AITM`](#aitm) | OITM geçmişi: kalem (stok) ana verileri: malzeme, hizmet ve duran varlık kartları | 14 |
| [`AITW`](#aitw) | OITW geçmişi: kalemin depo bazında miktarları ve hesapları (depo bakiyesi) | 14 |
| [`AITB`](#aitb) | OITB geçmişi: kalem grupları | 13 |
| [`AWHS`](#awhs) | OWHS geçmişi: depolar | 13 |
| [`ABTN`](#abtn) | OBTN geçmişi: parti (lot) kartları | 13 |
| [`ABTW`](#abtw) | OBTW geçmişi: partinin depodaki ek özellikleri | 10 |
| [`ASRN`](#asrn) | OSRN geçmişi: seri numarası kartları | 13 |
| [`ABIN`](#abin) | OBIN geçmişi: depo raf yerleri | 13 |
| [`ABSL`](#absl) | OBSL geçmişi: raf yeri alt seviyelerinin değerleri | 9 |
| [`ABFC`](#abfc) | OBFC geçmişi: raf yeri alanlarının ayarı (alt seviye ve özellik adları) | 10 |
| [`ABAT`](#abat) | OBAT geçmişi: raf yeri özelliklerinin değerleri | 8 |
| [`AINC`](#ainc) | OINC geçmişi: stok sayım belgesi başlığı | 14 |
| [`AIN1`](#ain1) | INC1 geçmişi: stok sayım belgesi satırları | 11 |
| [`AIN2`](#ain2) | INC2 geçmişi: sayım satırının ölçü birimi ayrıntısı | 9 |
| [`AIN3`](#ain3) | INC3 geçmişi: sayım satırının seri/parti ayrıntısı | 9 |
| [`AIQR`](#aiqr) | OIQR geçmişi: stok sayım farkı kaydı (stok kaydetme) başlığı | 14 |
| [`AQR1`](#aqr1) | IQR1 geçmişi: stok sayım farkı satırları | 11 |
| [`AIQI`](#aiqi) | OIQI geçmişi: stok açılış bakiyesi belgesi başlığı | 14 |
| [`AQI1`](#aqi1) | IQI1 geçmişi: stok açılış bakiyesi satırları | 11 |
| [`AMRV`](#amrv) | OMRV geçmişi: stok yeniden değerleme başlığı | 13 |
| [`AMR1`](#amr1) | MRV1 geçmişi: stok yeniden değerleme satırları | 11 |
| [`AMR2`](#amr2) | MRV2 geçmişi: yeniden değerlemenin FIFO katmanları | 9 |
| [`AKL2`](#akl2) | PKL2 geçmişi: ayırma satırının raf ve seri/parti ayrıntısı | 9 |
| [`AUOM`](#auom) | OUOM geçmişi: ölçü birimleri | 13 |
| [`AUGP`](#augp) | OUGP geçmişi: ölçü birimi grupları | 9 |
| [`AUG1`](#aug1) | UGP1 geçmişi: ölçü birimi grubunun çevrimleri | 7 |
| [`AIT2`](#ait2) | ITM2 geçmişi: kalemin satıcıları | 3 |
| [`AIN4`](#ain4) | INC4 geçmişi: stok sayımında ekip hâlinde sayanlar | 7 |
| [`AIN8`](#ain8) | INC8 geçmişi: stok sayımında bireysel sayanlar | 7 |
| [`AIN5`](#ain5) | INC5 geçmişi: stok sayımında ekip hâlinde sayılan miktarlar | 5 |
| [`AIN9`](#ain9) | INC9 geçmişi: stok sayımında bireysel sayılan miktarlar | 5 |
| [`AIN6`](#ain6) | INC6 geçmişi: stok sayımında ekip hâlinde sayılan miktarların ölçü birimi ayrıntısı | 7 |
| [`AIN10`](#ain10) | INC10 geçmişi: stok sayımında bireysel sayılan miktarların ölçü birimi ayrıntısı | 7 |
| [`AIN7`](#ain7) | INC7 geçmişi: stok sayımında ekip hâlinde sayılan seri ve partiler | 9 |
| [`AIN11`](#ain11) | INC11 geçmişi: stok sayımında bireysel sayılan seri ve partiler | 9 |
| [`AIN12`](#ain12) | INC12 geçmişi: stok sayımında ilişkili belge referansları | 9 |
| [`AQR2`](#aqr2) | IQR2 geçmişi: sayım farkı kaydının ölçü birimi ayrıntısı | 9 |
| [`AQR3`](#aqr3) | IQR3 geçmişi: sayım farkı kaydının seri ve parti ayrıntısı | 8 |
| [`AQI2`](#aqi2) | IQI2 geçmişi: açılış stokunun seri ve parti ayrıntısı | 8 |
| [`AIGW`](#aigw) | OIGW geçmişi: kalem grubunun depodaki varsayılan rafı | 9 |
| [`ADMC`](#admc) | ODMC geçmişi: gelişmiş hesap belirlemede kullanılan ölçütler (stok) | 10 |
| [`APLN`](#apln) | OPLN geçmişi: fiyat listeleri | 13 |
| [`AIT1`](#ait1) | ITM1 geçmişi: kalemin fiyat listelerindeki fiyatları | 11 |
| [`AIT9`](#ait9) | ITM9 geçmişi: kalemin ölçü birimine özel fiyatları | 11 |
| [`ASPP`](#aspp) | OSPP geçmişi: muhataba özel fiyatlar | 14 |
| [`ASP1`](#asp1) | SPP1 geçmişi: özel fiyatın tarih dönemleri | 11 |
| [`ASP2`](#asp2) | SPP2 geçmişi: özel fiyatın miktar kademeleri | 10 |
| [`AEDG`](#aedg) | OEDG geçmişi: indirim grupları | 11 |
| [`ADG1`](#adg1) | EDG1 geçmişi: indirim gruplarının satırları | 9 |
| [`ACPN`](#acpn) | OCPN geçmişi: pazarlama kampanyaları | 13 |
| [`ACP1`](#acp1) | CPN1 geçmişi: kampanyanın hedef muhatapları | 11 |
| [`ACP2`](#acp2) | CPN2 geçmişi: kampanyanın kalemleri | 7 |
| [`ACP3`](#acp3) | CPN3 geçmişi: kampanyanın iş ortakları (partnerler) | 7 |
| [`AOAT`](#aoat) | OOAT geçmişi: çerçeve (blanket) anlaşmalar | 12 |
| [`AOA1`](#aoa1) | OAT1 geçmişi: çerçeve anlaşma satırları | 11 |
| [`AOA2`](#aoa2) | OAT2 geçmişi: çerçeve anlaşmanın teslim planı | 11 |
| [`ARCT`](#arct) | ORCT geçmişi: tahsilat (gelen ödeme) başlığı | 14 |
| [`ARC1`](#arc1) | RCT1 geçmişi: tahsilatın çekleri | 11 |
| [`ARC2`](#arc2) | RCT2 geçmişi: tahsilatın kapattığı belgeler | 9 |
| [`ARC3`](#arc3) | RCT3 geçmişi: tahsilatın kredi kartı ödemeleri | 11 |
| [`ARC4`](#arc4) | RCT4 geçmişi: hesaba yapılan tahsilatın satırları | 11 |
| [`ARC6`](#arc6) | RCT6 geçmişi: tahsilatın stopaj satırları | 9 |
| [`ACHO`](#acho) | OCHO geçmişi: verilen çekler (ödeme çekleri) | 13 |
| [`ACH1`](#ach1) | CHO1 geçmişi: verilen çekin açıklama satırları | 12 |
| [`ABOE`](#aboe) | OBOE geçmişi: senetler ve poliçeler (alınan ve verilen) | 13 |
| [`ADS1`](#ads1) | DSC1 geçmişi: şirketin banka hesapları | 12 |
| [`ACRC`](#acrc) | OCRC geçmişi: kredi kartı türleri | 11 |
| [`ABTC`](#abtc) | OBTC geçmişi: banka işlem kodları (iç kodlar) | 9 |
| [`ABT1`](#abt1) | BTC1 geçmişi: banka işlem kodunun hesapları | 7 |
| [`ABOC`](#aboc) | OBOC geçmişi: bankanın kendi işlem kodlarının grupları | 6 |
| [`ABO1`](#abo1) | BOC1 geçmişi: bankanın işlem kodu ile programdaki kodun eşleşmesi | 6 |
| [`ACH2`](#ach2) | CHO2 geçmişi: ödeme çeklerinin yazdırılma geçmişi | 6 |
| [`ARC7`](#arc7) | RCT7 geçmişi: tahsilatın kapattığı belgelerdeki vergi payı | 9 |
| [`ATT1`](#att1) | ITT1 geçmişi: reçete bileşenleri | 11 |
| [`ATT2`](#att2) | ITT2 geçmişi: reçetenin rota aşamaları | 7 |
| [`AWOR`](#awor) | OWOR geçmişi: üretim emri başlığı | 14 |
| [`AWO1`](#awo1) | WOR1 geçmişi: üretim emri bileşenleri ve kaynakları | 11 |
| [`AWO2`](#awo2) | WOR2 geçmişi: üretim emrinin bağlı olduğu satış siparişleri | 5 |
| [`AWO4`](#awo4) | WOR4 geçmişi: üretim emrinin rota aşamaları | 9 |
| [`AWO5`](#awo5) | WOR5 geçmişi: üretim emrinin ilişkili belgeleri | 9 |
| [`ARST`](#arst) | ORST geçmişi: rota aşaması tanımları | 7 |
| [`ARSC`](#arsc) | ORSC geçmişi: kaynaklar: makine, işçilik ve diğer üretim kaynakları | 13 |
| [`ARSC1`](#arsc1) | RSC1 geçmişi: kaynağın depoları | 4 |
| [`ARSC2`](#arsc2) | RSC2 geçmişi: kaynağın fiyatları | 5 |
| [`ARSC4`](#arsc4) | RSC4 geçmişi: kaynağa bağlı çalışanlar | 3 |
| [`ARSC6`](#arsc6) | RSC6 geçmişi: kaynağın günlük kapasitesi | 9 |
| [`ARSB`](#arsb) | ORSB geçmişi: kaynak grupları | 12 |
| [`AWO3`](#awo3) | WOR3 geçmişi: üretim emri kapanışında sapmaların stoka dağıtımı | 10 |
| [`ARSC3`](#arsc3) | RSC3 geçmişi: kaynağa bağlı duran varlıklar | 3 |
| [`ARSC5`](#arsc5) | RSC5 geçmişi: kaynağın tercih edilen satıcıları | 3 |
| [`ADRC`](#adrc) | ODRC geçmişi: kaynaklar için gelişmiş hesap belirleme ölçütleri | 9 |
| [`AGRS`](#agrs) | OGRS geçmişi: kaynaklar için gelişmiş hesap belirleme kuralları | 13 |
| [`AACS`](#aacs) | OACS geçmişi: duran varlık sınıfları | 11 |
| [`AADT`](#aadt) | OADT geçmişi: duran varlık hesap belirleme: hangi işlem hangi ana hesaba yazılır | 13 |
| [`ADPA`](#adpa) | ODPA geçmişi: amortisman alanları (yasal, IFRS gibi ayrı değerleme görünümleri) | 11 |
| [`ADTP`](#adtp) | ODTP geçmişi: amortisman türleri: yöntem, oran ve dönem kuralları | 13 |
| [`ADT1`](#adt1) | DTP1 geçmişi: amortisman türünün kademeleri | 7 |
| [`AIT5`](#ait5) | ITM5 geçmişi: duran varlığın proje geçmişi | 6 |
| [`AIT6`](#ait6) | ITM6 geçmişi: duran varlığın dağıtım kuralı geçmişi | 10 |
| [`AIT7`](#ait7) | ITM7 geçmişi: duran varlığın amortisman parametreleri: ömür ve başlangıç tarihi | 12 |
| [`AIT8`](#ait8) | ITM8 geçmişi: duran varlığın yıl başı değerleri: maliyet ve birikmiş amortisman | 12 |
| [`AIT13`](#ait13) | ITM13 geçmişi: duran varlık öznitelikleri (serbest tanımlı alanlar) | 8 |
| [`AAC1`](#aac1) | ACS1 geçmişi: duran varlık sınıfının amortisman alanlarına göre ayarları | 8 |
| [`AIT11`](#ait11) | ITM11 geçmişi: duran varlığın alt dönem çarpanları ve kullanım miktarı | 8 |
| [`AVTG`](#avtg) | OVTG geçmişi: KDV grupları (vergi grupları) | 13 |
| [`AVT1`](#avt1) | VTG1 geçmişi: KDV gruplarının tarihe göre oranları | 7 |
| [`AWHT`](#awht) | OWHT geçmişi: stopaj kodları | 13 |
| [`AWH1`](#awh1) | WHT1 geçmişi: stopaj kodlarının tarihe göre oranları | 5 |
| [`ASTC`](#astc) | OSTC geçmişi: vergi kodları (vergi kodlu yerelleştirmeler) | 11 |
| [`AST1`](#ast1) | STC1 geçmişi: vergi kodunu oluşturan vergi bileşenleri | 7 |
| [`ASTT`](#astt) | OSTT geçmişi: vergi bileşeni türleri | 8 |
| [`AWTD`](#awtd) | OWTD geçmişi: stopaj tanımları (tarihli oran yapısı) | 13 |
| [`AEXD`](#aexd) | OEXD geçmişi: belgedeki ek masraf türleri (nakliye, ambalaj gibi) | 13 |
| [`ASCL`](#ascl) | OSCL geçmişi: servis çağrıları | 12 |
| [`ASC1`](#asc1) | SCL1 geçmişi: servis çağrısına bağlanan çözümler | 7 |
| [`ASC2`](#asc2) | SCL2 geçmişi: servis çağrısının malzeme masrafları | 14 |
| [`ASC3`](#asc3) | SCL3 geçmişi: servis çağrısının yol ve işçilik masrafları | 12 |
| [`ASC4`](#asc4) | SCL4 geçmişi: servis çağrısına bağlı belgeler (teslimat, transfer, fatura) | 11 |
| [`ASC5`](#asc5) | SCL5 geçmişi: servis çağrısına bağlı aktiviteler | 7 |
| [`ASC6`](#asc6) | SCL6 geçmişi: servis çağrısının teknisyen planı | 11 |
| [`AINS`](#ains) | OINS geçmişi: müşteri ekipman kartları (satılan seri numaralı ürünler) | 12 |
| [`ACTR`](#actr) | OCTR geçmişi: servis sözleşmeleri | 13 |
| [`ACT1`](#act1) | CTR1 geçmişi: servis sözleşmesinin kapsadığı kalemler | 11 |
| [`ASC7`](#asc7) | SCL7 geçmişi: servis çağrısının parçalı adres ve sevkiyat bilgileri | 10 |
| [`ACT2`](#act2) | CTR2 geçmişi: servis sözleşmesine bağlı yinelenen işlemler | 3 |
| [`ANS1`](#ans1) | INS1 geçmişi: ekipman kartına bağlı diğer muhataplar | 3 |
| [`AOPR`](#aopr) | OOPR geçmişi: satış fırsatları | 14 |
| [`ACLG`](#aclg) | OCLG geçmişi: aktiviteler: telefon, toplantı, görev ve notlar | 13 |
| [`ACL1`](#acl1) | CLG1 geçmişi: aktivitelerde yer bildirimi (check-in) | 8 |
| [`AHEM`](#ahem) | OHEM geçmişi: çalışan kartları | 14 |
| [`AHE1`](#ahe1) | HEM1 geçmişi: çalışanın izin ve devamsızlıkları | 8 |
| [`AHE2`](#ahe2) | HEM2 geçmişi: çalışanın eğitim bilgileri | 9 |
| [`AHE3`](#ahe3) | HEM3 geçmişi: çalışan değerlendirmeleri | 8 |
| [`AHE4`](#ahe4) | HEM4 geçmişi: çalışanın önceki işleri | 8 |
| [`AHE6`](#ahe6) | HEM6 geçmişi: çalışan rolleri | 4 |
| [`AHTM`](#ahtm) | OHTM geçmişi: ekipler | 4 |
| [`AHT1`](#aht1) | HTM1 geçmişi: ekip üyeleri | 5 |
| [`AHE7`](#ahe7) | HEM7 geçmişi: çalışan tasarruf sözleşmesi ödemeleri | 10 |
| [`APMG`](#apmg) | OPMG geçmişi: proje kartları (proje yönetimi modülü) | 14 |
| [`APM1`](#apm1) | PMG1 geçmişi: proje aşamaları | 11 |
| [`APM4`](#apm4) | PMG4 geçmişi: proje aşamalarına bağlı belgeler | 11 |
| [`APM8`](#apm8) | PMG8 geçmişi: proje özeti: bütçe, gelir, gider ve maliyet | 11 |
| [`APHA`](#apha) | OPHA geçmişi: alt projeler | 14 |
| [`APH1`](#aph1) | PHA1 geçmişi: alt proje aşamaları | 11 |
| [`APH4`](#aph4) | PHA4 geçmişi: alt proje aşamalarına bağlı belgeler | 11 |
| [`APH8`](#aph8) | PHA8 geçmişi: alt proje özeti: bütçe, gelir, gider ve maliyet | 11 |
| [`APH2`](#aph2) | PHA2 geçmişi: alt proje aşamalarının açık konuları | 11 |
| [`ATSH`](#atsh) | OTSH geçmişi: zaman çizelgesi başlığı | 14 |
| [`ASH1`](#ash1) | TSH1 geçmişi: zaman çizelgesi satırları | 11 |
| [`APM2`](#apm2) | PMG2 geçmişi: proje aşamalarının açık konuları | 11 |
| [`APM3`](#apm3) | PMG3 geçmişi: proje aşamalarının ek dosyaları | 7 |
| [`APH3`](#aph3) | PHA3 geçmişi: alt proje aşamalarının ek dosyaları | 7 |
| [`APM5`](#apm5) | PMG5 geçmişi: proje aşamalarında çalışan kişiler | 4 |
| [`APH5`](#aph5) | PHA5 geçmişi: alt proje aşamalarında çalışan kişiler | 4 |
| [`APM6`](#apm6) | PMG6 geçmişi: proje aşamalarının aktiviteleri | 7 |
| [`APH6`](#aph6) | PHA6 geçmişi: alt proje aşamalarının aktiviteleri | 7 |
| [`APM7`](#apm7) | PMG7 geçmişi: proje aşamalarının üretim emirleri | 8 |
| [`APH7`](#aph7) | PHA7 geçmişi: alt proje aşamalarının üretim emirleri | 8 |
| [`AADM`](#aadm) | OADM geçmişi: şirket ayarları: ad, para birimi, ondalık sayıları | 13 |
| [`AAD1`](#aad1) | ADM1 geçmişi: şirket ayarları eki: parçalı adres bilgileri | 10 |
| [`ABPL`](#abpl) | OBPL geçmişi: şubeler (iş yerleri) | 12 |
| [`AUSR`](#ausr) | OUSR geçmişi: program kullanıcıları | 12 |
| [`AUGR`](#augr) | OUGR geçmişi: yetki grupları | 9 |
| [`ANNM`](#annm) | ONNM geçmişi: belge numaralama başlığı | 7 |
| [`ANN1`](#ann1) | NNM1 geçmişi: numara serileri | 13 |
| [`AUQR`](#auqr) | OUQR geçmişi: kayıtlı kullanıcı sorguları | 10 |
| [`AECM`](#aecm) | OECM geçmişi: elektronik belge iletişim türleri | 4 |
| [`AEC2`](#aec2) | ECM2 geçmişi: elektronik belge gönderim kayıtları | 14 |
| [`AAAR`](#aaar) | OAAR geçmişi: onaylayan vekilleri: izindeyken yerine kimin onaylayacağı | 12 |
| [`AADP`](#aadp) | OADP geçmişi: yazdırma ayarları | 10 |
| [`APFS`](#apfs) | OPFS geçmişi: kişisel veri alanlarının tanımı (KVKK/GDPR araçları) | 12 |
| [`AEC1`](#aec1) | ECM1 geçmişi: elektronik belge iletişim türlerinin ayarları | 11 |
| [`AEC3`](#aec3) | ECM3 geçmişi: elektronik belge gönderimlerinin durum ve hata kayıtları | 13 |
| [`AEC4`](#aec4) | ECM4 geçmişi: gelen elektronik belgelerin eşleştirme kuralları | 11 |
| [`AEC5`](#aec5) | ECM5 geçmişi: elektronik gönderime bağlı belgeler | 11 |

## AACT

OACT geçmişi: hesap planı: ana hesap kartları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OACT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AcctCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcctCode` | nvarchar | 15 | Ana hesap kodu; bölümlü hesapta iç kod |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `FormatCode` | nvarchar | 210 | Bölümlü hesabın birleşik kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `FrgnName` | nvarchar | 100 | Yabancı dildeki hesap adı |
| `Postable` | char | 1 | Kayıt yapılabilir mi (Y: Evet, N: Başlık hesabı) |
| `Levels` | smallint |  | Hesap planındaki seviye |
| `FatherNum` | nvarchar | 15 | Üst hesap kodu |
| `GrpLine` | int |  | Üst hesap altındaki sıra |
| `GroupMask` | smallint |  | Hesap çekmecesi (1: Varlıklar, 2: Yükümlülükler, 3: Öz kaynaklar, 4: Gelirler, 5 ve üstü: maliyet, gider ve diğerleri) * |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |

## AJDT

OJDT geçmişi: muhasebe fişi başlığı (yevmiye kaydı)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OJDT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `TransId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Number` | int |  | Fiş numarası |
| `Series` | int |  | Numara serisi |
| `TransType` | nvarchar | 20 | İşlemin nesne türü (13: Müşteri faturası, 24: Tahsilat, 30: Elle girilen fiş gibi) |
| `CreatedBy` | int |  | İşlemi oluşturan belgenin iç numarası |
| `BaseRef` | nvarchar | 11 | İşlemi oluşturan belgenin numarası |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |

## AJD1

JDT1 geçmişi: muhasebe fişi satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `JDT1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `TransId`, `Line_ID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `Line_ID` | int |  | Satır numarası (0'dan başlar) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Account` | nvarchar | 15 | Ana hesap; muhatap satırında kontrol hesabı |
| `ShortName` | nvarchar | 15 | Muhatap kodu; muhatap satırı değilse ana hesap kodu |
| `ContraAct` | nvarchar | 15 | Karşı hesap veya muhatap kodu |
| `Debit` | numeric | 19,6 | Borç (yerel para birimi) |
| `Credit` | numeric | 19,6 | Alacak (yerel para birimi) |
| `FCDebit` | numeric | 19,6 | Borç (döviz) |
| `FCCredit` | numeric | 19,6 | Alacak (döviz) |
| `FCCurrency` | nvarchar | 3 | Satırın döviz cinsi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransId` | [`JDT1`](01-finans.md#jdt1) | `TransId` = `TransId` |

## AJD2

JDT2 geçmişi: muhasebe fişinin stopaj satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `JDT2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Muhasebe fişinin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |
| `BaseType` | char | 1 | Kaynak belgenin nesne türü; kaynak yoksa -1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`JDT2`](01-finans.md#jdt2) | `AbsEntry` = `AbsEntry` |

## AFPR

OFPR geçmişi: kayıt dönemleri (mali dönemler)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OFPR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Code` | nvarchar | 20 | Dönem kodu |
| `Name` | nvarchar | 20 | Dönem adı |
| `Category` | nvarchar | 10 | Dönem kategorisi (mali yıl tanımı) |
| `SubNum` | int |  | Yıl içindeki alt dönem sırası |
| `F_RefDate` | datetime |  | Kayıt tarihi başlangıcı |
| `T_RefDate` | datetime |  | Kayıt tarihi bitişi |
| `F_DueDate` | datetime |  | İzin verilen vade tarihi başlangıcı |
| `T_DueDate` | datetime |  | İzin verilen vade tarihi bitişi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OFPR`](01-finans.md#ofpr) | `AbsEntry` = `AbsEntry` |

## AACP

OACP geçmişi: dönem kategorileri: mali yıl ve o yılın varsayılan hesapları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OACP` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PeriodCat` | nvarchar | 10 | Dönem kategorisi |
| `PeriodName` | nvarchar | 20 | Dönem adı |
| `FinancYear` | datetime |  | Mali yılın başlangıç tarihi |
| `Year` | smallint |  | Mali yıl |
| `SubType` | char | 1 | Alt dönem türü (Y: Yıl, Q: Çeyrek, M: Ay, D: Gün) |
| `PeriodNum` | int |  | Alt dönem sayısı |
| `F_RefDate` | datetime |  | Kayıt tarihi başlangıcı |
| `T_RefDate` | datetime |  | Kayıt tarihi bitişi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OACP`](01-finans.md#oacp) | `AbsEntry` = `AbsEntry` |

## ARTT

ORTT geçmişi: günlük döviz kurları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ORTT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `RateDate`, `Currency`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RateDate` | datetime |  | Kur tarihi |
| `Currency` | nvarchar |  | Para birimi |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Rate` | numeric |  | Kur (1 birim dövizin yerel para birimi karşılığı) |
| `DataSource` | char |  | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | int |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RateDate` | [`ORTT`](01-finans.md#ortt) | `RateDate` = `RateDate` |

## APRC

OPRC geçmişi: masraf merkezleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OPRC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `PrcCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrcCode` | nvarchar | 8 | Masraf merkezi kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PrcName` | nvarchar | 30 | Masraf merkezi adı |
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `GrpCode` | nvarchar | 4 | Sıralama kodu |
| `CCTypeCode` | nvarchar | 8 | Masraf merkezi türü |
| `CCOwner` | int |  | Sorumlu çalışan |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PrcCode` | [`OPRC`](01-finans.md#oprc) | `PrcCode` = `PrcCode` |

## AOCR

OOCR geçmişi: dağıtım kuralları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OOCR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `OcrCode`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `OcrName` | nvarchar | 30 | Dağıtım kuralı adı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `Direct` | char | 1 | Doğrudan masraf merkezi kuralı mı (Y: Evet, N: Hayır) |
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `IsFixedAmt` | char | 1 | Sabit tutarla mı dağıtılıyor (Y: Evet, N: Hayır) |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |

## AOC1

OCR1 geçmişi: dağıtım kuralının masraf merkezleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCR1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `OcrCode`, `PrcCode`, `ValidFrom`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `PrcCode` | nvarchar | 8 | Masraf merkezi kodu |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PrcAmount` | numeric | 19,6 | Masraf merkezinin payı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OcrCode` | [`OCR1`](01-finans.md#ocr1) | `OcrCode` = `OcrCode` |

## APRJ

OPRJ geçmişi: proje kodları (muhasebe projesi)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OPRJ` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `PrjCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PrjName` | nvarchar | 100 | Proje adı |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |

## AGAR

OGAR geçmişi: gelişmiş hesap belirleme kuralları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OGAR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PeriodCat` | nvarchar | 10 | Dönem kategorisi |
| `Year` | smallint |  | Mali yıl |
| `RuleCode` | nvarchar | 20 | Kural kodu |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BPGrpCod` | smallint |  | Muhatap grubu numarası |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OGAR`](01-finans.md#ogar) | `AbsEntry` = `AbsEntry` |

## ARTS

ORTS geçmişi: rapor için tutulan enflasyon endeksi ve döviz kurları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ORTS` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `RateDate`, `Currency`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RateDate` | datetime |  | Kur veya endeks tarihi |
| `Currency` | nvarchar |  | Para birimi |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Rate` | numeric |  | Kur veya endeks değeri |
| `ReportType` | char |  | Hangi rapor için olduğu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | int |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RateDate` | [`ORTS`](01-finans.md#orts) | `RateDate` = `RateDate` |

## AMDR

OMDR geçmişi: elle dağıtım kuralı: belge satırında tek seferlik masraf merkezi dağılımı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OMDR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `OcrCode`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `OcrName` | nvarchar | 30 | Dağıtım kuralı adı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `Direct` | char | 1 | Tek masraf merkezine mi yazılıyor |
| `DimCode` | smallint |  | Boyut numarası (1-5) |
| `IsFixedAmt` | char | 1 | Sabit tutarla mı dağıtılıyor |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OcrCode` | [`OMDR`](01-finans.md#omdr) | `OcrCode` = `OcrCode` |

## AMDR1

MDR1 geçmişi: elle dağıtım kuralının masraf merkezleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `MDR1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `OcrCode`, `PrcCode`, `ValidFrom`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Dağıtım kuralı kodu |
| `PrcCode` | nvarchar | 8 | Masraf merkezi kodu |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PrcAmount` | numeric | 19,6 | Masraf merkezinin payı |
| `OcrTotal` | numeric | 19,6 | Dağıtım toplamı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OcrCode` | [`MDR1`](01-finans.md#mdr1) | `OcrCode` = `OcrCode` |

## ACEM

OCEM geçmişi: maliyet unsurları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCEM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CemCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CemCode` | nvarchar | 20 | Maliyet unsuru kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CemDescr` | nvarchar | 50 | Açıklama |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CemCode` | [`OCEM`](01-finans.md#ocem) | `CemCode` = `CemCode` |

## ACPA1

CPA1 geçmişi: mali yılın yarı mamul hesap eşleştirmesi

> Kayıt değişince eski hâli buraya yazılır. Alanları `CPA1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Mali yıl tanımının iç numarası |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AcctFrom` | nvarchar | 15 | Kaynak hesap |
| `AcctTo` | nvarchar | 15 | Toplanacak hesap |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`CPA1`](01-finans.md#cpa1) | `AbsEntry` = `AbsEntry` |

## ACRD

OCRD geçmişi: muhatap ana verileri: müşteri, satıcı ve potansiyel müşteri kartları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCRD` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CardCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CardFName` | nvarchar | 100 | Yabancı dildeki ad |
| `CardType` | char | 1 | Muhatap türü (C: Müşteri, S: Satıcı, L: Potansiyel müşteri) |
| `GroupCode` | smallint |  | Muhatap grubu numarası |
| `CmpPrivate` | char | 1 | Şirket mi, şahıs mı (C: Şirket, I: Şahıs) * |
| `LicTradNum` | nvarchar | 32 | Vergi numarası (Türkiye'de VKN veya TCKN için kullanılır) |
| `AddID` | nvarchar | 64 | Ek kimlik numarası |
| `Currency` | nvarchar | 3 | Para birimi (##: Bütün para birimleri) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## ACR1

CRD1 geçmişi: muhatabın fatura ve teslimat adresleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `CRD1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CardCode`, `Address`, `AdresType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Address` | nvarchar | 50 | Adres kodu (adresin adı) |
| `AdresType` | char | 1 | Adres türü (B: Fatura, S: Teslimat) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `LineNum` | int |  | Satır numarası |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `StreetNo` | nvarchar | 100 | Kapı numarası |
| `Block` | nvarchar | 100 | Mahalle |
| `Building` | ntext |  | Bina bilgisi |
| `Address2` | nvarchar | 50 | Adres satırı 2 |
| `Address3` | nvarchar | 50 | Adres satırı 3 |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`CRD1`](02-is-ortaklari.md#crd1) | `CardCode` = `CardCode` |

## ACR2

CRD2 geçmişi: muhatabın kullanabildiği ödeme yöntemleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `CRD2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CardCode`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PymCode` | nvarchar | 15 | Ödeme yöntemi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`CRD2`](02-is-ortaklari.md#crd2) | `CardCode` = `CardCode` |

## ACR4

CRD4 geçmişi: muhatap için izin verilen stopaj kodları

> Kayıt değişince eski hâli buraya yazılır. Alanları `CRD4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CardCode`, `WTCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`CRD4`](02-is-ortaklari.md#crd4) | `CardCode` = `CardCode` |

## ACR5

CRD5 geçmişi: muhatabın ödeme tarihleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `CRD5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CardCode`, `PmntDate`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `PmntDate` | nvarchar | 2 | Ayın ödeme günü |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`CRD5`](02-is-ortaklari.md#crd5) | `CardCode` = `CardCode` |

## ACR7

CRD7 geçmişi: muhatap adreslerinin ülkeye özel vergi kimlikleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `CRD7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CardCode` | nvarchar | 25 | Muhatap kodu |
| `Address` | nvarchar | 50 | Adres kodu |
| `AddrType` | char | 1 | Adres türü (B: Fatura, S: Teslimat) * |
| `TaxId0` | nvarchar | 100 | Ülkeye özel vergi kimliği 0 |
| `TaxId1` | nvarchar | 100 | Ülkeye özel vergi kimliği 1 |
| `TaxId2` | nvarchar | 100 | Ülkeye özel vergi kimliği 2 |
| `TaxId3` | nvarchar | 100 | Ülkeye özel vergi kimliği 3 |
| `TaxId4` | nvarchar | 100 | Ülkeye özel vergi kimliği 4 |

## ACRB

OCRB geçmişi: muhatabın banka hesapları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCRB` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Country`, `BankCode`, `Account`, `CardCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Country` | nvarchar | 3 | Bankanın ülkesi |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Account` | nvarchar | 50 | Hesap numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `AcctName` | nvarchar | 250 | Hesap sahibinin adı |
| `ControlKey` | nvarchar | 2 | Kontrol anahtarı |
| `MandateID` | nvarchar | 35 | Otomatik ödeme talimatı numarası |
| `SignDate` | datetime |  | Talimatın imza tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRB`](02-is-ortaklari.md#ocrb) | `Country` = `Country` |

## ACPR

OCPR geçmişi: ilgili kişiler

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCPR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CntctCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Name` | nvarchar | 50 | İlgili kişi kodu (kısa ad) |
| `Title` | nvarchar | 10 | Unvan |
| `FirstName` | nvarchar | 50 | Ad |
| `MiddleName` | nvarchar | 50 | İkinci ad |
| `LastName` | nvarchar | 50 | Soyadı |
| `Position` | nvarchar | 90 | Görevi |
| `Address` | nvarchar | 100 | Adres |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |

## ACTG

OCTG geçmişi: ödeme koşulları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCTG` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `GroupNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupNum` | smallint |  | Ödeme koşulunun iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PymntGroup` | nvarchar |  | Ödeme koşulunun adı |
| `BslineDate` | char |  | Vadenin başladığı tarih (P: Kayıt tarihi, T: Belge tarihi, S: Sistem tarihi) |
| `PayDuMonth` | char |  | Vade başlangıcı (N: Belge tarihi, H: Ay ortası, E: Ay sonu, Y: Ay başı) * |
| `ExtraMonth` | smallint |  | Eklenen ay sayısı |
| `ExtraDays` | smallint |  | Eklenen gün sayısı |
| `TolDays` | smallint |  | Tolerans günü |
| `InstNum` | smallint |  | Taksit sayısı |
| `VATFirst` | char |  | KDV ilk taksitte mi alınsın (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |

## ATG1

CTG1 geçmişi: ödeme koşulunun taksitleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `CTG1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CTGCode`, `IntsNo`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CTGCode` | smallint |  | Ödeme koşulunun iç numarası |
| `IntsNo` | smallint |  | Taksit numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `InstMonth` | smallint |  | Eklenen ay |
| `InstDays` | smallint |  | Eklenen gün |
| `InstPrcnt` | numeric |  | Taksit oranı (%) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CTGCode` | [`CTG1`](02-is-ortaklari.md#ctg1) | `CTGCode` = `CTGCode` |

## ADOC

Belge geçmişi: bütün belge türlerinin eski hâlleri

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `OINV` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ObjType` | nvarchar | 20 | Belgenin nesne türü (13: Fatura, 17: Satış siparişi gibi) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Belge türü (I: Kalem, S: Hizmet) |
| `CANCELED` | char | 1 | İptal durumu (N: Geçerli, Y: İptal edilmiş belge, C: İptal eden belge) |
| `DocStatus` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `CardCode` | nvarchar | 15 | Müşteri kodu |
| `CardName` | nvarchar | 100 | Müşteri adı (belge anındaki) |
| `NumAtCard` | nvarchar | 100 | Müşteri referans numarası |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `DiscPrcnt` | numeric | 19,6 | Belge indirimi (%) |
| `SlpCode` | int |  | Satış elemanı kodu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

## ADO1

Belge geçmişi: kalem ve hizmet satırları

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV1` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası (0'dan başlar, silinen satırlarda boşluk kalır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 100 | Kalem veya hizmet açıklaması |
| `Quantity` | numeric | 19,6 | Miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `Price` | numeric | 19,6 | Birim fiyat (satır indiriminden sonra) |
| `DiscPrcnt` | numeric | 19,6 | Satır indirimi (%) |
| `LineTotal` | numeric | 19,6 | Satır tutarı, KDV hariç (yerel para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `ShipDate` | datetime |  | Satır teslim tarihi |

## ADO2

Belge geçmişi: ek masrafın satırlara dağılımı

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV2` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `GroupNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ObjType` | nvarchar | 20 | Belgenin nesne türü |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |

## ADO3

Belge geçmişi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi)

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV3` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ObjType` | nvarchar | 20 | Belgenin nesne türü |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `Comments` | nvarchar | 100 | Açıklama |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |

## ADO4

Belge geçmişi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar)

> Bütün belge türleri bu tablodadır; türü `ObjectType` ile ayırın. Alanları `INV4` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjectType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ObjectType` | nvarchar | 20 | Belgenin nesne türü |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `LineSeq` | int |  | Vergi satırının sırası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `RelateType` | int |  | Verginin neye ait olduğu (kalem, masraf veya belge) |
| `StcCode` | nvarchar | 8 | Vergi kodu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `staType` | int |  | Vergi bileşeni türü |
| `TaxRate` | numeric | 19,6 | Vergi oranı (%) |

## ADO5

Belge geçmişi: stopaj satırları

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV5` ile aynıdır.

**Birincil anahtar:** `AbsEntry`, `LineNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Belgenin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `TxblAmntFC` | numeric | 19,6 | Stopaj matrahı (döviz) |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTAmntSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `ApplAmnt` | numeric | 19,6 | Uygulanan stopaj tutarı |

## ADO6

Belge geçmişi: taksitler

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV6` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `InstlmntID`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `InstlmntID` | smallint |  | Taksit numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DueDate` | datetime |  | Taksit vadesi |
| `Status` | char | 1 | Taksit durumu (O: Açık, C: Kapalı) |
| `InstPrcnt` | numeric | 19,6 | Taksit oranı (%) |
| `InsTotal` | numeric | 19,6 | Taksit tutarı (yerel para birimi) |
| `InsTotalFC` | numeric | 19,6 | Taksit tutarı (döviz) |
| `InsTotalSy` | numeric | 19,6 | Taksit tutarı (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Taksitin ödenen kısmı |
| `PaidFC` | numeric | 19,6 | Taksitin ödenen kısmı (döviz) |

## ADO7

Belge geçmişi: sevkiyat paketleri

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV7` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `PackageNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PackageTyp` | nvarchar | 30 | Paket türü |
| `Weight` | numeric | 19,6 | Paket ağırlığı |
| `WeightUnit` | smallint |  | Ağırlık birimi |

## ADO8

Belge geçmişi: paketlerin içindeki kalemler

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV8` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `PackageNum`, `ItemCode`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Quantity` | numeric | 19,6 | Paketteki miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |

## ADO9

Belge geçmişi: belgeden düşülen avans faturaları

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV9` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseDocNum` | int |  | Avans faturasının numarası |
| `BsDocDate` | datetime |  | Avans faturasının tarihi |
| `BsDueDate` | datetime |  | Avans faturasının vadesi |
| `BsCardName` | nvarchar | 100 | Avans faturasındaki muhatap adı |
| `DrawnSum` | numeric | 19,6 | Düşülen avans, KDV hariç |
| `DrawnSumFc` | numeric | 19,6 | Düşülen avans, KDV hariç (döviz) |
| `Vat` | numeric | 19,6 | Düşülen avansın KDV'si |

## ADO10

Belge geçmişi: metin ve ara toplam satırları

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV10` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineSeq`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineSeq` | int |  | Özel satırın sırası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AftLineNum` | int |  | Hangi kalem satırından sonra geldiği |
| `OrderNum` | int |  | Aynı yerdeki özel satırların sırası |
| `LineType` | char | 1 | Satır türü (metin veya ara toplam) |
| `LineText` | ntext |  | Satır metni |

## ADO11

Belge geçmişi: düşülen avansların KDV grubu bazında ayrıntısı

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV11` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `LineSeq` | int |  | Ayrıntı satırının sırası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseType` | int |  | Avans faturasının nesne türü |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `LineTotal` | numeric | 19,6 | Düşülen net tutar |
| `TotalFrgn` | numeric | 19,6 | Düşülen net tutar (döviz) |
| `VatSum` | numeric | 19,6 | Düşülen KDV |

## ADO12

Belge geçmişi: vergi eki ve parçalı adres bilgileri

> Bütün belge türleri bu tablodadır; türü `ObjectType` ile ayırın. Alanları `INV12` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `ObjectType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `BlockS` | nvarchar | 100 | Teslimat adresi: mahalle |
| `BuildingS` | ntext |  | Teslimat adresi: bina |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |

## ADO19

Belge geçmişi: satırların raf yeri dağılımı

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV19` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `BinAllocSe`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BinAllocSe` | int |  | Raf dağılım satırının numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `LineNum` | int |  | Belge satırının numarası |
| `SubLineNum` | int |  | Alt satır numarası |
| `SnBType` | int |  | Seri/parti türü |
| `SnBMDAbs` | int |  | Seri veya partinin iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `Quantity` | numeric | 19,6 | Rafa giren veya raftan çıkan miktar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |

## ADO21

Belge geçmişi: ilişkili belge referansları

> Bütün belge türleri bu tablodadır; türü `ObjectType` ile ayırın. Alanları `INV21` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjectType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `RefDocEntr` | int |  | Referans belgenin iç numarası |
| `RefDocNum` | int |  | Referans belgenin numarası |
| `RefObjType` | nvarchar | 20 | Referans belgenin nesne türü |
| `ExtDocNum` | nvarchar | 100 | Dış belge numarası |
| `IssueDate` | datetime |  | Referans belgenin tarihi |
| `RefAmount` | numeric | 19,6 | Referans tutarı |
| `Remark` | nvarchar | 254 | Açıklama |

## ADO13

Belge geçmişi: ek masrafların satırlara dağılmış hâli (vergi ve ödeme bilgisiyle)

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV13` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `GroupNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `PaidToDate` | numeric | 19,6 | Kapatılan masraf tutarı |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |

## ADO14

Belge geçmişi: montaj reçetesi bileşenleri

> Bütün belge türleri bu tablodadır; türü `ObjectType` ile ayırın. Alanları `INV14` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `ObjectType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Bileşenin sırası |
| `ObjectType` | nvarchar | 20 | Belgenin nesne türü |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Bir ana kalem için miktar |
| `TotalQty` | numeric | 19,6 | Toplam miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `BaseChildN` | int |  | Kaynak belgedeki bileşenin sırası |

## ADO15

Belge geçmişi: düşülen avansın vergi ayrıntısı

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV15` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `BaseNet` | numeric | 19,6 | Avansın net tutarı |
| `BaseNetFc` | numeric | 19,6 | Avansın net tutarı (döviz) |
| `VatSum` | numeric | 19,6 | Avansın KDV tutarı |
| `VatSumFc` | numeric | 19,6 | Avansın KDV tutarı (döviz) |
| `ApplNet` | numeric | 19,6 | Uygulanan net tutar |

## ADO25

Belge geçmişi: KDV grubu bazında matrah ve vergi toplamı

> Bütün belge türleri bu tablodadır; türü `ObjType` ile ayırın. Alanları `INV25` ile aynıdır.

**Birincil anahtar:** `DocEntry`, `ObjType`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `Currency` | nvarchar | 3 | Para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `BaseAmnt` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseAmntFC` | numeric | 19,6 | Matrah (döviz) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | KDV tutarı (döviz) |

## AITM

OITM geçmişi: kalem (stok) ana verileri: malzeme, hizmet ve duran varlık kartları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OITM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `FrgnName` | nvarchar | 100 | Yabancı dildeki ad |
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `ItemType` | char | 1 | Kart türü (I: Kalem, L: İşçilik, T: Seyahat, F: Duran varlık) |
| `CodeBars` | nvarchar | 254 | Varsayılan barkod |
| `InvntItem` | char | 1 | Stok kalemi mi (Y: Evet, N: Hayır) |
| `SellItem` | char | 1 | Satış kalemi mi (Y: Evet, N: Hayır) |
| `PrchseItem` | char | 1 | Satın alma kalemi mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## AITW

OITW geçmişi: kalemin depo bazında miktarları ve hesapları (depo bakiyesi)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OITW` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `WhsCode`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `OnHand` | numeric | 19,6 | Eldeki miktar |
| `IsCommited` | numeric | 19,6 | Ayrılan miktar |
| `OnOrder` | numeric | 19,6 | Beklenen miktar |
| `AvgPrice` | numeric | 19,6 | Depodaki birim maliyet |
| `StockValue` | numeric | 19,6 | Depodaki stok değeri |
| `MinStock` | numeric | 19,6 | En düşük stok |
| `MaxStock` | numeric | 19,6 | En yüksek stok |
| `MinOrder` | numeric | 19,6 | En düşük sipariş miktarı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITW`](05-stok.md#oitw) | `ItemCode` = `ItemCode` |

## AITB

OITB geçmişi: kalem grupları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OITB` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItmsGrpCod`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItmsGrpNam` | nvarchar | 20 | Kalem grubu adı |
| `InvntSys` | char | 1 | Varsayılan maliyet yöntemi |
| `BalInvntAc` | nvarchar | 15 | Stok hesabı |
| `SaleCostAc` | nvarchar | 15 | Satılan malın maliyeti hesabı |
| `TransferAc` | nvarchar | 15 | Dağıtım hesabı |
| `RevenuesAc` | nvarchar | 15 | Gelir hesabı |
| `ExpensesAc` | nvarchar | 15 | Gider hesabı |
| `ReturnAc` | nvarchar | 15 | Satış iade hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItmsGrpCod` | [`OITB`](05-stok.md#oitb) | `ItmsGrpCod` = `ItmsGrpCod` |

## AWHS

OWHS geçmişi: depolar

> Kayıt değişince eski hâli buraya yazılır. Alanları `OWHS` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `WhsCode`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `WhsName` | nvarchar | 100 | Depo adı |
| `Location` | int |  | Yer (lokasyon) numarası |
| `Inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `DropShip` | char | 1 | Doğrudan teslimat deposu mu (Y: Evet, N: Hayır) |
| `Nettable` | char | 1 | MRP ihtiyaç hesabında kullanılsın mı (Y: Evet, N: Hayır) |
| `BinActivat` | char | 1 | Raf yönetimi açık mı (Y: Evet, N: Hayır) |
| `DftBinAbs` | int |  | Varsayılan raf yerinin iç numarası |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## ABTN

OBTN geçmişi: parti (lot) kartları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBTN` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Sistem numarası (kalem içinde sıra) |
| `DistNumber` | nvarchar | 36 | Parti numarası |
| `MnfSerial` | nvarchar | 36 | Parti özelliği 1 |
| `LotNumber` | nvarchar | 36 | Parti özelliği 2 |
| `ExpDate` | datetime |  | Son kullanma tarihi |
| `MnfDate` | datetime |  | Üretim tarihi |
| `InDate` | datetime |  | Giriş tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBTN`](05-stok.md#obtn) | `AbsEntry` = `AbsEntry` |

## ABTW

OBTW geçmişi: partinin depodaki ek özellikleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBTW` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `MdAbsEntry` | int |  | Parti kartının iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Partinin sistem numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Location` | nvarchar | 100 | Yer bilgisi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBTW`](05-stok.md#obtw) | `AbsEntry` = `AbsEntry` |

## ASRN

OSRN geçmişi: seri numarası kartları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OSRN` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `SysNumber` | int |  | Sistem numarası (kalem içinde sıra) |
| `DistNumber` | nvarchar | 36 | Seri numarası |
| `MnfSerial` | nvarchar | 36 | Üreticinin seri numarası |
| `LotNumber` | nvarchar | 36 | Lot numarası |
| `ExpDate` | datetime |  | Son kullanma tarihi |
| `MnfDate` | datetime |  | Üretim tarihi |
| `InDate` | datetime |  | Giriş tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OSRN`](05-stok.md#osrn) | `AbsEntry` = `AbsEntry` |

## ABIN

OBIN geçmişi: depo raf yerleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBIN` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BinCode` | nvarchar | 228 | Raf yeri kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `SysBin` | char | 1 | Sistem rafı mı (Y: Evet, N: Hayır) |
| `SL1Code` | nvarchar | 50 | 1. alt seviye kodu (koridor gibi) |
| `SL2Code` | nvarchar | 50 | 2. alt seviye kodu |
| `SL3Code` | nvarchar | 50 | 3. alt seviye kodu |
| `SL4Code` | nvarchar | 50 | 4. alt seviye kodu |
| `Descr` | nvarchar | 50 | Açıklama |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBIN`](05-stok.md#obin) | `AbsEntry` = `AbsEntry` |

## ABSL

OBSL geçmişi: raf yeri alt seviyelerinin değerleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBSL` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `FldAbs` | int |  | Alanın iç numarası |
| `SLCode` | nvarchar | 50 | Alt seviye kodu |
| `Descr` | nvarchar | 50 | Açıklama |
| `Deleted` | char | 1 | Silinme işareti |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBSL`](05-stok.md#obsl) | `AbsEntry` = `AbsEntry` |

## ABFC

OBFC geçmişi: raf yeri alanlarının ayarı (alt seviye ve özellik adları)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBFC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `FldType` | char | 1 | Alan türü (alt seviye veya özellik) |
| `FldNum` | smallint |  | Alan sırası |
| `DispName` | nvarchar | 20 | Görünen ad |
| `DftName` | nvarchar | 20 | Varsayılan ad |
| `Activated` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBFC`](05-stok.md#obfc) | `AbsEntry` = `AbsEntry` |

## ABAT

OBAT geçmişi: raf yeri özelliklerinin değerleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBAT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `FldAbs` | int |  | Alanın iç numarası |
| `AttrValue` | nvarchar | 20 | Özellik değeri |
| `Deleted` | char | 1 | Silinme işareti |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBAT`](05-stok.md#obat) | `AbsEntry` = `AbsEntry` |

## AINC

OINC geçmişi: stok sayım belgesi başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OINC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `CountDate` | datetime |  | Sayım tarihi |
| `Time` | int |  | Sayım saati |
| `CountType` | char | 1 | Sayım türü (tek veya çok sayan) |
| `Taker1Type` | int |  | 1. sayanın türü (kullanıcı veya çalışan) |
| `Taker1Id` | int |  | 1. sayanın numarası |
| `Taker2Type` | int |  | 2. sayanın türü |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OINC`](05-stok.md#oinc) | `DocEntry` = `DocEntry` |

## AIN1

INC1 geçmişi: stok sayım belgesi satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemDesc` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `InWhsQty` | numeric | 19,6 | Sayım tarihindeki sistem miktarı |
| `Counted` | char | 1 | Sayıldı mı (Y: Evet, N: Hayır) |
| `CountQty` | numeric | 19,6 | Sayılan miktar |
| `Difference` | numeric | 19,6 | Fark |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC1`](05-stok.md#inc1) | `DocEntry` = `DocEntry` |

## AIN2

INC2 geçmişi: sayım satırının ölçü birimi ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BarCode` | nvarchar | 254 | Barkod |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle miktar |
| `ItmsPerUnt` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `CountQty` | numeric | 19,6 | Sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC2`](05-stok.md#inc2) | `DocEntry` = `DocEntry` |

## AIN3

INC3 geçmişi: sayım satırının seri/parti ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti sırası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `ObjId` | int |  | Takip türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `Quantity` | numeric | 19,6 | Sayılan miktar |

## AIQR

OIQR geçmişi: stok sayım farkı kaydı (stok kaydetme) başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OIQR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `CountDate` | datetime |  | Sayım tarihi |
| `PriceSrc` | int |  | Fiyat kaynağı |
| `PriceList` | int |  | Fiyat listesi numarası |
| `IOffIncAcc` | nvarchar | 15 | Sayım fazlası hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQR`](05-stok.md#oiqr) | `DocEntry` = `DocEntry` |

## AQR1

IQR1 geçmişi: stok sayım farkı satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `IQR1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `DocLineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `OnHandBef` | numeric | 19,6 | Kayıttan önceki miktar |
| `CountQty` | numeric | 19,6 | Sayılan miktar |
| `Quantity` | numeric | 19,6 | Fark miktarı |
| `Price` | numeric | 19,6 | Birim fiyat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`IQR1`](05-stok.md#iqr1) | `DocEntry` = `DocEntry` |

## AIQI

OIQI geçmişi: stok açılış bakiyesi belgesi başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OIQI` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `PriceSrc` | char | 1 | Fiyat kaynağı |
| `PriceList` | int |  | Fiyat listesi numarası |
| `IOffIncAcc` | nvarchar | 15 | Açılış fazlası hesabı |
| `DOffDecAcc` | nvarchar | 15 | Açılış noksanı hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIQI`](05-stok.md#oiqi) | `DocEntry` = `DocEntry` |

## AQI1

IQI1 geçmişi: stok açılış bakiyesi satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `IQI1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `DocLineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocLineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BinEntry` | int |  | Raf yerinin iç numarası |
| `OnHandBef` | numeric | 19,6 | Kayıttan önceki miktar |
| `Quantity` | numeric | 19,6 | Açılış miktarı |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`IQI1`](05-stok.md#iqi1) | `DocEntry` = `DocEntry` |

## AMRV

OMRV geçmişi: stok yeniden değerleme başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OMRV` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `RevalType` | char | 1 | Değerleme türü (P: Fiyat değişikliği, M: Borç/alacak) |
| `RIncmAcct` | nvarchar | 15 | Değer artışı hesabı |
| `RExpnAcct` | nvarchar | 15 | Değer azalışı hesabı |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMRV`](05-stok.md#omrv) | `DocEntry` = `DocEntry` |

## AMR1

MRV1 geçmişi: stok yeniden değerleme satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `MRV1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 100 | Kalem veya hizmet açıklaması |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `ROnHand` | numeric | 19,6 | Eldeki miktar |
| `RActPrice` | numeric | 19,6 | Mevcut maliyet |
| `Price` | numeric | 19,6 | Yeni fiyat |
| `LineTotal` | numeric | 19,6 | Satır tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`MRV1`](05-stok.md#mrv1) | `DocEntry` = `DocEntry` |

## AMR2

MRV2 geçmişi: yeniden değerlemenin FIFO katmanları

> Kayıt değişince eski hâli buraya yazılır. Alanları `MRV2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BaseLine` | int |  | Değerleme satırının numarası |
| `LineNum` | int |  | Satır numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `Price` | numeric | 19,6 | Yeni fiyat |
| `RActPrice` | numeric | 19,6 | Mevcut maliyet |
| `RToStock` | numeric | 19,6 | Stok değerine eklenen veya düşülen tutar |
| `IVLTransSe` | int |  | Değerleme hareketinin sıra numarası |

## AKL2

PKL2 geçmişi: ayırma satırının raf ve seri/parti ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `PKL2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AbsEntry` | int |  | Ayırma listesi numarası |
| `PickEntry` | int |  | Satır numarası |
| `Pkl2LinNum` | int |  | Ayrıntı satırının numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `ManagedBy` | int |  | Takip türü |
| `SnBEntry` | int |  | Seri veya parti kartının iç numarası |
| `RelQtty` | numeric | 19,6 | Ayırmaya verilen miktar |

## AUOM

OUOM geçmişi: ölçü birimleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OUOM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `UomEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomName` | nvarchar | 100 | Ölçü birimi adı |
| `Length1` | numeric | 19,6 | Uzunluk |
| `Width1` | numeric | 19,6 | Genişlik |
| `Height1` | numeric | 19,6 | Yükseklik |
| `Volume` | numeric | 19,6 | Hacim |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `IntSymbol` | nvarchar | 20 | Uluslararası sembol |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## AUGP

OUGP geçmişi: ölçü birimi grupları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OUGP` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `UgpEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UgpEntry` | int |  | Ölçü birimi grubunun iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `UgpCode` | nvarchar | 20 | Grup kodu |
| `UgpName` | nvarchar | 100 | Grup adı |
| `BaseUom` | int |  | Temel ölçü biriminin iç numarası |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UgpEntry` | [`OUGP`](05-stok.md#ougp) | `UgpEntry` = `UgpEntry` |

## AUG1

UGP1 geçmişi: ölçü birimi grubunun çevrimleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `UGP1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `UgpEntry`, `UomEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UgpEntry` | int |  | Ölçü birimi grubunun iç numarası |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AltQty` | numeric | 19,6 | Alternatif birimdeki miktar |
| `BaseQty` | numeric | 19,6 | Temel birimdeki karşılığı |
| `LineNum` | int |  | Satır numarası |
| `IsActive` | char |  | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `UgpEntry` | [`UGP1`](05-stok.md#ugp1) | `UgpEntry` = `UgpEntry` |

## AIT2

ITM2 geçmişi: kalemin satıcıları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `VendorCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM2`](05-stok.md#itm2) | `ItemCode` = `ItemCode` |

## AIN4

INC4 geçmişi: stok sayımında ekip hâlinde sayanlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `CounterNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `CounterNum` | int |  | Sayanın sırası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CounteType` | int |  | Sayanın türü (12: Kullanıcı, 171: Çalışan) |
| `CounterId` | int |  | Sayanın numarası |
| `CounteName` | nvarchar | 155 | Sayanın adı |
| `VisOrder` | int |  | Satırın ekrandaki sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC4`](05-stok.md#inc4) | `DocEntry` = `DocEntry` |

## AIN8

INC8 geçmişi: stok sayımında bireysel sayanlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC8` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `CounterNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `CounterNum` | int |  | Sayanın sırası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CounteType` | int |  | Sayanın türü (12: Kullanıcı, 171: Çalışan) |
| `CounterId` | int |  | Sayanın numarası |
| `CounteName` | nvarchar | 155 | Sayanın adı |
| `VisOrder` | int |  | Satırın ekrandaki sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC8`](05-stok.md#inc8) | `DocEntry` = `DocEntry` |

## AIN5

INC5 geçmişi: stok sayımında ekip hâlinde sayılan miktarlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `CounterNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `TotalQty` | numeric | 19,6 | Saydığı miktar (stok birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC5`](05-stok.md#inc5) | `DocEntry` = `DocEntry` |

## AIN9

INC9 geçmişi: stok sayımında bireysel sayılan miktarlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC9` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `CounterNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `TotalQty` | numeric | 19,6 | Saydığı miktar (stok birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC9`](05-stok.md#inc9) | `DocEntry` = `DocEntry` |

## AIN6

INC6 geçmişi: stok sayımında ekip hâlinde sayılan miktarların ölçü birimi ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `CounterNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `InvtQty` | numeric | 19,6 | Stok birimiyle sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC6`](05-stok.md#inc6) | `DocEntry` = `DocEntry` |

## AIN10

INC10 geçmişi: stok sayımında bireysel sayılan miktarların ölçü birimi ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC10` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `CounterNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `CounterNum` | int |  | Sayanın sırası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `InvtQty` | numeric | 19,6 | Stok birimiyle sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC10`](05-stok.md#inc10) | `DocEntry` = `DocEntry` |

## AIN7

INC7 geçmişi: stok sayımında ekip hâlinde sayılan seri ve partiler

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex`, `CounterNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `CounterNum` | int |  | Sayanın sırası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC7`](05-stok.md#inc7) | `DocEntry` = `DocEntry` |

## AIN11

INC11 geçmişi: stok sayımında bireysel sayılan seri ve partiler

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC11` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex`, `CounterNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `CounterNum` | int |  | Sayanın sırası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC11`](05-stok.md#inc11) | `DocEntry` = `DocEntry` |

## AIN12

INC12 geçmişi: stok sayımında ilişkili belge referansları

> Kayıt değişince eski hâli buraya yazılır. Alanları `INC12` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `RefDocEntr` | int |  | Referans belgenin iç numarası |
| `RefDocNum` | int |  | Referans belgenin numarası |
| `RefObjType` | nvarchar |  | Referans belgenin nesne türü |
| `ExtDocNum` | nvarchar |  | Dış belge numarası |
| `IssueDate` | datetime |  | Referans belgenin tarihi |
| `Remark` | nvarchar |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`INC12`](05-stok.md#inc12) | `DocEntry` = `DocEntry` |

## AQR2

IQR2 geçmişi: sayım farkı kaydının ölçü birimi ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `IQR2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `ChildNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ChildNum` | int |  | Alt satır numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BarCode` | nvarchar | 254 | Barkod |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `UomQty` | numeric | 19,6 | Ölçü birimiyle sayılan miktar |
| `ItmsPerUnt` | numeric | 19,6 | Birimdeki stok birimi sayısı |
| `CountQty` | numeric | 19,6 | Stok birimiyle sayılan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`IQR2`](05-stok.md#iqr2) | `DocEntry` = `DocEntry` |

## AQR3

IQR3 geçmişi: sayım farkı kaydının seri ve parti ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `IQR3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`IQR3`](05-stok.md#iqr3) | `DocEntry` = `DocEntry` |

## AQI2

IQI2 geçmişi: açılış stokunun seri ve parti ayrıntısı

> Kayıt değişince eski hâli buraya yazılır. Alanları `IQI2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `SnbIndex`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `SnbIndex` | int |  | Seri/parti satırının sırası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjId` | int |  | İzleme türü (10000044: Parti, 10000045: Seri) |
| `ObjAbs` | int |  | Seri veya parti kartının iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`IQI2`](05-stok.md#iqi2) | `DocEntry` = `DocEntry` |

## AIGW

OIGW geçmişi: kalem grubunun depodaki varsayılan rafı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OIGW` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItmsGrpCod` | smallint |  | Kalem grubu numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `DftBinAbs` | int |  | Varsayılan raf yerinin iç numarası |
| `DftBinEnfd` | char | 1 | Varsayılan raf zorunlu mu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OIGW`](05-stok.md#oigw) | `AbsEntry` = `AbsEntry` |

## ADMC

ODMC geçmişi: gelişmiş hesap belirlemede kullanılan ölçütler (stok)

> Kayıt değişince eski hâli buraya yazılır. Alanları `ODMC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DmcId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DmcId` | smallint |  | Ölçüt numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DmcAlias` | nvarchar | 100 | Ölçüt alanı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Priority` | smallint |  | Öncelik sırası |
| `AdvRulCol` | smallint |  | Kural tablosundaki karşılık alanı |
| `IsUDF` | char | 1 | Kullanıcı tanımlı alan mı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DmcId` | [`ODMC`](05-stok.md#odmc) | `DmcId` = `DmcId` |

## APLN

OPLN geçmişi: fiyat listeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OPLN` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ListNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ListName` | nvarchar | 32 | Fiyat listesi adı |
| `BASE_NUM` | smallint |  | Temel fiyat listesi |
| `Factor` | numeric | 19,6 | Temel listeye uygulanan çarpan |
| `PrimCurr` | nvarchar | 3 | Ana para birimi |
| `AddCurr1` | nvarchar | 3 | Ek para birimi 1 |
| `AddCurr2` | nvarchar | 3 | Ek para birimi 2 |
| `IsGrossPrc` | char | 1 | Fiyatlar KDV dahil mi (Y: Evet, N: Hayır) |
| `RoundSys` | smallint |  | Yuvarlama yöntemi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | `ListNum` = `ListNum` |

## AIT1

ITM1 geçmişi: kalemin fiyat listelerindeki fiyatları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `PriceList`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `AddPrice1` | numeric | 19,6 | Ek para birimi 1 ile fiyat |
| `Currency1` | nvarchar | 3 | Ek para birimi 1 |
| `AddPrice2` | numeric | 19,6 | Ek para birimi 2 ile fiyat |
| `Currency2` | nvarchar | 3 | Ek para birimi 2 |
| `Factor` | numeric | 19,6 | Çarpan |
| `BasePLNum` | smallint |  | Temel fiyat listesi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM1`](07-fiyat.md#itm1) | `ItemCode` = `ItemCode` |

## AIT9

ITM9 geçmişi: kalemin ölçü birimine özel fiyatları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM9` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `PriceList`, `UomEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `Factor` | numeric | 19,6 | İndirim veya çarpan |
| `AutoUpdate` | char | 1 | Otomatik güncellensin mi (Y: Evet, N: Hayır) |
| `AddPrice1` | numeric | 19,6 | Ek para birimi 1 ile fiyat |
| `AddPrice2` | numeric | 19,6 | Ek para birimi 2 ile fiyat |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM9`](07-fiyat.md#itm9) | `ItemCode` = `ItemCode` |

## ASPP

OSPP geçmişi: muhataba özel fiyatlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `OSPP` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `CardCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu veya `*` ve fiyat listesi numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `Price` | numeric | 19,6 | Özel fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `AutoUpdt` | char | 1 | Listeyle birlikte güncellensin mi (Y: Evet, N: Hayır) |
| `Valid` | char | 1 | Geçerli mi (Y: Evet, N: Hayır) |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OSPP`](07-fiyat.md#ospp) | `ItemCode` = `ItemCode` |

## ASP1

SPP1 geçmişi: özel fiyatın tarih dönemleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `SPP1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `CardCode`, `LINENUM`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu veya `*` ve fiyat listesi numarası |
| `LINENUM` | smallint |  | Dönem satırı numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Price` | numeric | 19,6 | Dönem fiyatı |
| `Currency` | nvarchar | 3 | Para birimi |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `AutoUpdt` | char | 1 | Listeyle birlikte güncellensin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`SPP1`](07-fiyat.md#spp1) | `ItemCode` = `ItemCode` |

## ASP2

SPP2 geçmişi: özel fiyatın miktar kademeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `SPP2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `CardCode`, `SPP1LNum`, `SPP2LNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu veya `*` ve fiyat listesi numarası |
| `SPP1LNum` | smallint |  | Dönem satırı numarası |
| `SPP2LNum` | smallint |  | Kademe numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Amount` | numeric | 19,6 | Kademenin başladığı miktar |
| `Price` | numeric | 19,6 | Kademe fiyatı |
| `Currency` | nvarchar | 3 | Para birimi |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `UomEntry` | smallint |  | Ölçü biriminin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`SPP2`](07-fiyat.md#spp2) | `ItemCode` = `ItemCode` |

## AEDG

OEDG geçmişi: indirim grupları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OEDG` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Type` | char | 1 | Grubun kapsamı (bütün muhataplar, müşteri grubu, satıcı grubu, belirli muhatap) |
| `ObjCode` | nvarchar | 15 | Grubun ait olduğu muhatap veya grup kodu |
| `DiscRel` | char | 1 | Birden çok indirim varsa hangisinin alınacağı |
| `ValidFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `ValidForm` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OEDG`](07-fiyat.md#oedg) | `AbsEntry` = `AbsEntry` |

## ADG1

EDG1 geçmişi: indirim gruplarının satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `EDG1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `ObjType`, `ObjKey`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ObjType` | nvarchar | 20 | İndirimin verildiği nesne (kalem grubu, üretici, kalem gibi) |
| `ObjKey` | nvarchar | 50 | İndirimin verildiği grup veya kalem kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DiscType` | char | 1 | İndirim türü |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `PayFor` | numeric | 19,6 | Kaç adet alınırsa |
| `ForFree` | numeric | 19,6 | Kaç adet bedelsiz |
| `UpTo` | numeric | 19,6 | En fazla bedelsiz miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`EDG1`](07-fiyat.md#edg1) | `AbsEntry` = `AbsEntry` |

## ACPN

OCPN geçmişi: pazarlama kampanyaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCPN` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CpnNo`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Name` | nvarchar | 100 | Kampanya adı |
| `Type` | char | 1 | Kampanya türü (E: E-posta, M: Posta, F: Faks, P: Telefon, T: Toplantı, S: SMS, W: Web, O: Diğer) |
| `TargetGrp` | nvarchar | 20 | Hedef grup kodu |
| `TargetType` | char | 1 | Hedef türü |
| `Owner` | int |  | Kampanya sahibi |
| `Status` | char | 1 | Kampanya durumu (O: Açık, F: Bitti, C: İptal) |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `FinishDate` | datetime |  | Bitiş tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`OCPN`](07-fiyat.md#ocpn) | `CpnNo` = `CpnNo` |

## ACP1

CPN1 geçmişi: kampanyanın hedef muhatapları

> Kayıt değişince eski hâli buraya yazılır. Alanları `CPN1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CpnNo`, `CpnLineNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `CpnLineNum` | int |  | Satır numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BpCode` | nvarchar | 15 | Muhatap kodu |
| `BpName` | nvarchar | 100 | Muhatap adı |
| `CntCode` | nvarchar | 50 | İlgili kişinin iç numarası |
| `CntEmail` | nvarchar | 100 | E-posta |
| `CntTel` | nvarchar | 20 | Telefon |
| `Status` | char | 1 | Satır durumu |
| `Response` | char | 1 | Alınan yanıt |
| `OpprId` | int |  | Oluşan satış fırsatı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`CPN1`](07-fiyat.md#cpn1) | `CpnNo` = `CpnNo` |

## ACP2

CPN2 geçmişi: kampanyanın kalemleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `CPN2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CpnNo`, `CpnLineNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `CpnLineNum` | int |  | Satır numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ItemType` | char | 1 | Kalem türü |
| `ItemGrp` | nvarchar | 20 | Kalem grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`CPN2`](07-fiyat.md#cpn2) | `CpnNo` = `CpnNo` |

## ACP3

CPN3 geçmişi: kampanyanın iş ortakları (partnerler)

> Kayıt değişince eski hâli buraya yazılır. Alanları `CPN3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CpnNo`, `CpnLineNum`, `LogIns` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `CpnLineNum` | int |  | Satır numarası |
| `LogIns` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ParterId` | int |  | Partner numarası |
| `OrlCode` | int |  | İlişki kodu |
| `RelatCard` | nvarchar | 15 | İlgili muhatap |
| `Memo` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`CPN3`](07-fiyat.md#cpn3) | `CpnNo` = `CpnNo` |

## AOAT

OOAT geçmişi: çerçeve (blanket) anlaşmalar

> Kayıt değişince eski hâli buraya yazılır. Alanları `OOAT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsID` | int |  | Anlaşmanın iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Number` | int |  | Anlaşma numarası |
| `Series` | int |  | Numara serisi |
| `BpCode` | nvarchar | 15 | Muhatap kodu |
| `BpName` | nvarchar | 100 | Muhatap adı |
| `BpType` | char | 1 | Muhatap türü (C: Müşteri, S: Satıcı) |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `Descript` | nvarchar | 254 | Açıklama |
| `Type` | char | 1 | Anlaşma türü (genel veya özel) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsID` | [`OOAT`](07-fiyat.md#ooat) | `AbsID` = `AbsID` |

## AOA1

OAT1 geçmişi: çerçeve anlaşma satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OAT1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AgrNo`, `AgrLineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgrNo` | int |  | Anlaşmanın iç numarası |
| `AgrLineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ItemGroup` | smallint |  | Kalem grubu numarası |
| `PlanQty` | numeric | 19,6 | Planlanan miktar |
| `UnitPrice` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `PlanAmtLC` | numeric | 19,6 | Planlanan tutar (yerel para birimi) |
| `PlanAmtFC` | numeric | 19,6 | Planlanan tutar (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AgrNo` | [`OAT1`](07-fiyat.md#oat1) | `AgrNo` = `AgrNo` |

## AOA2

OAT2 geçmişi: çerçeve anlaşmanın teslim planı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OAT2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AgrNo`, `AgrLnNum`, `AgrEfctNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgrNo` | int |  | Anlaşmanın iç numarası |
| `AgrLnNum` | int |  | Anlaşma satırının numarası |
| `AgrEfctNum` | int |  | Plan satırının numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DatePeriod` | char | 1 | Dönem türü |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Planlanan miktar |
| `AmountLC` | numeric | 19,6 | Planlanan tutar (yerel para birimi) |
| `ConsumeFCT` | char | 1 | Tahminden düşülsün mü (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AgrNo` | [`OAT2`](07-fiyat.md#oat2) | `AgrNo` = `AgrNo` |

## ARCT

ORCT geçmişi: tahsilat (gelen ödeme) başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `ORCT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Karşı taraf türü (C: Müşteri, S: Satıcı, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`ORCT`](08-banka.md#orct) | `DocEntry` = `DocEntry` |

## ARC1

RCT1 geçmişi: tahsilatın çekleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `RCT1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocNum`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CheckAct` | nvarchar | 15 | Çek hesabı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`RCT1`](08-banka.md#rct1) | `DocNum` = `DocNum` |

## ARC2

RCT2 geçmişi: tahsilatın kapattığı belgeler

> Kayıt değişince eski hâli buraya yazılır. Alanları `RCT2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılan belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılan belgenin nesne türü (13: Fatura, 14: Alacak dekontu, 203: Avans faturası, 30: Muhasebe fişi gibi) |
| `DocLine` | int |  | Kapatılan muhasebe fişinin satır numarası |
| `InstId` | smallint |  | Taksit numarası |
| `SumApplied` | numeric | 19,6 | Kapatılan tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Kapatılan tutar (döviz) |

## ARC3

RCT3 geçmişi: tahsilatın kredi kartı ödemeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `RCT3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocNum`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CreditCard` | smallint |  | Kredi kartı türü |
| `CreditAcct` | nvarchar | 15 | Kredi kartı hesabı |
| `CrCardNum` | nvarchar | 64 | Kart numarası (hassas veri) |
| `CardValid` | datetime |  | Kartın son kullanma tarihi |
| `VoucherNum` | nvarchar | 20 | Slip numarası |
| `CrTypeCode` | smallint |  | Kredi kartı ödeme yöntemi |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstDue` | datetime |  | İlk ödeme tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`RCT3`](08-banka.md#rct3) | `DocNum` = `DocNum` |

## ARC4

RCT4 geçmişi: hesaba yapılan tahsilatın satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `RCT4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocNum`, `LineId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Tutar (sistem para birimi) |
| `GrossAmnt` | numeric | 19,6 | Brüt tutar |
| `VatGroup` | nvarchar | 8 | KDV grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`RCT4`](08-banka.md#rct4) | `DocNum` = `DocNum` |

## ARC6

RCT6 geçmişi: tahsilatın stopaj satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `RCT6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Kapatılan belge satırı |
| `Line` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |

## ACHO

OCHO geçmişi: verilen çekler (ödeme çekleri)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCHO` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CheckKey`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CheckNum` | int |  | Çek numarası |
| `CheckDate` | datetime |  | Çek tarihi |
| `PmntDate` | datetime |  | Ödeme tarihi |
| `PmntNum` | int |  | Ödemenin iç numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |
| `VendorName` | nvarchar | 100 | Satıcı adı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CheckKey` | [`OCHO`](08-banka.md#ocho) | `CheckKey` = `CheckKey` |

## ACH1

CHO1 geçmişi: verilen çekin açıklama satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `CHO1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CheckKey` | int |  | Çekin iç numarası |
| `LineId` | int |  | Satır numarası |
| `LineDitail` | nvarchar | 40 | Satır açıklaması |
| `LineMoney` | numeric | 19,6 | Satır tutarı |
| `LineCurr` | nvarchar | 3 | Para birimi |
| `LineAcct` | nvarchar | 15 | Hesap |
| `VatPercent` | numeric | 19,6 | KDV oranı (%) |
| `TotalLine` | numeric | 19,6 | Satır toplamı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

## ABOE

OBOE geçmişi: senetler ve poliçeler (alınan ve verilen)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBOE` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `BoeKey`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoeKey` | int |  | Senedin iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BoeNum` | int |  | Senet numarası |
| `BoeType` | char | 1 | Yönü (I: Alınan, O: Verilen) |
| `BoeStatus` | char | 1 | Durum (G: Oluşturuldu, S: Gönderildi, D: Yatırıldı, P: Ödendi, C: İptal, L: Kapalı, F: Başarısız, V: Satıcıya verildi) |
| `DueDate` | datetime |  | Senet vadesi |
| `PmntDate` | datetime |  | Ödeme belgesinin tarihi |
| `PmntNum` | int |  | Ödeme veya tahsilat belgesinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BoeKey` | [`OBOE`](08-banka.md#oboe) | `BoeKey` = `BoeKey` |

## ADS1

DSC1 geçmişi: şirketin banka hesapları

> Kayıt değişince eski hâli buraya yazılır. Alanları `DSC1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Country` | nvarchar | 3 | Bankanın ülkesi |
| `Account` | nvarchar | 50 | Banka hesap numarası |
| `AcctName` | nvarchar | 250 | Hesap adı |
| `Branch` | nvarchar | 50 | Banka şubesi kodu |
| `BranchName` | nvarchar | 50 | Banka şubesi adı |
| `GLAccount` | nvarchar | 15 | Bağlı ana hesap |
| `GLIntriAct` | nvarchar | 15 | Ara (geçici) ana hesap |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`DSC1`](08-banka.md#dsc1) | `AbsEntry` = `AbsEntry` |

## ACRC

OCRC geçmişi: kredi kartı türleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCRC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `CreditCard`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCard` | smallint |  | Kart türü numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CardName` | nvarchar | 30 | Kart türü adı |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Phone` | nvarchar | 20 | Telefon |
| `CompanyId` | nvarchar | 20 | Şirket kimliği |
| `Country` | nvarchar | 3 | Ülke kodu |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CreditCard` | [`OCRC`](08-banka.md#ocrc) | `CreditCard` = `CreditCard` |

## ABTC

OBTC geçmişi: banka işlem kodları (iç kodlar)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBTC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `InOpCode` | nvarchar | 15 | İç işlem kodu |
| `Descript` | nvarchar | 40 | Açıklama |
| `PstMethod` | char | 1 | Kayıt yöntemi |
| `ActFee` | nvarchar | 15 | Masraf hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBTC`](08-banka.md#obtc) | `AbsEntry` = `AbsEntry` |

## ABT1

BTC1 geçmişi: banka işlem kodunun hesapları

> Kayıt değişince eski hâli buraya yazılır. Alanları `BTC1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Banka işlem kodunun iç numarası |
| `LineId` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `GLAct` | nvarchar | 15 | Ana hesap |
| `Project` | nvarchar | 20 | Proje kodu |
| `PrftCenter` | nvarchar | 8 | 1. boyutun dağıtım kuralı |
| `VatCode` | nvarchar | 8 | KDV grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`BTC1`](08-banka.md#btc1) | `AbsEntry` = `AbsEntry` |

## ABOC

OBOC geçmişi: bankanın kendi işlem kodlarının grupları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBOC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `OpCodeCat` | nvarchar | 30 | İşlem kodu grubu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBOC`](08-banka.md#oboc) | `AbsEntry` = `AbsEntry` |

## ABO1

BOC1 geçmişi: bankanın işlem kodu ile programdaki kodun eşleşmesi

> Kayıt değişince eski hâli buraya yazılır. Alanları `BOC1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Grubun iç numarası |
| `LineId` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ExOpCode` | nvarchar | 40 | Bankanın işlem kodu |
| `OPDscrpt` | nvarchar | 40 | Açıklama |
| `InOpCode` | int |  | Programdaki işlem kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`BOC1`](08-banka.md#boc1) | `AbsEntry` = `AbsEntry` |

## ACH2

CHO2 geçmişi: ödeme çeklerinin yazdırılma geçmişi

> Kayıt değişince eski hâli buraya yazılır. Alanları `CHO2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AbsEntry` | int |  | Kaydın numarası |
| `LineNum` | int |  | Satır numarası |
| `ChkNum` | int |  | Çek numarası |
| `Status` | char |  | Yazdırma durumu |
| `PrnBy` | smallint |  | Yazdıran kullanıcı |

## ARC7

RCT7 geçmişi: tahsilatın kapattığı belgelerdeki vergi payı

> Kayıt değişince eski hâli buraya yazılır. Alanları `RCT7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocNum`, `LineSeq`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası |
| `LineSeq` | int |  | Satır sırası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `InvoiceSeq` | int |  | Kapatılan belge satırının sırası |
| `ValueDate` | datetime |  | Vade tarihi |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`RCT7`](08-banka.md#rct7) | `DocNum` = `DocNum` |

## ATT1

ITT1 geçmişi: reçete bileşenleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITT1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Father`, `ChildNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Father` | nvarchar | 50 | Ana kalemin kodu |
| `ChildNum` | int |  | Bileşen satırının numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `Type` | int |  | Bileşen türü (4: Kalem, 290: Kaynak, -18: Metin) * |
| `Code` | nvarchar | 50 | Bileşenin kodu |
| `ItemName` | nvarchar |  | Bileşenin adı |
| `Quantity` | numeric | 19,6 | Bileşen miktarı |
| `AddQuantit` | numeric | 19,6 | Ek miktar |
| `Uom` | nvarchar | 100 | Ölçü birimi |
| `Warehouse` | nvarchar | 8 | Depo kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Father` | [`ITT1`](09-uretim.md#itt1) | `Father` = `Father` |

## ATT2

ITT2 geçmişi: reçetenin rota aşamaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITT2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Father` | nvarchar | 50 | Ana kalemin kodu |
| `StageId` | int |  | Aşama numarası |
| `SeqNum` | int |  | Aşama sırası |
| `StgEntry` | int |  | Rota aşaması tanımının iç numarası |
| `Name` | nvarchar | 100 | Aşama adı |
| `WaitDays` | numeric | 19,6 | Bekleme süresi (gün) |

## AWOR

OWOR geçmişi: üretim emri başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OWOR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `ItemCode` | nvarchar | 50 | Üretilen kalemin kodu |
| `ProdName` | nvarchar | 100 | Üretilen kalemin adı |
| `Type` | char | 1 | Emir türü (S: Standart, P: Özel, D: Sökme) |
| `Status` | char | 1 | Durum (P: Planlandı, R: Onaylandı, L: Kapandı, C: İptal) |
| `PlannedQty` | numeric | 19,6 | Planlanan miktar |
| `CmpltQty` | numeric | 19,6 | Tamamlanan miktar |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWOR`](09-uretim.md#owor) | `DocEntry` = `DocEntry` |

## AWO1

WOR1 geçmişi: üretim emri bileşenleri ve kaynakları

> Kayıt değişince eski hâli buraya yazılır. Alanları `WOR1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `ItemType` | int |  | Satır türü (4: Kalem, 290: Kaynak, -18: Metin) * |
| `ItemCode` | nvarchar | 50 | Bileşen veya kaynak kodu |
| `ItemName` | nvarchar |  | Bileşen adı |
| `BaseQty` | numeric | 19,6 | Bir birim ürün için miktar |
| `PlannedQty` | numeric | 19,6 | Planlanan miktar |
| `IssuedQty` | numeric | 19,6 | Çıkışı yapılan miktar |
| `AdditQty` | numeric | 19,6 | Ek miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`WOR1`](09-uretim.md#wor1) | `DocEntry` = `DocEntry` |

## AWO2

WOR2 geçmişi: üretim emrinin bağlı olduğu satış siparişleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `WOR2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BaseEntry` | int |  | Satış siparişinin iç numarası |
| `BaseNum` | int |  | Satış siparişinin numarası |
| `BaseLine` | int |  | Satış siparişinin satır numarası |

## AWO4

WOR4 geçmişi: üretim emrinin rota aşamaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `WOR4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `StageId` | int |  | Aşama numarası |
| `SeqNum` | int |  | Aşama sırası |
| `StgEntry` | int |  | Rota aşaması tanımının iç numarası |
| `Name` | nvarchar | 100 | Aşama adı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `Status` | char | 1 | Aşama durumu |

## AWO5

WOR5 geçmişi: üretim emrinin ilişkili belgeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `WOR5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `RefDocEntr` | int |  | Referans belgenin iç numarası |
| `RefDocNum` | int |  | Referans belgenin numarası |
| `RefObjType` | nvarchar | 20 | Referans belgenin nesne türü |
| `ExtDocNum` | nvarchar | 100 | Dış belge numarası |
| `IssueDate` | datetime |  | Referans belgenin tarihi |
| `Remark` | nvarchar | 254 | Açıklama |

## ARST

ORST geçmişi: rota aşaması tanımları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ORST` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Code` | nvarchar | 50 | Kod |
| `Desc` | nvarchar | 100 | Açıklama |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ORST`](09-uretim.md#orst) | `AbsEntry` = `AbsEntry` |

## ARSC

ORSC geçmişi: kaynaklar: makine, işçilik ve diğer üretim kaynakları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ORSC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VisResCode` | nvarchar | 50 | Ekranda görünen kaynak kodu |
| `ResName` | nvarchar | 100 | Kaynak adı |
| `FrgnName` | nvarchar | 100 | Yabancı dildeki ad |
| `ResType` | char | 1 | Kaynak türü (M: Makine, L: İşçilik, O: Diğer) * |
| `ResGrpCod` | smallint |  | Kaynak grubu numarası |
| `UnitOfMsr` | nvarchar | 100 | Ölçü birimi |
| `CodeBars` | nvarchar | 254 | Barkod |
| `IssueMthd` | char | 1 | Çıkış yöntemi (M: Elle, B: Otomatik düşüm) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](09-uretim.md#orsc) | `ResCode` = `ResCode` |

## ARSC1

RSC1 geçmişi: kaynağın depoları

> Kayıt değişince eski hâli buraya yazılır. Alanları `RSC1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `WhsCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`RSC1`](09-uretim.md#rsc1) | `ResCode` = `ResCode` |

## ARSC2

RSC2 geçmişi: kaynağın fiyatları

> Kayıt değişince eski hâli buraya yazılır. Alanları `RSC2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `PriceList`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `PriceList` | int |  | Fiyat listesi numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`RSC2`](09-uretim.md#rsc2) | `ResCode` = `ResCode` |

## ARSC4

RSC4 geçmişi: kaynağa bağlı çalışanlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `RSC4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `EmpID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `EmpID` | nvarchar | 11 | Çalışan numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`RSC4`](09-uretim.md#rsc4) | `ResCode` = `ResCode` |

## ARSC6

RSC6 geçmişi: kaynağın günlük kapasitesi

> Kayıt değişince eski hâli buraya yazılır. Alanları `RSC6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `WeekDay`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `WeekDay` | int |  | Haftanın günü |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CapFactor1` | numeric | 19,6 | 1. kapasite çarpanı |
| `CapFactor2` | numeric | 19,6 | 2. kapasite çarpanı |
| `CapFactor3` | numeric | 19,6 | 3. kapasite çarpanı |
| `CapFactor4` | numeric | 19,6 | 4. kapasite çarpanı |
| `CapTotal` | numeric | 19,6 | Günlük toplam kapasite |
| `SngRunCap` | numeric | 19,6 | Tek çalışmadaki kapasite |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`RSC6`](09-uretim.md#rsc6) | `ResCode` = `ResCode` |

## ARSB

ORSB geçmişi: kaynak grupları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ORSB` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResGrpCod`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResGrpCod` | smallint |  | Kaynak grubu numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ResGrpNam` | nvarchar | 20 | Kaynak grubu adı |
| `ResType` | char | 1 | Kaynak türü (M: Makine, L: İşçilik, O: Diğer) * |
| `CostName1` | nvarchar | 254 | 1. standart maliyetin adı |
| `CostVal1` | numeric | 19,6 | 1. standart maliyetin tutarı |
| `CostName2` | nvarchar | 254 | 2. standart maliyetin adı |
| `CostVal2` | numeric | 19,6 | 2. standart maliyetin tutarı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResGrpCod` | [`ORSB`](09-uretim.md#orsb) | `ResGrpCod` = `ResGrpCod` |

## AWO3

WOR3 geçmişi: üretim emri kapanışında sapmaların stoka dağıtımı

> Kayıt değişince eski hâli buraya yazılır. Alanları `WOR3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `LayerID` | int |  | Stok katmanı numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `RToStock` | numeric | 19,6 | Stoka yazılan tutar |
| `RToStockSc` | numeric | 19,6 | Stoka yazılan tutar (sistem para birimi) |
| `IVLTransSe` | int |  | Stok değerleme hareketinin numarası |
| `SnbAbsEnt` | int |  | Seri veya parti kartının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`WOR3`](09-uretim.md#wor3) | `DocEntry` = `DocEntry` |

## ARSC3

RSC3 geçmişi: kaynağa bağlı duran varlıklar

> Kayıt değişince eski hâli buraya yazılır. Alanları `RSC3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `ItemCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`RSC3`](09-uretim.md#rsc3) | `ResCode` = `ResCode` |

## ARSC5

RSC5 geçmişi: kaynağın tercih edilen satıcıları

> Kayıt değişince eski hâli buraya yazılır. Alanları `RSC5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ResCode`, `VendorCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`RSC5`](09-uretim.md#rsc5) | `ResCode` = `ResCode` |

## ADRC

ODRC geçmişi: kaynaklar için gelişmiş hesap belirleme ölçütleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `ODRC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DmcId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DmcId` | int |  | Ölçüt numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DmcAlias` | nvarchar | 100 | Ölçüt alanı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Priority` | smallint |  | Öncelik sırası |
| `AdvRulCol` | smallint |  | Kural tablosundaki karşılık alanı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DmcId` | [`ODRC`](09-uretim.md#odrc) | `DmcId` = `DmcId` |

## AGRS

OGRS geçmişi: kaynaklar için gelişmiş hesap belirleme kuralları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OGRS` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `RuleCode` | nvarchar | 20 | Kural kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `ResGrpCod` | smallint |  | Kaynak grubu numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BPGrpCod` | smallint |  | Muhatap grubu |
| `ShipCountr` | nvarchar | 3 | Teslimat ülkesi |
| `GLMethod` | char | 1 | Hesabın nereden alınacağı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OGRS`](09-uretim.md#ogrs) | `AbsEntry` = `AbsEntry` |

## AACS

OACS geçmişi: duran varlık sınıfları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OACS` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Sınıf kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Name` | nvarchar | 100 | Sınıf adı |
| `AssetType` | char | 1 | Duran varlık türü |
| `AttrGrp` | int |  | Öznitelik grubu |
| `LimitFrom` | numeric | 19,6 | Değer alt sınırı |
| `LimitTo` | numeric | 19,6 | Değer üst sınırı |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OACS`](10-duran-varlik.md#oacs) | `Code` = `Code` |

## AADT

OADT geçmişi: duran varlık hesap belirleme: hangi işlem hangi ana hesaba yazılır

> Kayıt değişince eski hâli buraya yazılır. Alanları `OADT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Hesap belirleme kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Descr` | nvarchar | 100 | Açıklama |
| `BalanceAct` | nvarchar | 15 | Duran varlığın bilanço hesabı |
| `ClrAcqAct` | nvarchar | 15 | Alış ara hesabı |
| `OrdDprAct` | nvarchar | 15 | Olağan amortisman gider hesabı |
| `OrdDprAcc` | nvarchar | 15 | Olağan birikmiş amortisman hesabı |
| `UnpDprAct` | nvarchar | 15 | Plan dışı amortisman gider hesabı |
| `UnpDprAcc` | nvarchar | 15 | Plan dışı birikmiş amortisman hesabı |
| `SpDprAct` | nvarchar | 15 | Özel amortisman gider hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OADT`](10-duran-varlik.md#oadt) | `Code` = `Code` |

## ADPA

ODPA geçmişi: amortisman alanları (yasal, IFRS gibi ayrı değerleme görünümleri)

> Kayıt değişince eski hâli buraya yazılır. Alanları `ODPA` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman alanı kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Descr` | nvarchar | 100 | Açıklama |
| `AreaType` | char | 1 | Alan türü |
| `MainArea` | char | 1 | Ana kayıt alanı mı |
| `DrvdArea` | nvarchar | 15 | Türetildiği alan |
| `DirectDpr` | char | 1 | Doğrudan amortisman mı |
| `RetMeth` | char | 1 | Elden çıkarma yöntemi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ODPA`](10-duran-varlik.md#odpa) | `Code` = `Code` |

## ADTP

ODTP geçmişi: amortisman türleri: yöntem, oran ve dönem kuralları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ODTP` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman türü kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Descr` | nvarchar | 100 | Açıklama |
| `DprMeth` | nvarchar | 2 | Amortisman yöntemi |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `sCalcMeth` | nvarchar | 3 | Normal amortismanda hesaplama yöntemi |
| `sPercent` | numeric | 19,6 | Normal amortisman oranı (%) |
| `dPercent` | numeric | 19,6 | Azalan bakiyeler oranı (%) |
| `dFactor` | numeric | 19,6 | Azalan bakiyeler katsayısı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ODTP`](10-duran-varlik.md#odtp) | `Code` = `Code` |

## ADT1

DTP1 geçmişi: amortisman türünün kademeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `DTP1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `Level`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman türü kodu |
| `Level` | int |  | Kademe numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Base` | nvarchar | 3 | Hesaplama tabanı |
| `Years` | int |  | Yıl sayısı |
| `Percentage` | numeric | 19,6 | Oran (%) |
| `Amount` | numeric | 19,6 | Tutar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`DTP1`](10-duran-varlik.md#dtp1) | `Code` = `Code` |

## AIT5

ITM5 geçmişi: duran varlığın proje geçmişi

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM5`](10-duran-varlik.md#itm5) | `ItemCode` = `ItemCode` |

## AIT6

ITM6 geçmişi: duran varlığın dağıtım kuralı geçmişi

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM6`](10-duran-varlik.md#itm6) | `ItemCode` = `ItemCode` |

## AIT7

ITM7 geçmişi: duran varlığın amortisman parametreleri: ömür ve başlangıç tarihi

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `PeriodCat`, `DprArea`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `DprStart` | datetime |  | Amortisman başlangıcı |
| `DprEnd` | datetime |  | Amortisman bitişi |
| `UsefulLife` | int |  | Faydalı ömür (ay) |
| `RemainLife` | numeric | 19,6 | Kalan ömür (ay) |
| `RemainDays` | numeric | 19,6 | Kalan ömür (gün) |
| `DprType` | nvarchar | 15 | Amortisman türü |
| `TotalUnits` | int |  | Ömür boyu toplam birim (üretim miktarına göre amortismanda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM7`](10-duran-varlik.md#itm7) | `ItemCode` = `ItemCode` |

## AIT8

ITM8 geçmişi: duran varlığın yıl başı değerleri: maliyet ve birikmiş amortisman

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM8` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `PeriodCat`, `DprArea`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `APCHist` | numeric | 19,6 | Geçmiş alış ve üretim maliyeti |
| `Quantity` | numeric | 19,6 | Varlık miktarı |
| `OrDpAcc` | numeric | 19,6 | Birikmiş olağan amortisman |
| `UnDpAcc` | numeric | 19,6 | Birikmiş plan dışı amortisman |
| `SpDpKey1` | nvarchar | 2 | Özel amortisman anahtarı 1 |
| `SpDpAcc1` | numeric | 19,6 | Birikmiş özel amortisman 1 |
| `SalvageVal` | numeric | 19,6 | Hurda değer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM8`](10-duran-varlik.md#itm8) | `ItemCode` = `ItemCode` |

## AIT13

ITM13 geçmişi: duran varlık öznitelikleri (serbest tanımlı alanlar)

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM13` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AttriTxt1` | nvarchar | 100 | Metin özniteliği 1; 32'ye kadar devam eder |
| `AttriInt33` | int |  | Tam sayı özniteliği 33 |
| `AttriDt43` | datetime |  | Tarih özniteliği 43 |
| `AttriAm48` | numeric | 19,6 | Tutar özniteliği 48 |
| `AttriPr55` | numeric | 19,6 | Fiyat özniteliği 55 |
| `AttriQTY60` | numeric | 19,6 | Miktar özniteliği 60 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM13`](10-duran-varlik.md#itm13) | `ItemCode` = `ItemCode` |

## AAC1

ACS1 geçmişi: duran varlık sınıfının amortisman alanlarına göre ayarları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ACS1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Sınıf kodu |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DprAreaID` | nvarchar | 15 | Amortisman alanı |
| `AcctDtn` | nvarchar | 15 | Hesap belirleme kodu |
| `DprTypID` | nvarchar | 15 | Amortisman türü |
| `UseLife` | int |  | Faydalı ömür (ay) |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ACS1`](10-duran-varlik.md#acs1) | `Code` = `Code` |

## AIT11

ITM11 geçmişi: duran varlığın alt dönem çarpanları ve kullanım miktarı

> Kayıt değişince eski hâli buraya yazılır. Alanları `ITM11` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ItemCode`, `PeriodCat`, `DprArea`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `DprSt` | char | 1 | Amortisman durumu |
| `factor` | numeric | 19,6 | Dönem çarpanı |
| `ActualUnit` | int |  | Gerçekleşen üretim birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`ITM11`](10-duran-varlik.md#itm11) | `ItemCode` = `ItemCode` |

## AVTG

OVTG geçmişi: KDV grupları (vergi grupları)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OVTG` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | KDV grubu kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Name` | nvarchar | 50 | KDV grubu adı |
| `Category` | char | 1 | Yönü (O: Hesaplanan, I: İndirilecek) |
| `Rate` | numeric | 19,6 | Güncel oran (%) |
| `EffecDate` | datetime |  | Oranın geçerlilik başlangıcı |
| `Account` | nvarchar | 15 | Vergi hesabı |
| `DeferrAcc` | nvarchar | 15 | Ertelenmiş vergi hesabı |
| `NonDedct` | numeric | 19,6 | İndirilemeyen kısmın oranı (%) |
| `NonDedAcc` | nvarchar | 15 | İndirilemeyen vergi hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OVTG`](11-vergi.md#ovtg) | `Code` = `Code` |

## AVT1

VTG1 geçmişi: KDV gruplarının tarihe göre oranları

> Kayıt değişince eski hâli buraya yazılır. Alanları `VTG1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `EffecDate`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | KDV grubu kodu |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Rate` | numeric | 19,6 | Oran (%) |
| `TaxType` | char | 1 | Vergi türü (KDV veya damga vergisi) |
| `MinAmount` | numeric | 19,6 | En düşük damga vergisi tutarı |
| `FixedAmout` | numeric | 19,6 | Sabit damga vergisi tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`VTG1`](11-vergi.md#vtg1) | `Code` = `Code` |

## AWHT

OWHT geçmişi: stopaj kodları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OWHT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `WTCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `WTName` | nvarchar | 50 | Stopaj adı |
| `Rate` | numeric | 19,6 | Güncel oran (%) |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Category` | char | 1 | Uygulanma zamanı (I: Fatura, P: Ödeme) |
| `BaseType` | char | 1 | Matrah türü (N: Net, V: KDV, G: Brüt, U: Ölçü birimi) |
| `PrctBsAmnt` | numeric | 19,6 | Matrahın vergiye giren yüzdesi |
| `OffclCode` | nvarchar | 15 | Resmî kod |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

## AWH1

WHT1 geçmişi: stopaj kodlarının tarihe göre oranları

> Kayıt değişince eski hâli buraya yazılır. Alanları `WHT1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `WTCode`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Rate` | numeric | 19,6 | Oran (%) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WTCode` | [`WHT1`](11-vergi.md#wht1) | `WTCode` = `WTCode` |

## ASTC

OSTC geçmişi: vergi kodları (vergi kodlu yerelleştirmeler)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OSTC` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Vergi kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Name` | nvarchar | 100 | Vergi kodu adı |
| `Rate` | numeric | 19,6 | Toplam oran (%) |
| `Freight` | char | 1 | Ek masrafa uygulansın mı |
| `ValidForAR` | char | 1 | Satışta geçerli mi (Y: Evet, N: Hayır) |
| `ValidForAP` | char | 1 | Satın almada geçerli mi (Y: Evet, N: Hayır) |
| `Lock` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OSTC`](11-vergi.md#ostc) | `Code` = `Code` |

## AST1

STC1 geçmişi: vergi kodunu oluşturan vergi bileşenleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `STC1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `STCCode`, `Line_ID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STCCode` | nvarchar | 8 | Vergi kodu |
| `Line_ID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `STACode` | nvarchar | 8 | Vergi bileşeni kodu |
| `STAType` | int |  | Vergi bileşeni türü |
| `EfctivRate` | numeric | 19,6 | Uygulanan oran (%) |
| `FmlId` | int |  | Vergi formülü numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `STCCode` | [`STC1`](11-vergi.md#stc1) | `STCCode` = `STCCode` |

## ASTT

OSTT geçmişi: vergi bileşeni türleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OSTT` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Tür numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Name` | nvarchar | 40 | Tür adı |
| `IsVat` | char | 1 | KDV mi |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsId` | [`OSTT`](11-vergi.md#ostt) | `AbsId` = `AbsId` |

## AWTD

OWTD geçmişi: stopaj tanımları (tarihli oran yapısı)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OWTD` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `WTName` | nvarchar | 50 | Stopaj adı |
| `Rate` | numeric | 19,6 | Oran (%) |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Category` | char | 1 | Uygulanma zamanı (I: Fatura, P: Ödeme) |
| `BaseType` | char | 1 | Matrah türü (N: Net, V: KDV, G: Brüt) |
| `BaseMin` | numeric | 19,6 | En düşük matrah |
| `PrctBsAmnt` | numeric | 19,6 | Matrahın vergiye giren yüzdesi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OWTD`](11-vergi.md#owtd) | `AbsEntry` = `AbsEntry` |

## AEXD

OEXD geçmişi: belgedeki ek masraf türleri (nakliye, ambalaj gibi)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OEXD` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ExpnsCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExpnsCode` | int |  | Masraf numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ExpnsName` | nvarchar | 20 | Masraf adı |
| `RevAcct` | nvarchar | 15 | Gelir hesabı |
| `ExpnsAcct` | nvarchar | 15 | Gider hesabı |
| `TaxLiable` | char | 1 | Vergiye tabi mi (Y: Evet, N: Hayır) |
| `VatGroupI` | nvarchar | 8 | Hesaplanan KDV grubu |
| `VatGroupO` | nvarchar | 8 | İndirilecek KDV grubu |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `BaseMethod` | char | 1 | Hedef belgeye aktarma yöntemi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |

## ASCL

OSCL geçmişi: servis çağrıları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OSCL` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `callID`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `callID` | int |  | Çağrının iç numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Çağrı numarası |
| `Series` | int |  | Numara serisi |
| `subject` | nvarchar | 254 | Konu |
| `descrption` | ntext |  | Açıklama |
| `customer` | nvarchar | 15 | Muhatap kodu |
| `custmrName` | nvarchar | 100 | Muhatap adı |
| `contctCode` | int |  | İlgili kişinin iç numarası |
| `status` | smallint |  | Çağrı durumu (-3: Açık, -2: Beklemede, -1: Kapalı; kendi durumlarınız artı numara alır) |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `callID` | [`OSCL`](13-servis.md#oscl) | `callID` = `callID` |

## ASC1

SCL1 geçmişi: servis çağrısına bağlanan çözümler

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `srvcCallID`, `line`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `srvcCallID` | int |  | Çağrının iç numarası |
| `line` | smallint |  | Satır numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `solutionID` | int |  | Çözüm numarası |
| `createDate` | datetime |  | Oluşturulma tarihi |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `srvcCallID` | [`SCL1`](13-servis.md#scl1) | `srvcCallID` = `srvcCallID` |

## ASC2

SCL2 geçmişi: servis çağrısının malzeme masrafları

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `SrcvCallID`, `Line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `TransToTec` | numeric | 19,6 | Teknisyene verilen miktar |
| `Delivered` | numeric | 19,6 | Teslim edilen miktar |
| `RetFromTec` | numeric | 19,6 | Teknisyenden dönen miktar |
| `Returned` | numeric | 19,6 | İade edilen miktar |
| `Bill` | char | 1 | Faturalanacak mı |
| `QtyToBill` | numeric | 19,6 | Faturalanacak miktar |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`SCL2`](13-servis.md#scl2) | `SrcvCallID` = `SrcvCallID` |

## ASC3

SCL3 geçmişi: servis çağrısının yol ve işçilik masrafları

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `SrcvCallID`, `Line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `Quantity` | numeric | 19,6 | Miktar |
| `Bill` | char | 1 | Faturalanacak mı |
| `QtyToBill` | numeric | 19,6 | Faturalanacak miktar |
| `QtyToInv` | numeric | 19,6 | Faturalanan miktar |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`SCL3`](13-servis.md#scl3) | `SrcvCallID` = `SrcvCallID` |

## ASC4

SCL4 geçmişi: servis çağrısına bağlı belgeler (teslimat, transfer, fatura)

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `SrcvCallID`, `Line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocAbs` | int |  | Belgenin iç numarası |
| `DocNumber` | int |  | Belge numarası |
| `DocPstDate` | datetime |  | Belgenin kayıt tarihi |
| `PartType` | char | 1 | Masraf türü |
| `StckTrnDir` | char | 1 | Stok hareketinin yönü |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`SCL4`](13-servis.md#scl4) | `SrcvCallID` = `SrcvCallID` |

## ASC5

SCL5 geçmişi: servis çağrısına bağlı aktiviteler

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `SrvcCallId`, `Line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrvcCallId` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ClgID` | int |  | Aktivite numarası |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrvcCallId` | [`SCL5`](13-servis.md#scl5) | `SrvcCallId` = `SrvcCallId` |

## ASC6

SCL6 geçmişi: servis çağrısının teknisyen planı

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `SrcvCallID`, `Line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Technician` | int |  | Teknisyen (çalışan numarası) |
| `HandledBy` | smallint |  | Üstlenen kullanıcı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `StartTime` | int |  | Başlangıç saati |
| `EndTime` | int |  | Bitiş saati |
| `Duration` | numeric | 19,6 | Planlanan süre |
| `DurType` | char | 1 | Süre birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`SCL6`](13-servis.md#scl6) | `SrcvCallID` = `SrcvCallID` |

## AINS

OINS geçmişi: müşteri ekipman kartları (satılan seri numaralı ürünler)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OINS` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `insID`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `insID` | int |  | Ekipman kartı numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `status` | char | 1 | Durum (A: Etkin, R: İade, T: Sonlandı, L: Ödünç, I: Onarımda) |
| `customer` | nvarchar | 15 | Muhatap kodu |
| `custmrName` | nvarchar | 100 | Muhatap adı |
| `contactCod` | int |  | İlgili kişinin iç numarası |
| `directCsmr` | nvarchar | 15 | Ürünü doğrudan alan muhatap |
| `itemCode` | nvarchar | 50 | Kalem kodu |
| `itemName` | nvarchar | 100 | Kalem adı |
| `itemGroup` | smallint |  | Kalem grubu |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `insID` | [`OINS`](13-servis.md#oins) | `insID` = `insID` |

## ACTR

OCTR geçmişi: servis sözleşmeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCTR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ContractID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContractID` | int |  | Sözleşme numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CstmrCode` | nvarchar | 15 | Muhatap kodu |
| `CstmrName` | nvarchar | 100 | Muhatap adı |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `Status` | char | 1 | Durum (A: Onaylı, F: Beklemede, D: Taslak, T: Sonlandırıldı) |
| `CntrcType` | char | 1 | Sözleşme türü (C: Müşteri, G: Kalem grubu, S: Seri numarası) |
| `CntrcTmplt` | nvarchar | 20 | Sözleşme şablonu |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ContractID` | [`OCTR`](13-servis.md#octr) | `ContractID` = `ContractID` |

## ACT1

CTR1 geçmişi: servis sözleşmesinin kapsadığı kalemler

> Kayıt değişince eski hâli buraya yazılır. Alanları `CTR1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ContractID`, `Line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContractID` | int |  | Sözleşme numarası |
| `Line` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ItemGroup` | smallint |  | Kalem grubu |
| `ItmGrpName` | nvarchar | 20 | Kalem grubu adı |
| `ManufSN` | nvarchar | 36 | Üreticinin seri numarası |
| `InternalSN` | nvarchar | 36 | Seri numarası |
| `InsID` | int |  | Ekipman kartı numarası |
| `StartDate` | datetime |  | Başlangıç tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ContractID` | [`CTR1`](13-servis.md#ctr1) | `ContractID` = `ContractID` |

## ASC7

SCL7 geçmişi: servis çağrısının parçalı adres ve sevkiyat bilgileri

> Kayıt değişince eski hâli buraya yazılır. Alanları `SCL7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `DocEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Çağrının iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |
| `StreetB` | nvarchar | 100 | Fatura adresi: sokak |
| `CityB` | nvarchar | 100 | Fatura adresi: şehir |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`SCL7`](13-servis.md#scl7) | `DocEntry` = `DocEntry` |

## ACT2

CTR2 geçmişi: servis sözleşmesine bağlı yinelenen işlemler

> Kayıt değişince eski hâli buraya yazılır. Alanları `CTR2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ContractID`, `RcpEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContractID` | int |  | Sözleşme numarası |
| `RcpEntry` | int |  | Yinelenen işlem şablonunun iç numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ContractID` | [`CTR2`](13-servis.md#ctr2) | `ContractID` = `ContractID` |

## ANS1

INS1 geçmişi: ekipman kartına bağlı diğer muhataplar

> Kayıt değişince eski hâli buraya yazılır. Alanları `INS1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `InsID`, `BpCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InsID` | int |  | Ekipman kartı numarası |
| `BpCode` | nvarchar |  | Muhatap kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InsID` | [`INS1`](13-servis.md#ins1) | `InsID` = `InsID` |

## AOPR

OOPR geçmişi: satış fırsatları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OOPR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `OpprId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpprId` | int |  | Fırsat numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Name` | nvarchar | 100 | Fırsat adı |
| `OpprType` | char | 1 | Fırsat türü (R: Satış, P: Satın alma) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CprCode` | int |  | İlgili kişinin iç numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Status` | char | 1 | Durum (O: Açık, W: Kazanıldı, L: Kaybedildi) |
| `OpenDate` | datetime |  | Başlangıç tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OpprId` | [`OOPR`](14-crm.md#oopr) | `OpprId` = `OpprId` |

## ACLG

OCLG geçmişi: aktiviteler: telefon, toplantı, görev ve notlar

> Kayıt değişince eski hâli buraya yazılır. Alanları `OCLG` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ClgCode`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClgCode` | int |  | Aktivite numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `Action` | char | 1 | Aktivite çeşidi (C: Telefon, M: Toplantı, T: Görev, E: Not, P: Kampanya, N: Diğer) |
| `CntctType` | smallint |  | Aktivite türü |
| `CntctSbjct` | smallint |  | Aktivite konusu |
| `Details` | nvarchar | 100 | Kısa açıklama |
| `Notes` | ntext |  | Notlar |
| `Recontact` | datetime |  | Aktivite tarihi (başlangıç) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ClgCode` | [`OCLG`](14-crm.md#oclg) | `ClgCode` = `ClgCode` |

## ACL1

CLG1 geçmişi: aktivitelerde yer bildirimi (check-in)

> Kayıt değişince eski hâli buraya yazılır. Alanları `CLG1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ClgCode`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClgCode` | int |  | Aktivite numarası |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Date` | datetime |  | Tarih |
| `Time` | int |  | Saat |
| `Location` | nvarchar | 254 | Yer |
| `Latitude` | nvarchar | 13 | Enlem |
| `Longitude` | nvarchar | 14 | Boylam |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ClgCode` | [`CLG1`](14-crm.md#clg1) | `ClgCode` = `ClgCode` |

## AHEM

OHEM geçmişi: çalışan kartları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OHEM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `firstName` | nvarchar | 50 | Ad |
| `middleName` | nvarchar | 50 | İkinci ad |
| `lastName` | nvarchar | 50 | Soyad |
| `sex` | char | 1 | Cinsiyet (M: Erkek, F: Kadın) |
| `jobTitle` | nvarchar | 20 | Unvan |
| `position` | int |  | Pozisyon |
| `dept` | smallint |  | Departman |
| `branch` | smallint |  | Çalışan şubesi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `empID` = `empID` |

## AHE1

HEM1 geçmişi: çalışanın izin ve devamsızlıkları

> Kayıt değişince eski hâli buraya yazılır. Alanları `HEM1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `fromDate` | datetime |  | Başlangıç tarihi |
| `toDate` | datetime |  | Bitiş tarihi |
| `type` | int |  | Devamsızlık türü |
| `reason` | nvarchar | 20 | Neden |
| `approvedBy` | nvarchar | 20 | Onaylayan |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`HEM1`](15-insan-kaynaklari.md#hem1) | `empID` = `empID` |

## AHE2

HEM2 geçmişi: çalışanın eğitim bilgileri

> Kayıt değişince eski hâli buraya yazılır. Alanları `HEM2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `fromDate` | datetime |  | Başlangıç tarihi |
| `toDate` | datetime |  | Bitiş tarihi |
| `type` | int |  | Eğitim türü |
| `institute` | nvarchar | 100 | Okul veya kurum |
| `major` | nvarchar | 50 | Bölüm |
| `diploma` | nvarchar | 50 | Diploma |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`HEM2`](15-insan-kaynaklari.md#hem2) | `empID` = `empID` |

## AHE3

HEM3 geçmişi: çalışan değerlendirmeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `HEM3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `date` | datetime |  | Değerlendirme tarihi |
| `reviewDesc` | nvarchar | 100 | Değerlendirme açıklaması |
| `manager` | int |  | Değerlendiren yönetici |
| `grade` | nvarchar | 50 | Not |
| `remarks` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`HEM3`](15-insan-kaynaklari.md#hem3) | `empID` = `empID` |

## AHE4

HEM4 geçmişi: çalışanın önceki işleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `HEM4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `fromDate` | datetime |  | Başlangıç tarihi |
| `toDate` | datetime |  | Bitiş tarihi |
| `employer` | nvarchar | 50 | İşveren |
| `position` | nvarchar | 50 | Görevi |
| `remarks` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`HEM4`](15-insan-kaynaklari.md#hem4) | `empID` = `empID` |

## AHE6

HEM6 geçmişi: çalışan rolleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `HEM6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `roleID` | int |  | Rol numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `empID` | [`HEM6`](15-insan-kaynaklari.md#hem6) | `empID` = `empID` |

## AHTM

OHTM geçmişi: ekipler

> Kayıt değişince eski hâli buraya yazılır. Alanları `OHTM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `teamID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `teamID` | int |  | Ekip numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `name` | nvarchar |  | Ekip adı |
| `descriptio` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `teamID` | [`OHTM`](15-insan-kaynaklari.md#ohtm) | `teamID` = `teamID` |

## AHT1

HTM1 geçmişi: ekip üyeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `HTM1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `teamID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `teamID` | int |  | Ekip numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `empID` | int |  | Çalışan numarası |
| `role` | char |  | Ekipteki rolü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `teamID` | [`HTM1`](15-insan-kaynaklari.md#htm1) | `teamID` = `teamID` |

## AHE7

HEM7 geçmişi: çalışan tasarruf sözleşmesi ödemeleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `HEM7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `empID`, `line`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `empID` | int |  | Çalışan numarası |
| `line` | smallint |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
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
| `empID` | [`HEM7`](15-insan-kaynaklari.md#hem7) | `empID` = `empID` |

## APMG

OPMG geçmişi: proje kartları (proje yönetimi modülü)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OPMG` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Proje numarası |
| `Series` | int |  | Numara serisi |
| `NAME` | nvarchar | 254 | Proje adı |
| `TYP` | char | 1 | Proje türü (E: Dış, I: İç) * |
| `STATUS` | char | 1 | Durum |
| `CARDCODE` | nvarchar | 15 | Muhatap kodu |
| `CARDNAME` | nvarchar | 100 | Muhatap adı |
| `CONTACT` | int |  | İlgili kişinin iç numarası |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPMG`](16-proje.md#opmg) | `AbsEntry` = `AbsEntry` |

## APM1

PMG1 geçmişi: proje aşamaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `POS` | int |  | Aşamanın sırası |
| `Task` | int |  | Görev türü |
| `DSCRIPTION` | ntext |  | Açıklama |
| `START` | datetime |  | Başlangıç tarihi |
| `CLOSE` | datetime |  | Bitmesi gereken tarih |
| `FINISHDATE` | datetime |  | Tamamlandığı tarih |
| `FINISH` | char | 1 | Tamamlandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG1`](16-proje.md#pmg1) | `AbsEntry` = `AbsEntry` |

## APM4

PMG4 geçmişi: proje aşamalarına bağlı belgeler

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `TYP` | int |  | Belge türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DOCNUM` | int |  | Belge numarası |
| `DocDate` | datetime |  | Belge tarihi |
| `LineNum` | int |  | Belgenin satır numarası |
| `Total` | numeric | 19,6 | Tutar |
| `Status` | char | 1 | Satır durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG4`](16-proje.md#pmg4) | `AbsEntry` = `AbsEntry` |

## APM8

PMG8 geçmişi: proje özeti: bütçe, gelir, gider ve maliyet

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG8` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PhBudget` | numeric | 19,6 | Bütçe |
| `OpenAmtAP` | numeric | 19,6 | Açık satın alma tutarı |
| `InvoicedAP` | numeric | 19,6 | Faturalanan satın alma tutarı |
| `TotalAP` | numeric | 19,6 | Satın alma toplamı |
| `TotVarAP` | numeric | 19,6 | Satın alma bütçe farkı |
| `PoPhAmt` | numeric | 19,6 | Olası satış tutarı |
| `OpenAmtAR` | numeric | 19,6 | Açık satış tutarı |
| `InvoicedAR` | numeric | 19,6 | Faturalanan satış tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG8`](16-proje.md#pmg8) | `AbsEntry` = `AbsEntry` |

## APHA

OPHA geçmişi: alt projeler

> Kayıt değişince eski hâli buraya yazılır. Alanları `OPHA` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Code` | int |  | Alt proje numarası |
| `NAME` | nvarchar | 254 | Alt proje adı |
| `ProjectID` | int |  | Projenin iç numarası |
| `ParentID` | int |  | Üst alt projenin iç numarası |
| `Level` | int |  | Kaçıncı düzeyde olduğu |
| `TYP` | int |  | Alt proje türü |
| `STATUS` | char | 1 | Durum |
| `OWNER` | int |  | Sahibi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPHA`](16-proje.md#opha) | `AbsEntry` = `AbsEntry` |

## APH1

PHA1 geçmişi: alt proje aşamaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `POS` | int |  | Aşamanın sırası |
| `Task` | int |  | Görev türü |
| `DSCRIPTION` | ntext |  | Açıklama |
| `START` | datetime |  | Başlangıç tarihi |
| `CLOSE` | datetime |  | Bitmesi gereken tarih |
| `FINISHDATE` | datetime |  | Tamamlandığı tarih |
| `FINISH` | char | 1 | Tamamlandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA1`](16-proje.md#pha1) | `AbsEntry` = `AbsEntry` |

## APH4

PHA4 geçmişi: alt proje aşamalarına bağlı belgeler

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `TYP` | int |  | Belge türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DOCNUM` | int |  | Belge numarası |
| `DocDate` | datetime |  | Belge tarihi |
| `LineNum` | int |  | Belgenin satır numarası |
| `Total` | numeric | 19,6 | Tutar |
| `Status` | char | 1 | Satır durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA4`](16-proje.md#pha4) | `AbsEntry` = `AbsEntry` |

## APH8

PHA8 geçmişi: alt proje özeti: bütçe, gelir, gider ve maliyet

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA8` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `PhBudget` | numeric | 19,6 | Bütçe |
| `OpenAmtAP` | numeric | 19,6 | Açık satın alma tutarı |
| `InvoicedAP` | numeric | 19,6 | Faturalanan satın alma tutarı |
| `TotalAP` | numeric | 19,6 | Satın alma toplamı |
| `TotVarAP` | numeric | 19,6 | Satın alma bütçe farkı |
| `PoPhAmt` | numeric | 19,6 | Olası satış tutarı |
| `OpenAmtAR` | numeric | 19,6 | Açık satış tutarı |
| `InvoicedAR` | numeric | 19,6 | Faturalanan satış tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA8`](16-proje.md#pha8) | `AbsEntry` = `AbsEntry` |

## APH2

PHA2 geçmişi: alt proje aşamalarının açık konuları

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `AREA` | int |  | Konu alanı |
| `PRIORITY` | int |  | Öncelik |
| `REMARKS` | ntext |  | Açıklama |
| `CLOSED` | char | 1 | Kapandı mı |
| `SOLUTION` | nvarchar | 254 | Çözüm |
| `RESPNSIBLE` | int |  | Sorumlu |
| `ENTERED` | int |  | Kaydeden |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA2`](16-proje.md#pha2) | `AbsEntry` = `AbsEntry` |

## ATSH

OTSH geçmişi: zaman çizelgesi başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OTSH` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocNum` | int |  | Çizelge numarası |
| `ProjectID` | int |  | Projenin iç numarası |
| `Type` | char | 1 | Çizelgeyi dolduranın türü |
| `UserID` | int |  | Dolduranın numarası |
| `FirstName` | nvarchar | 50 | Ad |
| `LastName` | nvarchar | 50 | Soyad |
| `Department` | smallint |  | Departman |
| `DateFrom` | datetime |  | Başlangıç tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OTSH`](16-proje.md#otsh) | `AbsEntry` = `AbsEntry` |

## ASH1

TSH1 geçmişi: zaman çizelgesi satırları

> Kayıt değişince eski hâli buraya yazılır. Alanları `TSH1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Çizelgenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Date` | datetime |  | Çalışma tarihi |
| `ActType` | int |  | Aktivite türü |
| `LaborItem` | nvarchar | 50 | İşçilik kalemi |
| `StartTime` | int |  | Başlangıç saati |
| `EndTime` | int |  | Bitiş saati |
| `Break` | int |  | Mola süresi |
| `EffectTm` | int |  | Net çalışma süresi |
| `BillableTm` | int |  | Faturalanabilir süre |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`TSH1`](16-proje.md#tsh1) | `AbsEntry` = `AbsEntry` |

## APM2

PMG2 geçmişi: proje aşamalarının açık konuları

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `AREA` | int |  | Konu alanı |
| `PRIORITY` | int |  | Öncelik |
| `REMARKS` | ntext |  | Açıklama |
| `CLOSED` | char | 1 | Kapandı mı |
| `SOLUTION` | nvarchar | 254 | Çözüm |
| `RESPNSIBLE` | int |  | Sorumlu |
| `ENTERED` | int |  | Kaydeden |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG2`](16-proje.md#pmg2) | `AbsEntry` = `AbsEntry` |

## APM3

PMG3 geçmişi: proje aşamalarının ek dosyaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `PATH` | ntext |  | Dosya klasörü |
| `FILE` | nvarchar | 100 | Dosya adı |
| `DATE` | datetime |  | Eklenme tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG3`](16-proje.md#pmg3) | `AbsEntry` = `AbsEntry` |

## APH3

PHA3 geçmişi: alt proje aşamalarının ek dosyaları

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `PATH` | ntext |  | Dosya klasörü |
| `FILE` | nvarchar | 100 | Dosya adı |
| `DATE` | datetime |  | Eklenme tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA3`](16-proje.md#pha3) | `AbsEntry` = `AbsEntry` |

## APM5

PMG5 geçmişi: proje aşamalarında çalışan kişiler

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG5`](16-proje.md#pmg5) | `AbsEntry` = `AbsEntry` |

## APH5

PHA5 geçmişi: alt proje aşamalarında çalışan kişiler

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA5`](16-proje.md#pha5) | `AbsEntry` = `AbsEntry` |

## APM6

PMG6 geçmişi: proje aşamalarının aktiviteleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `ACTIVITYID` | int |  | Aktivite numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG6`](16-proje.md#pmg6) | `AbsEntry` = `AbsEntry` |

## APH6

PHA6 geçmişi: alt proje aşamalarının aktiviteleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA6` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `ACTIVITYID` | int |  | Aktivite numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA6`](16-proje.md#pha6) | `AbsEntry` = `AbsEntry` |

## APM7

PMG7 geçmişi: proje aşamalarının üretim emirleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `PMG7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `DocEntry` | int |  | Üretim emrinin iç numarası |
| `DOCNUM` | int |  | Üretim emrinin numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PMG7`](16-proje.md#pmg7) | `AbsEntry` = `AbsEntry` |

## APH7

PHA7 geçmişi: alt proje aşamalarının üretim emirleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `PHA7` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LineID`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Alt projenin iç numarası |
| `LineID` | int |  | Satır numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `StageID` | int |  | Aşama numarası |
| `DocEntry` | int |  | Üretim emrinin iç numarası |
| `DOCNUM` | int |  | Üretim emrinin numarası |
| `Chargeable` | char | 1 | Faturalanabilir mi |
| `Charged` | numeric | 19,6 | Faturalandı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`PHA7`](16-proje.md#pha7) | `AbsEntry` = `AbsEntry` |

## AADM

OADM geçmişi: şirket ayarları: ad, para birimi, ondalık sayıları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OADM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Kayıt kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `CompnyName` | nvarchar | 100 | Şirket adı |
| `CompnyAddr` | nvarchar | 254 | Şirket adresi |
| `Country` | nvarchar | 3 | Ülke kodu |
| `MainCurncy` | nvarchar | 3 | Yerel para birimi |
| `SysCurrncy` | nvarchar | 3 | Sistem para birimi |
| `DirectRate` | char | 1 | Kurun yönü (doğrudan veya dolaylı) |
| `TaxIdNum` | nvarchar | 32 | Vergi numarası |
| `RevOffice` | nvarchar | 100 | Vergi dairesi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OADM`](17-yonetim.md#oadm) | `Code` = `Code` |

## AAD1

ADM1 geçmişi: şirket ayarları eki: parçalı adres bilgileri

> Kayıt değişince eski hâli buraya yazılır. Alanları `ADM1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Kayıt kodu |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `Block` | nvarchar | 100 | Mahalle |
| `Building` | nvarchar | 100 | Bina bilgisi |
| `City` | nvarchar | 100 | Şehir |
| `ZipCode` | nvarchar | 20 | Posta kodu |
| `County` | nvarchar | 100 | İlçe |
| `State` | nvarchar | 3 | İl veya eyalet kodu |
| `Country` | nvarchar | 3 | Ülke kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ADM1`](17-yonetim.md#adm1) | `Code` = `Code` |

## ABPL

OBPL geçmişi: şubeler (iş yerleri)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OBPL` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `BPLId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BPLName` | nvarchar | 100 | Şube adı |
| `BPLFrName` | nvarchar | 100 | Yabancı dildeki şube adı |
| `VATRegNum` | nvarchar | 12 | Şubenin vergi numarası |
| `TaxIdNum` | nvarchar | 32 | Şubenin vergi kayıt numarası |
| `MainBPL` | char | 1 | Ana şube mi |
| `Disabled` | char | 1 | Kapalı mı (Y: Evet, N: Hayır) |
| `DflCust` | nvarchar | 15 | Varsayılan müşteri |
| `DflVendor` | nvarchar | 15 | Varsayılan satıcı |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## AUSR

OUSR geçmişi: program kullanıcıları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OUSR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `USERID`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USERID` | smallint |  | Kullanıcının iç numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `USER_CODE` | nvarchar | 25 | Kullanıcı kodu (girişte yazılan) |
| `U_NAME` | nvarchar | 155 | Kullanıcı adı |
| `SUPERUSER` | char | 1 | Süper kullanıcı mı (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `GROUPS` | smallint |  | Kullanıcı durumu (0: Normal, 99: Silinmiş) |
| `E_Mail` | nvarchar | 100 | E-posta |
| `PortNum` | nvarchar | 50 | Cep telefonu |
| `Department` | smallint |  | Departman |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `USERID` | [`OUSR`](17-yonetim.md#ousr) | `USERID` = `USERID` |

## AUGR

OUGR geçmişi: yetki grupları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OUGR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `GroupId`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | smallint |  | Grup numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `GroupName` | nvarchar |  | Grup adı |
| `GroupDec` | nvarchar |  | Grup açıklaması |
| `GroupType` | char |  | Grup türü |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `DueDate` | datetime |  | Bitiş tarihi |
| `userSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `updateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GroupId` | [`OUGR`](17-yonetim.md#ougr) | `GroupId` = `GroupId` |

## ANNM

ONNM geçmişi: belge numaralama başlığı

> Kayıt değişince eski hâli buraya yazılır. Alanları `ONNM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `ObjectCode`, `DocSubType`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ObjectCode` | nvarchar |  | Belgenin nesne türü |
| `DocSubType` | nvarchar |  | Belge alt türü |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DfltSeries` | int |  | Varsayılan seri |
| `AutoKey` | int |  | Sıradaki iç numara |
| `DocAlias` | nvarchar |  | Belgenin diğer adı |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ObjectCode` | [`ONNM`](17-yonetim.md#onnm) | `ObjectCode` = `ObjectCode` |

## ANN1

NNM1 geçmişi: numara serileri

> Kayıt değişince eski hâli buraya yazılır. Alanları `NNM1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Series`, `logInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Series` | int |  | Seri numarası |
| `logInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjectCode` | nvarchar |  | Belgenin nesne türü |
| `DocSubType` | nvarchar |  | Belge alt türü |
| `SeriesName` | nvarchar |  | Seri adı |
| `InitialNum` | int |  | İlk numara |
| `NextNumber` | int |  | Sıradaki numara |
| `LastNum` | int |  | Son numara |
| `BeginStr` | nvarchar |  | Numaranın ön eki |
| `EndStr` | nvarchar |  | Numaranın son eki |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |

## AUQR

OUQR geçmişi: kayıtlı kullanıcı sorguları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OUQR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `IntrnalKey`, `QCategory`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IntrnalKey` | int |  | Sorgu numarası |
| `QCategory` | int |  | Kategori numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `QName` | nvarchar |  | Sorgu adı |
| `QString` | ntext |  | Sorgunun metni |
| `QType` | char |  | Sorgu türü |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IntrnalKey` | [`OUQR`](17-yonetim.md#ouqr) | `IntrnalKey` = `IntrnalKey` |

## AECM

OECM geçmişi: elektronik belge iletişim türleri

> Kayıt değişince eski hâli buraya yazılır. Alanları `OECM` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | İletişim türü |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Descr` | nvarchar | 200 | Açıklama |
| `IsActive` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OECM`](17-yonetim.md#oecm) | `Code` = `Code` |

## AEC2

ECM2 geçmişi: elektronik belge gönderim kayıtları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ECM2` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `Code` | nvarchar | 8 | İletişim türü |
| `SrcObjType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `SrcObjAbs` | int |  | Kaynak belgenin iç numarası |
| `ActType` | char | 1 | İşlem türü |
| `ActDesc` | nvarchar | 100 | İşlem açıklaması |
| `ActStatus` | char | 1 | İşlem durumu |
| `ActMessage` | nvarchar | 254 | İşlem mesajı |
| `ReportID` | nvarchar | 50 | Rapor veya belge kimliği |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ECM2`](17-yonetim.md#ecm2) | `AbsEntry` = `AbsEntry` |

## AAAR

OAAR geçmişi: onaylayan vekilleri: izindeyken yerine kimin onaylayacağı

> Kayıt değişince eski hâli buraya yazılır. Alanları `OAAR` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `AuthrID` | int |  | Asıl onaylayan |
| `SubsttID` | int |  | Vekil onaylayan |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `WtmCode` | int |  | Onay şablonu |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |
| `Applied` | char |  | Uygulandı mı |
| `UserSign` | int |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OAAR`](17-yonetim.md#oaar) | `AbsEntry` = `AbsEntry` |

## AADP

OADP geçmişi: yazdırma ayarları

> Kayıt değişince eski hâli buraya yazılır. Alanları `OADP` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `PrintId`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrintId` | nvarchar | 4 | Ayar numarası |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjList` | int |  | Geçerli olduğu nesneler |
| `MaxLineNum` | smallint |  | Sayfadaki en çok satır |
| `PrnCompany` | char | 1 | Antetli kâğıda mı yazdırılıyor |
| `WordPath` | ntext |  | Word şablon klasörü |
| `BitmapPath` | ntext |  | Resim klasörü |
| `ExportCode` | char | 1 | Dışa aktarma kodu |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PrintId` | [`OADP`](17-yonetim.md#oadp) | `PrintId` = `PrintId` |

## APFS

OPFS geçmişi: kişisel veri alanlarının tanımı (KVKK/GDPR araçları)

> Kayıt değişince eski hâli buraya yazılır. Alanları `OPFS` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LogInstanc` | int |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `TableName` | nvarchar | 20 | Tablo adı |
| `FieldName` | nvarchar | 50 | Alan adı |
| `RefObjType` | nvarchar | 20 | Verinin ait olduğu nesne türü |
| `Category` | char | 1 | Veri kategorisi |
| `Type` | char | 1 | Veri sınıfı |
| `Descr` | nvarchar | 254 | Açıklama |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OPFS`](17-yonetim.md#opfs) | `AbsEntry` = `AbsEntry` |

## AEC1

ECM1 geçmişi: elektronik belge iletişim türlerinin ayarları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ECM1` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `Code`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | İletişim türü |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `ParamName` | nvarchar | 100 | Parametre adı |
| `ParamValue` | ntext |  | Parametre değeri |
| `ParamType` | nvarchar | 2 | Parametre türü |
| `ParamVisib` | char | 1 | Ekranda görünür mü |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ECM1`](19-rapor-entegrasyon.md#ecm1) | `Code` = `Code` |

## AEC3

ECM3 geçmişi: elektronik belge gönderimlerinin durum ve hata kayıtları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ECM3` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Gönderimin iç numarası |
| `LogNum` | int |  | Kayıt numarası |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `LogType` | char | 1 | Kayıt türü |
| `LogMessage` | ntext |  | Mesaj |
| `LogData` | ntext |  | Ayrıntı verisi |
| `LogOpDate` | datetime |  | İşlem tarihi |
| `LogOpTS` | int |  | İşlem saati |
| `ExportFmt` | int |  | Dosya biçimi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ECM3`](19-rapor-entegrasyon.md#ecm3) | `AbsEntry` = `AbsEntry` |

## AEC4

ECM4 geçmişi: gelen elektronik belgelerin eşleştirme kuralları

> Kayıt değişince eski hâli buraya yazılır. Alanları `ECM4` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `Code`, `LineNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 8 | İletişim türü |
| `LineNum` | int |  | Satır numarası |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `ObjXPath` | nvarchar | 254 | Belge türünün XML yolu |
| `FieldType` | char | 1 | Alan türü |
| `FieldXPath` | nvarchar | 254 | Alanın XML yolu |
| `ImportFmt` | int |  | Dosya biçimi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ECM4`](19-rapor-entegrasyon.md#ecm4) | `AbsEntry` = `AbsEntry` |

## AEC5

ECM5 geçmişi: elektronik gönderime bağlı belgeler

> Kayıt değişince eski hâli buraya yazılır. Alanları `ECM5` ile aynıdır, burada başlıcaları yazıldı.

**Birincil anahtar:** `AbsEntry`, `LogNum`, `LogInstanc` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Gönderimin iç numarası |
| `LogNum` | int |  | Kayıt numarası |
| `LogInstanc` | smallint |  | Değişiklik sırası; her kayıt değişikliğinde artar |
| `DocType` | int |  | Belgenin nesne türü |
| `DocAbs` | int |  | Belgenin iç numarası |
| `DocNum` | int |  | Belge numarası |
| `UUID` | nvarchar | 50 | Belgenin tekil kimliği |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `UserSign2` | smallint |  | Değişikliği yapan kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Değişiklik tarihi |
| `UpdateTS` | int |  | Değişiklik saati (SSDDSN biçiminde sayı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`ECM5`](19-rapor-entegrasyon.md#ecm5) | `AbsEntry` = `AbsEntry` |
