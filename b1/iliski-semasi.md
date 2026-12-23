# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Şemalar bağlantının mantığını gösterir. SAP Business One bu bağlantıları veritabanında yabancı anahtar olarak tanımlamaz; birleştirme koşulunu siz yazarsınız.

## Satış süreci

```mermaid
erDiagram
    OCRD ||--o{ ORDR : "CardCode"
    ORDR ||--o{ RDR1 : "DocEntry"
    RDR1 ||--o{ DLN1 : "BaseType 17, BaseEntry, BaseLine"
    ODLN ||--o{ DLN1 : "DocEntry"
    DLN1 ||--o{ INV1 : "BaseType 15, BaseEntry, BaseLine"
    OINV ||--o{ INV1 : "DocEntry"
    OINV ||--o{ INV6 : "DocEntry"
    INV1 ||--o{ RIN1 : "BaseType 13, BaseEntry, BaseLine"
    ORIN ||--o{ RIN1 : "DocEntry"
    OITM ||--o{ RDR1 : "ItemCode"
    OINV ||--o| OJDT : "TransId"
```

## Satın alma süreci

```mermaid
erDiagram
    OPRQ ||--o{ PRQ1 : "DocEntry"
    PRQ1 ||--o{ POR1 : "BaseType 1470000113"
    OCRD ||--o{ OPOR : "CardCode"
    OPOR ||--o{ POR1 : "DocEntry"
    POR1 ||--o{ PDN1 : "BaseType 22, BaseEntry, BaseLine"
    OPDN ||--o{ PDN1 : "DocEntry"
    PDN1 ||--o{ PCH1 : "BaseType 20, BaseEntry, BaseLine"
    OPCH ||--o{ PCH1 : "DocEntry"
    OPCH ||--o{ PCH6 : "DocEntry"
    OPDN ||--o{ IPF1 : "BaseType 20, BaseEntry"
    OIPF ||--o{ IPF1 : "DocEntry"
```

## Muhasebe ve cari

```mermaid
erDiagram
    OJDT ||--o{ JDT1 : "TransId"
    OACT ||--o{ JDT1 : "Account"
    OCRD ||--o{ JDT1 : "ShortName"
    OITR ||--o{ ITR1 : "ReconNum"
    JDT1 ||--o{ ITR1 : "TransId, TransRowId"
    OOCR ||--o{ JDT1 : "ProfitCode"
    OOCR ||--o{ OCR1 : "OcrCode"
    OPRC ||--o{ OCR1 : "PrcCode"
    OFPR ||--o{ OJDT : "FinncPriod"
```

## Tahsilat, ödeme ve çek

```mermaid
erDiagram
    OCRD ||--o{ ORCT : "CardCode"
    ORCT ||--o{ RCT1 : "DocNum"
    ORCT ||--o{ RCT2 : "DocNum"
    OINV ||--o{ RCT2 : "InvType 13, DocEntry"
    RCT1 ||--o| OCHH : "CheckKey"
    OVPM ||--o{ VPM1 : "DocNum"
    OVPM ||--o{ VPM2 : "DocNum"
    OPCH ||--o{ VPM2 : "InvType 18, DocEntry"
    VPM1 ||--o| OCHO : "CheckKey"
```

## Stok, parti ve seri

```mermaid
erDiagram
    OITB ||--o{ OITM : "ItmsGrpCod"
    OITM ||--o{ OITW : "ItemCode"
    OWHS ||--o{ OITW : "WhsCode"
    OITM ||--o{ ITM1 : "ItemCode"
    OPLN ||--o{ ITM1 : "PriceList"
    OITM ||--o{ OINM : "ItemCode"
    OITL ||--o{ ITL1 : "LogEntry"
    OBTN ||--o{ ITL1 : "ItemCode, SysNumber"
    OBTN ||--o{ OBTQ : "ItemCode, SysNumber"
    OSRN ||--o{ OSRQ : "ItemCode, SysNumber"
    OBIN ||--o{ OIBQ : "BinAbs"
```

## Üretim

```mermaid
erDiagram
    OITM ||--o| OITT : "Code"
    OITT ||--o{ ITT1 : "Father"
    OITM ||--o{ OWOR : "ItemCode"
    OWOR ||--o{ WOR1 : "DocEntry"
    OWOR ||--o{ IGE1 : "BaseType 202, BaseEntry"
    OWOR ||--o{ IGN1 : "BaseType 202, BaseEntry"
    ORSC ||--o{ WOR1 : "ItemCode (kaynak)"
```

## Servis, fırsat ve aktivite

```mermaid
erDiagram
    OCRD ||--o{ OSCL : "customer"
    OINS ||--o{ OSCL : "insID"
    OCTR ||--o{ OSCL : "contractID"
    OSCL ||--o{ SCL5 : "SrvcCallId"
    OCLG ||--o{ SCL5 : "ClgID"
    OCRD ||--o{ OOPR : "CardCode"
    OOPR ||--o{ OPR1 : "OpprId"
    OOPR ||--o{ OCLG : "OprId"
```

## Seri/parti seçimi ve raf hareketi

```mermaid
erDiagram
    OILM ||--o{ OBTL : "MessageID"
    OBIN ||--o{ OBTL : "BinAbs"
    OITL ||--o{ OBTL : "ITLEntry"
    OINV ||--o{ INV19 : "DocEntry"
    OBIN ||--o{ INV19 : "BinAbs"
```

## Stok sayımı

```mermaid
erDiagram
    OINC ||--o{ INC1 : "DocEntry"
    OINC ||--o{ INC8 : "DocEntry"
    INC1 ||--o{ INC9 : "DocEntry, LineNum"
    INC8 ||--o{ INC9 : "DocEntry, CounterNum"
    OIQR ||--o{ IQR1 : "DocEntry"
    OIQR ||--o{ IQR3 : "DocEntry"
```

## Değişiklik geçmişi

```mermaid
erDiagram
    OCRD ||--o{ ACRD : "CardCode"
    OITM ||--o{ AITM : "ItemCode"
    OINV ||--o{ ADOC : "ObjType, DocEntry"
    ADOC ||--o{ ADO1 : "ObjType, DocEntry, LogInstanc"
```

## Onay süreci

```mermaid
erDiagram
    OWTM ||--o{ OWDD : "WtmCode"
    OWDD ||--o{ WDD1 : "WddCode"
    OUSR ||--o{ WDD1 : "UserID"
    ODRF ||--o| OWDD : "DraftEntry"
```
