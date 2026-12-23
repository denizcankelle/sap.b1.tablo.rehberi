# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. İptal belgelerini yanlış süzmek

İptal edilen belge silinmez. Eski belgede `CANCELED = 'Y'`, onu iptal eden ters belgede `CANCELED = 'C'` olur. İkisinin tutarı da artı yazılır.

```sql
WHERE CANCELED = 'N'      -- doğru: ikisi de dışarıda
WHERE CANCELED <> 'Y'     -- yanlış: ters belge satış gibi toplanır
```

Muhasebe (`JDT1`) ve stok (`OINM`) tarafında süzgeç gerekmez. İptal orada ters kayıtla yazılır, toplam kendiliğinden doğru çıkar.

## 2. `DocNum` ile birleştirmek

`DocNum` ekrandaki numaradır ve farklı serilerde yinelenebilir. Başlık ile satırı her zaman `DocEntry` ile bağlayın.

Tahsilat ve ödeme tablolarında adlar yanıltıcıdır: `RCT2.DocNum` tahsilatın iç numarası (`ORCT.DocEntry`), `RCT2.DocEntry` ise kapatılan faturanın iç numarasıdır.

## 3. Kaynak belge türünü yazmamak

`BaseEntry` tek başına hangi belgeye ait olduğunu söylemez. 15 numaralı kayıt hem siparişte hem teslimatta bulunabilir.

```sql
JOIN INV1 f ON f.BaseType = 15 AND f.BaseEntry = t.DocEntry AND f.BaseLine = t.LineNum
```

`RCT2` ve `VPM2` için de `InvType` koşulunu ekleyin.

## 4. `Account` ile `ShortName` alanını karıştırmak

`JDT1.Account` her zaman ana hesaptır. Muhatap satırında kontrol hesabını gösterir. Muhatap kodu `JDT1.ShortName` alanındadır.

- Cari bakiyesi için: `ShortName = OCRD.CardCode`
- Mizan için: `Account = OACT.AcctCode`

## 5. Satışı `DocTotal` ile toplamak

`DocTotal` KDV ve nakliye gibi ek masrafları içerir, düşülen avansı içermez. KDV hariç satış için satırları toplayıp belge indirimini düşün:

```sql
SUM(s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100))
```

`LineTotal` satır indiriminden sonraki, belge indiriminden önceki tutardır. Alacak dekontları (`ORIN`) artı yazılır; onları ayrıca düşün. İndirim oranı yuvarlandığı için kuruş farkı olabilir.

## 6. Avans faturasını satış saymak

`ODPI` avans faturasıdır, satış değildir. Aynı iş için sonradan kesilen `OINV` ile birlikte toplanırsa satış iki kez sayılır. Avansı geri alan alacak dekontlarında satırın `BaseType` değeri 203'tür; satış raporunda onları da dışarıda bırakın.

## 7. Taksitli belgede tek vade kullanmak

`OINV.DocDueDate` tek tarihtir. Taksitlerin ayrı vadeleri `INV6` tablosunda, muhasebede ise `JDT1` satırlarındadır. Yaşlandırmayı bu ikisinden biriyle yapın.

## 8. Geçmiş tarihli açık bakiyeyi yanlış almak

`BalDueDeb`, `BalDueCred`, `OCRD.Balance`, `OITW.OnHand` ve `PaidToDate` bugünkü durumu gösterir. Geçmiş bir tarih için:

- Bakiye: `JDT1` satırlarını `RefDate` ile süzüp toplayın.
- Stok miktarı: `OINM` satırlarını `DocDate` ile süzüp `InQty - OutQty` toplayın.
- Açık kalem: o tarihten sonraki kapatmaları `OITR` ve `ITR1` ile geri ekleyin.

## 9. HANA'da çift tırnağı unutmak

HANA, tırnaksız yazılan adı büyük harfe çevirir. `DocEntry` alanını `DOCENTRY` diye arar ve bulamaz.

| SQL Server | HANA |
|---|---|
| `SELECT DocNum FROM OINV` | `SELECT "DocNum" FROM "SEMA"."OINV"` |
| `ISNULL(x, 0)` | `IFNULL(x, 0)`; `COALESCE` ikisinde de çalışır |
| `GETDATE()` | `CURRENT_DATE`, saatle birlikte `CURRENT_TIMESTAMP` |
| `DATEDIFF(day, a, b)` | `DAYS_BETWEEN(a, b)` |
| `DATEADD(day, 7, a)` | `ADD_DAYS(a, 7)` |
| `a + b` (metin) | `a \|\| b` |
| `SELECT 1` | `SELECT 1 FROM DUMMY` |
| `[@ARACLAR]` | `"SEMA"."@ARACLAR"` |

Alan adlarının büyük ve küçük harfleri tabloya göre değişir: `OITM.ItemCode` ama `OINS.itemCode`, `OITM.validFor` ama `OACT.ValidFor`. HANA'da rehberdeki yazımı aynen kullanın.

## 10. Tablolara doğrudan yazmak

`INSERT`, `UPDATE` ve `DELETE` ile veri değiştirmeyin. Bakiye, stok ve bağlı kayıtlar bozulur. Veri yazmak için DI API veya Service Layer kullanın. Bu rehberdeki bütün sorgular yalnızca okuma yapar.

## 11. Büyük tabloları süzmeden okumak

`JDT1`, `OINM` ve `INV1` milyonlarca satıra çıkabilir. Tarih koşulunu her zaman yazın. SQL Server'da yoğun saatlerde rapor çekiyorsanız kilitlenmeleri azaltmak için sistem yöneticinizle okuma yöntemini konuşun.

## 12. Geçmiş tablosunu ana tablo sanmak

`ACRD`, `AITM` ve `ADOC` gibi `A` ile başlayan tablolar kaydın eski hâllerini tutar; her değişiklik yeni bir satırdır. Bunları rapora doğrudan katarsanız aynı kart veya belge birkaç kez sayılır. Birleştirirken `LogInstanc` alanını da kullanın.

`ADOC` bütün belge türlerini bir arada tutar. `DocEntry` tek başına yetmez, `ObjType` koşulunu da yazın:

```sql
SELECT * FROM ADOC WHERE ObjType = '13' AND DocEntry = 1250 ORDER BY LogInstanc
```

## 13. Taslak, şablon ve kopya tabloları karıştırmak

`ODRF` belge, `OPDF` ödeme, `OICD` sayım, `OIPD` sayım farkı taslağıdır. Hiçbiri stoku veya bakiyeyi değiştirmez. Adında `SITM`, `UITM` gibi başka bir ön ek bulunan tablolar programın hesaplama sırasında kullandığı kopyalardır; raporda kullanmayın, bu yüzden rehbere de alınmadılar.
