-- SAP HANA: rehberdeki tabloların alan yapısını listeler (yalnızca okuma).
-- Yalnızca tablo, alan ve tip bilgisini okur; belge, muhatap veya çalışan kaydı OKUMAZ.
-- SEMA yerine şirket şemanızın adını yazın, sonucu başlıklarıyla CSV olarak kaydedin.
-- OINM gibi bazı adlar tablo değil görünüm olduğundan ikisi birlikte okunur.
SELECT TABLO, ALAN, TIP, UZUNLUK
FROM (
    SELECT TABLE_NAME AS TABLO, COLUMN_NAME AS ALAN, DATA_TYPE_NAME AS TIP, LENGTH AS UZUNLUK, POSITION AS SIRA
    FROM SYS.TABLE_COLUMNS
    WHERE SCHEMA_NAME = 'SEMA'
    UNION ALL
    SELECT VIEW_NAME, COLUMN_NAME, DATA_TYPE_NAME, LENGTH, POSITION
    FROM SYS.VIEW_COLUMNS
    WHERE SCHEMA_NAME = 'SEMA'
)
WHERE LEFT(ALAN, 2) <> 'U_'
  AND TABLO IN (
    'ACD1', 'ACQ1', 'ADM1', 'ATC1', 'BGT1', 'BGT2', 'BGT3', 'BNK1', 'BOT1', 'BTF1', 'CDC1',
    'CHO1', 'CINF', 'CLG1', 'CPN1', 'CPN2', 'CPN3', 'CRD1', 'CRD2', 'CRD3', 'CRD4', 'CRD5',
    'CRD7', 'CRD8', 'CSHS', 'CTG1', 'CTR1', 'CUFD', 'DLN1', 'DLN10', 'DLN11', 'DLN12', 'DLN19',
    'DLN2', 'DLN21', 'DLN3', 'DLN4', 'DLN5', 'DLN6', 'DLN7', 'DLN8', 'DLN9', 'DPI1', 'DPI10',
    'DPI11', 'DPI12', 'DPI19', 'DPI2', 'DPI21', 'DPI3', 'DPI4', 'DPI5', 'DPI6', 'DPI7', 'DPI8',
    'DPI9', 'DPO1', 'DPO10', 'DPO11', 'DPO12', 'DPO19', 'DPO2', 'DPO21', 'DPO3', 'DPO4', 'DPO5',
    'DPO6', 'DPO7', 'DPO8', 'DPO9', 'DPS1', 'DRF1', 'DRF10', 'DRF11', 'DRF12', 'DRF19', 'DRF2',
    'DRF21', 'DRF3', 'DRF4', 'DRF5', 'DRF6', 'DRF7', 'DRF8', 'DRF9', 'DRN1', 'DRN2', 'DSC1',
    'DTP1', 'DWZ1', 'DWZ3', 'ECM2', 'EDG1', 'FAR1', 'FCT1', 'FIX1', 'FRC1', 'FTR1', 'HEM1',
    'HEM2', 'HEM3', 'HEM4', 'HEM5', 'HEM6', 'HLD1', 'HTM1', 'IGE1', 'IGE10', 'IGE11', 'IGE12',
    'IGE19', 'IGE2', 'IGE21', 'IGE3', 'IGE4', 'IGE5', 'IGE6', 'IGE7', 'IGE8', 'IGE9', 'IGN1',
    'IGN10', 'IGN11', 'IGN12', 'IGN19', 'IGN2', 'IGN21', 'IGN3', 'IGN4', 'IGN5', 'IGN6', 'IGN7',
    'IGN8', 'IGN9', 'ILM1', 'INC1', 'INC2', 'INC3', 'INV1', 'INV10', 'INV11', 'INV12', 'INV19',
    'INV2', 'INV21', 'INV3', 'INV4', 'INV5', 'INV6', 'INV7', 'INV8', 'INV9', 'IPF1', 'IPF2',
    'IPF3', 'IQI1', 'IQR1', 'ITL1', 'ITM1', 'ITM12', 'ITM13', 'ITM2', 'ITM4', 'ITM5', 'ITM6',
    'ITM7', 'ITM8', 'ITM9', 'ITR1', 'ITT1', 'ITT2', 'ITW1', 'IVL1', 'JDT1', 'JDT2', 'MDP1',
    'MLT1', 'MRV1', 'MRV2', 'MSN1', 'MSN2', 'MSN3', 'MSN4', 'MSN5', 'NNM1', 'NNM2', 'OACD',
    'OACP', 'OACQ', 'OACS', 'OACT', 'OADF', 'OADG', 'OADM', 'OADT', 'OAGP', 'OAGS', 'OAIB',
    'OALC', 'OALI', 'OALR', 'OALT', 'OAOB', 'OARG', 'OASC', 'OASG', 'OAT1', 'OAT2', 'OATC',
    'OBAT', 'OBBQ', 'OBCD', 'OBFC', 'OBGD', 'OBGS', 'OBGT', 'OBIN', 'OBNH', 'OBNK', 'OBOE',
    'OBOT', 'OBPL', 'OBPP', 'OBSL', 'OBTC', 'OBTD', 'OBTF', 'OBTN', 'OBTQ', 'OBTW', 'OCBI',
    'OCCS', 'OCCT', 'OCDC', 'OCDT', 'OCFT', 'OCFW', 'OCHH', 'OCHO', 'OCLA', 'OCLG', 'OCLO',
    'OCLS', 'OCLT', 'OCMT', 'OCOG', 'OCPN', 'OCPR', 'OCPT', 'OCQG', 'OCR1', 'OCRB', 'OCRC',
    'OCRD', 'OCRG', 'OCRH', 'OCRN', 'OCRP', 'OCRV', 'OCRY', 'OCST', 'OCTG', 'OCTR', 'OCTT',
    'OCYC', 'ODIM', 'ODLN', 'ODPA', 'ODPI', 'ODPO', 'ODPP', 'ODPS', 'ODPT', 'ODPV', 'ODRF',
    'ODRN', 'ODSC', 'ODTP', 'ODUN', 'ODUT', 'ODWZ', 'OECM', 'OEDG', 'OEGP', 'OEML', 'OEXD',
    'OFAR', 'OFCT', 'OFIX', 'OFPR', 'OFRC', 'OFRT', 'OFTR', 'OGAR', 'OHED', 'OHEM', 'OHLD',
    'OHPS', 'OHST', 'OHTM', 'OHTR', 'OHTY', 'OIBQ', 'OIBT', 'OIDC', 'OIDX', 'OIGE', 'OIGN',
    'OILM', 'OINC', 'OINM', 'OINS', 'OINV', 'OIPF', 'OIQI', 'OIQR', 'OITB', 'OITG', 'OITL',
    'OITM', 'OITR', 'OITT', 'OITW', 'OIVK', 'OIVL', 'OJDT', 'OLCT', 'OLGT', 'OLNG', 'OMDP',
    'OMLT', 'OMRC', 'OMRV', 'OMSN', 'OMTH', 'ONNM', 'OOAT', 'OOCR', 'OOFR', 'OOIN', 'OOIR',
    'OOND', 'OOPR', 'OORL', 'OOSR', 'OOST', 'OPCH', 'OPDF', 'OPDN', 'OPEX', 'OPHA', 'OPID',
    'OPKG', 'OPKL', 'OPLN', 'OPMG', 'OPOR', 'OPQT', 'OPR1', 'OPR2', 'OPR3', 'OPR4', 'OPR5',
    'OPRC', 'OPRJ', 'OPRQ', 'OPRR', 'OPRT', 'OPST', 'OPWZ', 'OPYB', 'OPYD', 'OPYM', 'OQCN',
    'OQUE', 'OQUT', 'ORCJ', 'ORCL', 'ORCM', 'ORCP', 'ORCR', 'ORCT', 'ORDN', 'ORDR', 'ORIN',
    'ORIT', 'ORPC', 'ORPD', 'ORRR', 'ORSB', 'ORSC', 'ORSG', 'ORST', 'ORTI', 'ORTT', 'OSBQ',
    'OSCL', 'OSCN', 'OSCO', 'OSCP', 'OSCS', 'OSCT', 'OSHP', 'OSLP', 'OSLT', 'OSPG', 'OSPP',
    'OSRI', 'OSRN', 'OSRQ', 'OSST', 'OSTA', 'OSTC', 'OSTT', 'OTAX', 'OTER', 'OTGG', 'OTRC',
    'OTRT', 'OTSH', 'OUBR', 'OUDG', 'OUDO', 'OUDP', 'OUGP', 'OUGR', 'OUOM', 'OUPT', 'OUQR',
    'OUSR', 'OUTB', 'OVPM', 'OVTG', 'OWDD', 'OWGT', 'OWHS', 'OWHT', 'OWKO', 'OWOR', 'OWST',
    'OWTM', 'OWTQ', 'OWTR', 'OWTX', 'PCH1', 'PCH10', 'PCH11', 'PCH12', 'PCH19', 'PCH2', 'PCH21',
    'PCH3', 'PCH4', 'PCH5', 'PCH6', 'PCH7', 'PCH8', 'PCH9', 'PDF1', 'PDF2', 'PDF4', 'PDN1',
    'PDN10', 'PDN11', 'PDN12', 'PDN19', 'PDN2', 'PDN21', 'PDN3', 'PDN4', 'PDN5', 'PDN6', 'PDN7',
    'PDN8', 'PDN9', 'PHA1', 'PHA2', 'PHA4', 'PHA8', 'PKL1', 'PKL2', 'PMC1', 'PMC2', 'PMC5',
    'PMC6', 'PMG1', 'PMG4', 'PMG8', 'POR1', 'POR10', 'POR11', 'POR12', 'POR19', 'POR2', 'POR21',
    'POR3', 'POR4', 'POR5', 'POR6', 'POR7', 'POR8', 'POR9', 'PQT1', 'PQT10', 'PQT11', 'PQT12',
    'PQT19', 'PQT2', 'PQT21', 'PQT3', 'PQT4', 'PQT5', 'PQT6', 'PQT7', 'PQT8', 'PQT9', 'PRQ1',
    'PRQ10', 'PRQ11', 'PRQ12', 'PRQ19', 'PRQ2', 'PRQ21', 'PRQ3', 'PRQ4', 'PRQ5', 'PRQ6', 'PRQ7',
    'PRQ8', 'PRQ9', 'PRR1', 'PRR10', 'PRR11', 'PRR12', 'PRR19', 'PRR2', 'PRR21', 'PRR3', 'PRR4',
    'PRR5', 'PRR6', 'PRR7', 'PRR8', 'PRR9', 'PWZ1', 'PWZ3', 'PWZ4', 'PYM1', 'QUE1', 'QUE2',
    'QUT1', 'QUT10', 'QUT11', 'QUT12', 'QUT19', 'QUT2', 'QUT21', 'QUT3', 'QUT4', 'QUT5', 'QUT6',
    'QUT7', 'QUT8', 'QUT9', 'RCR1', 'RCT1', 'RCT2', 'RCT3', 'RCT4', 'RCT6', 'RDN1', 'RDN10',
    'RDN11', 'RDN12', 'RDN19', 'RDN2', 'RDN21', 'RDN3', 'RDN4', 'RDN5', 'RDN6', 'RDN7', 'RDN8',
    'RDN9', 'RDOC', 'RDR1', 'RDR10', 'RDR11', 'RDR12', 'RDR19', 'RDR2', 'RDR21', 'RDR3', 'RDR4',
    'RDR5', 'RDR6', 'RDR7', 'RDR8', 'RDR9', 'RIN1', 'RIN10', 'RIN11', 'RIN12', 'RIN19', 'RIN2',
    'RIN21', 'RIN3', 'RIN4', 'RIN5', 'RIN6', 'RIN7', 'RIN8', 'RIN9', 'RPC1', 'RPC10', 'RPC11',
    'RPC12', 'RPC19', 'RPC2', 'RPC21', 'RPC3', 'RPC4', 'RPC5', 'RPC6', 'RPC7', 'RPC8', 'RPC9',
    'RPD1', 'RPD10', 'RPD11', 'RPD12', 'RPD19', 'RPD2', 'RPD21', 'RPD3', 'RPD4', 'RPD5', 'RPD6',
    'RPD7', 'RPD8', 'RPD9', 'RRR1', 'RRR10', 'RRR11', 'RRR12', 'RRR19', 'RRR2', 'RRR21', 'RRR3',
    'RRR4', 'RRR5', 'RRR6', 'RRR7', 'RRR8', 'RRR9', 'RSC1', 'RSC2', 'RSC4', 'RSC6', 'RTI1',
    'RTYP', 'SCL1', 'SCL2', 'SCL3', 'SCL4', 'SCL5', 'SCL6', 'SPP1', 'SPP2', 'STC1', 'TAX1',
    'TGG1', 'TRT1', 'TSH1', 'UDO1', 'UDO2', 'UDO3', 'UFD1', 'UGP1', 'USR3', 'USR5', 'USR6',
    'USR7', 'VPM1', 'VPM2', 'VPM3', 'VPM4', 'VPM6', 'VTG1', 'WDD1', 'WDD2', 'WHT1', 'WKO1',
    'WOR1', 'WOR2', 'WOR4', 'WOR5', 'WST1', 'WTM1', 'WTM2', 'WTM3', 'WTM4', 'WTM5', 'WTQ1',
    'WTQ10', 'WTQ11', 'WTQ12', 'WTQ19', 'WTQ2', 'WTQ21', 'WTQ3', 'WTQ4', 'WTQ5', 'WTQ6', 'WTQ7',
    'WTQ8', 'WTQ9', 'WTR1', 'WTR10', 'WTR11', 'WTR12', 'WTR19', 'WTR2', 'WTR21', 'WTR3', 'WTR4',
    'WTR5', 'WTR6', 'WTR7', 'WTR8', 'WTR9', 'WTX1'
  )
ORDER BY TABLO, SIRA;
