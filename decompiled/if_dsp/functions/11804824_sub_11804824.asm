; ============================================================================
; Function: sub_11804824
; Address:  0x11804824 - 0x11804F34 (size=1808 bytes, chunks=1)
; Callers (1):
;   <- 0x11804F58 (sub_11804F34) [Code_Near_Call]
; Callees (3):
;   -> 0x11814F80 (sub_11814F80) [Code_Near_Call]
;   -> 0x11804748 (sub_11804748) [Code_Near_Call]
;   -> 0x11803F30 (sub_11803F30) [Code_Near_Call]
; ============================================================================

sub_11804824:
  ; XREF IN: 0x11804F58(Code_Near_Call)
  11804824  F731                      STW     .D2    B3, *B15--(8)
  11804826  7726                      STW     .D2    A12, *B15--(8)
  11804828  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180482A  4646                      MV      .L1    A4, A10
  1180482C  AB378903                  MVK     .S2    126Fh, B7
  11804830  6F2F0003          ||      LDW     .D2    *B14(0BCh), B6  ; XREF OUT: 0x1182D5C4:dword_1182D5C4
  11804834  028E1002          ||      MPYSP   .M2    B4, B4, B4
  11804838  A83B5F02                  MVK     .S1    0FFFFBE77h, A4
  1180483C  0000E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  11804840  EA419D03                  MVKH    .S2    3A830000h, B7
  11804844  E8BF1F02                  MVKH    .S1    3F7F0000h, A4
  11804848  02EE1002                  MPYSP   .M2    B7, B4, B4
  1180484C  02DE1003                  MPYSP   .M2X   B6, A4, B6
  11804850  00400000                  NOP            3
  11804854  1A821802                  ADDSP   .L2    B4, B6, B4
  11804858  00400000                  NOP            3
  1180485C  7E2F0002                  STW     .D2    B4, *B14(0BCh)  ; XREF OUT: 0x1182D5C4:dword_1182D5C4
  11804860  64A22802                  LDW     .D1    *A10(14h), A4
  11804864  00600000                  NOP            4
  11804868  DA1A1000                  CMPLT   .L2X   0, A4, B0
  1180486C  58E01322            [B0]  SUB     .L1    A4, 1, A4
  11804870  74A22822            [B0]  STW     .D1    A4, *A10(14h)
  11804874  6482A831            [!B0] LDW     .D1    *A10(10h), A3
  11804878  58A30420            [B0]  MVK     .L1    1, A0
  1180487C  2AD06E03                  MVK     .S2    0FFFFDDA0h, B6
  11804880  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x1182DDA0:__switch_tables
  11804884  6E318032            [!B0] LDW     .D2    *B14(0C4h), B5  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804888  58E00F32            [!B0] SUB     .L1    A3, 1, A4
  1180488C  D88B1030            [!B0] CMPLTU  .L1    4, A4, A0
  11804890  A14C8CD1            [!A0] SHL     .S1    A3, 2, A3
  11804894  12D500C0          ||[A0]  B       .S2    loc_11804F28  ; XREF OUT: 0x11804F28:loc_11804F28
  11804898  58808FD1            [!A0] SUB     .L1    A3, 4, A3
  1180489C  78709801                  ADD     .L1X   A3, B6, A3
  118048A0  64028CD1            [!A0] LDW     .D1    *A3, A3
  118048A4  6E2C                      NOP            2
  118048A6  6E2C                      NOP            2
  118048A8  62B38C00                  BNOP    .S2X   A3, 5  ; XREF OUT: 0x118048AC:loc_118048AC, 0x118049DC:loc_118049DC, 0x11804B54:loc_11804B54, 0x11804E20:loc_11804E20
loc_118048AC:
  ; XREF IN: 0x118048A8(Code_Near_Jump), 0x1182DDB0(Data_Offset)
  118048AC  73FF                      MVK     .S2    255, B6
  118048AE  09AF                      CMPLT   .L2    B5, B6, B0
  118048B0  20A18630            [!B0] BNOP    .S1    loc_118049AC, 5  ; XREF OUT: 0x118049AC:loc_118049AC
  118048B4  10DC2000                  B       .S1    sub_11814F80  ; XREF OUT: 0x11814F80:sub_11814F80
  118048B8  62618901                  ADDKPC  .S2    loc_118048C4, B3, 3  ; XREF OUT: 0x118048C4:loc_118048C4
  118048BC  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  118048C0  D81F1002                  MV      .L1X   B4, A4
loc_118048C4:
  ; XREF IN: 0x118048B8(Code_Near_Jump)
  118048C4  A607                      MVK     .L1    0, A7
  118048C6  1203              ||      MVK     .S1    0, A6
  118048C8  6812A003                  MVKH    .S1    40240000h, A7
  118048CC  B0851802                  MPYSPDP .M1    A4, A7:A6, A5:A4
  118048D0  2AE1FA02                  MVK     .S2    0FFFFF5C2h, B5
  118048D4  2A7B1402                  MVK     .S2    28F6h, B4
  118048D8  6AF89F02                  MVKH    .S2    3FF00000h, B5
  118048DC  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118048E0  6AAE4702                  MVKH    .S2    8F5C0000h, B4
  118048E4  00400000                  NOP            3
  118048E8  02971002                  MPYDP   .M2X   B5:B4, B5:B4, B5:B4
  118048EC  00000100                  NOP            9
  118048F0  3A811402                  DPSP    .L2    B5:B4, B4
  118048F4  00400000                  NOP            3
  118048F8  76422802                  STW     .D1    B4, *A10(8)
  118048FC  6E308002                  LDW     .D2    *B14(0C0h), B5  ; XREF OUT: 0x1182D5C8:dword_1182D5C8
  11804900  6402A801                  LDW     .D1    *A10, A3
  11804904  00400000                  NOP            3
  11804908  3AA21002                  SUBSP   .L2    B5, B4, B4
  1180490C  00600000                  NOP            4
  11804910  A17E1000                  CMPLTSP .S1X   A3, B4, A0
  11804914  6E310002          ||      LDW     .D2    *B14(0C4h), B4  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804918  20A11CC0            [A0]  BNOP    .S1    loc_11804970, 5  ; XREF OUT: 0x11804970:loc_11804970
  1180491C  2A4CB002                  MVK     .S2    6098h, B5
  11804920  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816098:unk_11816098
  11804924  C512                      STB     .D2    B4, *B5
  11804926  ED32                      LDBU    .D2    *B5(1), B6
  11804928  00600000                  NOP            4
  1180492C  589F9B01                  AND     .L1X   -4, B6, A3
  11804930  B4229401                  STB     .D2    A3, *B5(1)
  11804934  2810B001                  MVK     .S1    6020h, A3
  11804938  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816020:unk_11816020
  1180493C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11804940  64020C02                  LDW     .D1    *A3, A4
  11804944  0A101302                  EXTU    .S2    B4, 24, 16, B4
  11804948  00400000                  NOP            3
  1180494C  C80F1102                  CLR     .S1    A4, 8, 15, A4
  11804950  00000000                  NOP
  11804954  FA9F1002                  OR      .L2X   B4, A4, B4
  11804958  76020C02                  STW     .D1    B4, *A3
  1180495C  10C1FF0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11804960  27C6                      MVK     .L2    6, B4
  11804962  0685                      MV      .L1    A10, A4
  11804964  62418201                  ADDKPC  .S2    loc_11804968, B3, 2  ; XREF OUT: 0x11804968:loc_11804968
loc_11804968:
  ; XREF IN: 0x11804964(Code_Near_Jump)
  11804968  6E310002                  LDW     .D2    *B14(0C4h), B4  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  1180496C  00200000                  NOP            2
loc_11804970:
  ; XREF IN: 0x11804918(Code_Near_Jump)
  11804970  28588201                  MVK     .S1    4B0h, A3
  11804974  74A2A801                  STW     .D1    A3, *A10(14h)
  11804978  5A201002                  ADD     .L2    1, B4, B4
  1180497C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11804980  7E310002                  STW     .D2    B4, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804984  2810B001                  MVK     .S1    6020h, A3
  11804988  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816020:unk_11816020
  1180498C  64020C02                  LDW     .D1    *A3, A4
  11804990  0A101302                  EXTU    .S2    B4, 24, 16, B4
  11804994  00400000                  NOP            3
  11804998  C80F1102                  CLR     .S1    A4, 8, 15, A4
  1180499C  00000000                  NOP
  118049A0  FA9F1002                  OR      .L2X   B4, A4, B4
  118049A4  76020C02                  STW     .D1    B4, *A3
  118049A8  20A1C402                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_118049AC:
  ; XREF IN: 0x118048B0(Code_Near_Jump)
  118049AC  A84CB001                  MVK     .S1    6099h, A3
  118049B0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816099:unk_11816099
  118049B4  14020C02                  LDBU    .D1    *A3, A4
  118049B8  D84F1002                  OR      .L1    2, A4, A4
  118049BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118049C0  58CF1302                  AND     .L1    -2, A4, A4
  118049C4  34020C02                  STB     .D1    A4, *A3
  118049C8  10B1FF0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  118049CC  D80F2802                  MV      .L1    A10, A4
  118049D0  62418601                  ADDKPC  .S2    loc_118049D8, B3, 2  ; XREF OUT: 0x118049D8:loc_118049D8
  118049D4  5AA31802                  MVK     .L2    6, B4
loc_118049D8:
  ; XREF IN: 0x118049D0(Code_Near_Jump)
  118049D8  20A15A01                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_118049DC:
  ; XREF IN: 0x118048A8(Code_Near_Jump), 0x1182DDAC(Data_Offset)
  118049DC  AA7F0003                  MVK     .S2    0FFh, B6
  118049E0  FAAA1800                  CMPLT   .L2    B5, B6, B0
  118049E4  20A1A230            [!B0] BNOP    .S1    loc_11804B24, 5  ; XREF OUT: 0x11804B24:loc_11804B24
  118049E8  10B42000                  B       .S1    sub_11814F80  ; XREF OUT: 0x11814F80:sub_11814F80
  118049EC  62618501                  ADDKPC  .S2    loc_118049F4, B3, 3  ; XREF OUT: 0x118049F4:loc_118049F4
  118049F0  D81F1002                  MV      .L1X   B4, A4
loc_118049F4:
  ; XREF IN: 0x118049EC(Code_Near_Jump)
  118049F4  A607                      MVK     .L1    0, A7
  118049F6  1203              ||      MVK     .S1    0, A6
  118049F8  6812A003                  MVKH    .S1    40240000h, A7
  118049FC  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11804A00  B0851802                  MPYSPDP .M1    A4, A7:A6, A5:A4
  11804A04  2AE1FA02                  MVK     .S2    0FFFFF5C2h, B5
  11804A08  2A7B1402                  MVK     .S2    28F6h, B4
  11804A0C  6AF89F02                  MVKH    .S2    3FF00000h, B5
  11804A10  6AAE4702                  MVKH    .S2    8F5C0000h, B4
  11804A14  00400000                  NOP            3
  11804A18  02971002                  MPYDP   .M2X   B5:B4, B5:B4, B5:B4
  11804A1C  00000100                  NOP            9
  11804A20  3A811402                  DPSP    .L2    B5:B4, B4
  11804A24  00400000                  NOP            3
  11804A28  76422802                  STW     .D1    B4, *A10(8)
  11804A2C  6E308002                  LDW     .D2    *B14(0C0h), B5  ; XREF OUT: 0x1182D5C8:dword_1182D5C8
  11804A30  00600000                  NOP            4
  11804A34  3AA21002                  SUBSP   .L2    B5, B4, B4
  11804A38  6402A801                  LDW     .D1    *A10, A3
  11804A3C  6E328002                  LDW     .D2    *B14(0C8h), B5  ; XREF OUT: 0x1182D5D0:dword_1182D5D0
  11804A40  00400000                  NOP            3
  11804A44  607E1000                  CMPGTSP .S1X   A3, B4, A0
  11804A48  20A14CC0            [A0]  BNOP    .S1    loc_11804AD8, 5  ; XREF OUT: 0x11804AD8:loc_11804AD8
  11804A4C  A707                      MVK     .L2    0, B7
  11804A4E  4FD3              ||      MV      .S2X   A6, B6
  11804A50  A0000C02          ||      SPDP    .S1    A3, A5:A4
  11804A54  8ABD9E03                  SET     .S2    B7, 21, 29, B7
  11804A58  A2001004                  SPDP    .S2    B4, B9:B8
  11804A5C  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11804A60  18931802                  ADDDP   .L1X   A5:A4, B7:B6, A5:A4
  11804A64  6E310003                  LDW     .D2    *B14(0C4h), B6  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804A68  00800000                  NOP            5
  11804A6C  A09A2000                  CMPLTDP .S1X   A5:A4, B9:B8, A0
  11804A70  00000000                  NOP
  11804A74  7E3200C3            [A0]  STW     .D2    B6, *B14(0C8h)  ; XREF OUT: 0x1182D5D0:dword_1182D5D0
  11804A78  3A920C02                  SUBSP   .L2X   B4, A3, B4
  11804A7C  D80F1802                  MV      .L1    A6, A4
  11804A80  58A38002                  MVK     .L1    0, A5
  11804A84  887D9602                  SET     .S1    A5, 19, 29, A5
  11804A88  A2001002                  SPDP    .S2    B4, B5:B4
  11804A8C  00200000                  NOP            2
  11804A90  609A1000                  CMPGTDP .S1X   A5:A4, B5:B4, A0
  11804A94  00000000                  NOP
  11804A98  5A0019C3            [A0]  ADD     .L2    8, B6, B6
  11804A9C  7E3100C3            [A0]  STW     .D2    B6, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804AA0  58A380D2            [!A0] MVK     .L1    0, A5
  11804AA4  680AA0D2            [!A0] MVKH    .S1    40140000h, A5
  11804AA8  00000000                  NOP
  11804AAC  A29A10D0            [!A0] CMPLTDP .S2X   B5:B4, A5:A4, B0
  11804AB0  6728                [A0]  MVK     .L2    1, B0
  11804AB2  4720                      MV      .L2    B0, B1
  11804AB4  52100033          ||[!B0] ADDK    .S2    32, B6
  11804AB8  7F310033            [!B0] STW     .D2    B6, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804ABC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11804AC0  DA1F98C0          ||[A0]  MV      .L2X   A6, B1
  11804AC4  52080043            [B1]  ADDK    .S2    16, B6
  11804AC8  7E310043            [B1]  STW     .D2    B6, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804ACC  CAA1                      BNOP    .S1    loc_11804ACE, 5  ; XREF OUT: 0x11804ACE:loc_11804ACE
loc_11804ACE:
  ; XREF IN: 0x11804ACC(Code_Near_Jump)
  11804ACE  0B87                      BNOP    .S2    loc_11804AF8, 4  ; XREF OUT: 0x11804AF8:loc_11804AF8
  11804AD0  28108E01          ||      MVK     .S1    1C20h, A3
  11804AD4  74A2A801                  STW     .D1    A3, *A10(14h)
loc_11804AD8:
  ; XREF IN: 0x11804A48(Code_Near_Jump)
  11804AD8  7E318002                  STW     .D2    B5, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804ADC  808000E1          .fphead n, l, W, BU, br, nosat, 0001000b
  11804AE0  108DFF0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11804AE4  62618301                  ADDKPC  .S2    loc_11804AEC, B3, 3  ; XREF OUT: 0x11804AEC:loc_11804AEC
  11804AE8  0685                      MV      .L1    A10, A4
  11804AEA  27A6              ||      MVK     .L2    5, B4
loc_11804AEC:
  ; XREF IN: 0x11804AE4(Code_Near_Jump)
  11804AEC  2840B801                  MVK     .S1    7080h, A3
  11804AF0  74A2A801                  STW     .D1    A3, *A10(14h)
  11804AF4  6E310003                  LDW     .D2    *B14(0C4h), B6  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
loc_11804AF8:
  ; XREF IN: 0x11804ACE(Code_Near_Jump)
  11804AF8  2810B001                  MVK     .S1    6020h, A3
  11804AFC  100090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11804B00  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816020:unk_11816020
  11804B04  64020C02                  LDW     .D1    *A3, A4
  11804B08  0A101B02                  EXTU    .S2    B6, 24, 16, B4
  11804B0C  00400000                  NOP            3
  11804B10  C80F1102                  CLR     .S1    A4, 8, 15, A4
  11804B14  00000000                  NOP
  11804B18  FA9F1002                  OR      .L2X   B4, A4, B4
  11804B1C  76020C02                  STW     .D1    B4, *A3
  11804B20  20A10402                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804B24:
  ; XREF IN: 0x118049E4(Code_Near_Jump)
  11804B24  A84CB001                  MVK     .S1    6099h, A3
  11804B28  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816099:unk_11816099
  11804B2C  14020C02                  LDBU    .D1    *A3, A4
  11804B30  D84F1002                  OR      .L1    2, A4, A4
  11804B34  58CF1302                  AND     .L1    -2, A4, A4
  11804B38  34020C02                  STB     .D1    A4, *A3
  11804B3C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11804B40  1081FF0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11804B44  D80F2802                  MV      .L1    A10, A4
  11804B48  62418401                  ADDKPC  .S2    loc_11804B50, B3, 2  ; XREF OUT: 0x11804B50:loc_11804B50
  11804B4C  5AA31802                  MVK     .L2    6, B4
loc_11804B50:
  ; XREF IN: 0x11804B48(Code_Near_Jump)
  11804B50  20A1FA00                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804B54:
  ; XREF IN: 0x118048A8(Code_Near_Jump), 0x1182DDA8(Data_Offset)
  11804B54  DAE81400                  CMPGT   .L2    7, B5, B0
  11804B58  20A19020            [B0]  BNOP    .S1    loc_11804D80, 5  ; XREF OUT: 0x11804D80:loc_11804D80
  11804B5C  28A0B002                  MVK     .S1    6140h, A5
  11804B60  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816140:unk_11816140
  11804B64  66021404                  LDW     .D1    *A5, B8
  11804B68  F196                      ADD     .L2X   4, A5, B7
  11804B6A  2766                      MVK     .L2    3, B4
  11804B6C  2607                      MVK     .L1    0, A6
  11804B6E  41EE                      ADD     .L2    -1, B4, B4
  11804B70  E74E                      SPLOOPD        0Eh
  11804B72  C727              ||      MV      .L2    B7, B9
  11804B74  A2039006          ||      MVC     .S2    B4, ILC
  11804B78  A637A402                  LDNDW   .D2    *B9++(8), B5:B4
  11804B7C  000380E3          .fphead n, l, W, BU, nobr, nosat, 0011100b
  11804B80  6E6C                      NOP            4
  11804B82  67AD                      SPMASK         25h ; '%'
  11804B84  4663              ||      MV      .L1    A6, A3
  11804B86  1222              ||      MVK     .S1    1, A4
  11804B88  43891C03          ||      ADD     .D2    B7, 4, B6
  11804B8C  630E1100          ||      CMPGTSP .S2    B8, B4, B0
  11804B90  5A009D03          ||      ADD     .L2    8, B7, B7
  11804B94  D90F9021            [B0]  MV      .L1    A4, A3
  11804B98  E6401C24          ||[B0]  LDW     .D2    *-B7(8), B8
  11804B9C  0E0070E0          .fphead p, l, W, BU, nobr, nosat, 0000011b
  11804BA0  630E1500                  CMPGTSP .S2    B8, B5, B0
  11804BA4  5A001903          ||      ADD     .L2    8, B6, B6
  11804BA8  59209021            [B0]  ADD     .L1    1, A4, A3
  11804BAC  E6401824          ||[B0]  LDW     .D2    *-B6(8), B8
  11804BB0  6E2C                      NOP            2
  11804BB2  6E0C                      NOP
  11804BB4  661C                      SPKERNEL        0,0
  11804BB6  4046              ||      ADD     .L1    2, A4, A4
  11804BB8  C6C1                      MV      .L1    A3, A6
  11804BBA  6E2C                      NOP            2
  11804BBC  000400EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  11804BC0  6E300002                  LDW     .D2    *B14(0C0h), B4  ; XREF OUT: 0x1182D5C8:dword_1182D5C8
  11804BC4  5AA38008                  MVK     .L2    0, B17
  11804BC8  6A12A008                  MVKH    .S2    40240000h, B17
  11804BCC  2704                      MVK     .L2    0, B0
  11804BCE  6E0C                      NOP
  11804BD0  3A822002                  SUBSP   .L2    B4, B8, B4
  11804BD4  00400000                  NOP            3
  11804BD8  A2001002                  SPDP    .S2    B4, B5:B4
  11804BDC  000008E1          .fphead n, h, W, BU, nobr, nosat, 0001000b
  11804BE0  00000000                  NOP
  11804BE4  A28A4000                  CMPLTDP .S2    B5:B4, B17:B16, B0
  11804BE8  00000000                  NOP
  11804BEC  20A15C20            [B0]  BNOP    .S1    loc_11804D50, 5  ; XREF OUT: 0x11804D50:loc_11804D50
  11804BF0  59A38004                  MVK     .L1    0, A9
  11804BF4  A1164004          ||      MV      .S1X   B16, A8
  11804BF8  A2002002          ||      SPDP    .S2    B8, B5:B4
  11804BFC  889DA604                  SET     .S1    A9, 20, 29, A9
  11804C00  00000000                  NOP
  11804C04  1A932002                  ADDDP   .L2X   B5:B4, A9:A8, B5:B4
  11804C08  00A00000                  NOP            6
  11804C0C  3A819402                  DPSP    .L2    B5:B4, B5
  11804C10  47D3                      MV      .L2X   A6, B6
  11804C12  C716                      MV      .L2X   A5, B8
  11804C14  42DC2002                  ADDAW   .D2    B8, B6, B4
  11804C18  E6029004                  LDW     .D2    *B4, B9
  11804C1C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11804C20  DA0A9808                  CMPLT   .L2    0, B6, B17
  11804C24  00400000                  NOP            3
  11804C28  622E1508                  CMPGTSP .S2    B9, B5, B16
  11804C2C  67F8                      XOR     .L2    B0, 1, B0
  11804C2E  0924                      AND     .L2    B1, B0, B0
  11804C30  21A12730            [!B0] BNOP    .S1    loc_11804C6E, 5  ; XREF OUT: 0x11804C6E:loc_11804C6E
  11804C34  58A30420          ||[B0]  MVK     .L1    1, A0
  11804C38  00E003C4            [A0]  SPLOOPW        9
  11804C3C  000008E1          .fphead n, h, W, BU, nobr, nosat, 0001000b
  11804C40  00800000                  NOP            5
  11804C44  E63090C3            [A0]  LDW     .D2    *--B4(4), B7
  11804C48  6E2C                      NOP            2
  11804C4A  672C                      SPMASK         1
  11804C4C  46B3              ||      MV      .L1X   B6, A5
  11804C4E  D0EE                      ADD     .L1    -1, A5, A5
  11804C50  A10614C2            [A0]  MV      .S1    A5, A4
  11804C54  D90A9401          ||      CMPLT   .L1    0, A5, A3
  11804C58  62EE1403          ||      CMPGTSP .S2    B7, B5, B6
  11804C5C  200080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11804C60  67FB                      XOR     .L2    B6, 1, B6
  11804C62  89D5                      AND     .L2X   B6, A3, B0
  11804C64  66C8                [!B0] MVK     .L1    0, A0
  11804C66  6E2C                      NOP            2
  11804C68  6E0C                      NOP
  11804C6A  661C                      SPKERNEL        0,0
  11804C6C  47D2                      MV      .L2X   A4, B6
loc_11804C6E:
  ; XREF IN: 0x11804C30(Code_Near_Jump)
  11804C6E  470B                      MV      .L2    B6, B16
  11804C70  DA1F1803                  MV      .L2X   A6, B6
  11804C74  632E1500                  CMPGTSP .S2    B9, B5, B0
  11804C78  42DC2002          ||      ADDAW   .D2    B8, B6, B4
  11804C7C  0000E0E1          .fphead n, l, W, BU, nobr, nosat, 0001111b
  11804C80  21A12020            [B0]  BNOP    .S1    loc_11804CC0, 5  ; XREF OUT: 0x11804CC0:loc_11804CC0
  11804C84  58A30430          ||[!B0] MVK     .L1    1, A0
  11804C88  00E003C4            [A0]  SPLOOPW        9
  11804C8C  00800000                  NOP            5
  11804C90  E63290C3            [A0]  LDW     .D2    *++B4(4), B7
  11804C94  6E2C                      NOP            2
  11804C96  672C                      SPMASK         1
  11804C98  46B3              ||      MV      .L1X   B6, A5
  11804C9A  D026                      ADD     .L1    1, A5, A5
  11804C9C  000800EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11804CA0  A10614C2            [A0]  MV      .S1    A5, A4
  11804CA4  D9E89401          ||      CMPGT   .L1    7, A5, A3
  11804CA8  62EE1403          ||      CMPGTSP .S2    B7, B5, B6
  11804CAC  67FB                      XOR     .L2    B6, 1, B6
  11804CAE  89D5                      AND     .L2X   B6, A3, B0
  11804CB0  66C8                [!B0] MVK     .L1    0, A0
  11804CB2  6E2C                      NOP            2
  11804CB4  6E0C                      NOP
  11804CB6  661C                      SPKERNEL        0,0
  11804CB8  DA1F1003                  MV      .L2X   A4, B6
  11804CBC  000000E7          .fphead n, l, W, BU, nobr, nosat, 0111000b
loc_11804CC0:
  ; XREF IN: 0x11804C80(Code_Near_Jump)
  11804CC0  7B009A02                  ADD     .L2    B16, B6, B5
  11804CC4  AA948003          ||      MVK     .S2    129h, B7
  11804CC8  A2291402                  SHRU    .S2    B5, 1, B4
  11804CCC  7AE01002                  ADD     .L2    B7, B4, B4
  11804CD0  7E330002                  STW     .D2    B4, *B14(0CCh)  ; XREF OUT: 0x1182D5D4:dword_1182D5D4
  11804CD4  7E2B0008                  STW     .D2    B16, *B14(0ACh)  ; XREF OUT: 0x1182D5B4:dword_1182D5B4
  11804CD8  7E2C0003                  STW     .D2    B6, *B14(0B0h)  ; XREF OUT: 0x1182D5B8:dword_1182D5B8
  11804CDC  7E2D0002                  STW     .D2    B4, *B14(0B4h)  ; XREF OUT: 0x1182D5BC:dword_1182D5BC
  11804CE0  4A229402                  EXT     .S2    B5, 1, 2, B5
  11804CE4  E6AAA002                  LDW     .D2    *B8[B5], B5
  11804CE8  00600000                  NOP            4
  11804CEC  7E2E8002                  STW     .D2    B5, *B14(0B8h)  ; XREF OUT: 0x1182D5C0:dword_1182D5C0
  11804CF0  2800B005                  MVK     .S1    6000h, A11
  11804CF4  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11816000:unk_11816000
  11804CF8  64E2AC01                  LDW     .D1    *A11(1Ch), A3
  11804CFC  0AD61202                  EXTU    .S2    B4, 22, 22, B4
  11804D00  40FD2C06                  ADDAW   .D1    A11, 7, A12
  11804D04  00200000                  NOP            2
  11804D08  C8098C01                  CLR     .S1    A3, 0, 9, A3
  11804D0C  00000000                  NOP
  11804D10  FA9F0C02                  OR      .L2X   B4, A3, B4
  11804D14  76023002                  STW     .D1    B4, *A12
  11804D18  1246FE1F                  CALLP   .S2    sub_11803F30, B3  ; XREF OUT: 0x11803F30:sub_11803F30
  11804D1C  2AB80B02                  MVK     .S2    1770h, B4
  11804D20  76A22802                  STW     .D1    B4, *A10(14h)
  11804D24  66022D02                  LDW     .D1    *A11(20h), B4
  11804D28  5880B001                  ADD     .L1    4, A12, A3
  11804D2C  00400000                  NOP            3
  11804D30  CA0F1102                  CLR     .S2    B4, 8, 15, B4
  11804D34  76020C02                  STW     .D1    B4, *A3
  11804D38  5AA30002                  MVK     .L2    0, B4
  11804D3C  7E2F0002                  STW     .D2    B4, *B14(0BCh)  ; XREF OUT: 0x1182D5C4:dword_1182D5C4
  11804D40  D81F9001                  MV      .L1X   B4, A3
  11804D44  7C318001                  STW     .D2    A3, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804D48  9BA0                      CALLP   .S2    sub_11804748, B3  ; XREF OUT: 0x11804748:sub_11804748
  11804D4A  0685              ||      MV      .L1    A10, A4
  11804D4C  2786              ||      MVK     .L2    4, B4
  11804D4E  0AFD                      BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804D50:
  ; XREF IN: 0x11804BEC(Code_Near_Jump)
  11804D50  A84CB001                  MVK     .S1    6099h, A3
  11804D54  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816099:unk_11816099
  11804D58  14020C02                  LDBU    .D1    *A3, A4
  11804D5C  308090E1          .fphead p, l, W, BU, br, nosat, 0001100b
  11804D60  D84F1002                  OR      .L1    2, A4, A4
  11804D64  58CF1302                  AND     .L1    -2, A4, A4
  11804D68  34020C02                  STB     .D1    A4, *A3
  11804D6C  103DFF0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11804D70  D80F2802                  MV      .L1    A10, A4
  11804D74  62418701                  ADDKPC  .S2    loc_11804D7C, B3, 2  ; XREF OUT: 0x11804D7C:loc_11804D7C
  11804D78  5AA31802                  MVK     .L2    6, B4
loc_11804D7C:
  ; XREF IN: 0x11804D74(Code_Near_Jump)
  11804D7C  20A17200                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804D80:
  ; XREF IN: 0x11804B58(Code_Near_Jump)
  11804D80  10402000                  B       .S1    sub_11814F80  ; XREF OUT: 0x11814F80:sub_11814F80
  11804D84  62618301                  ADDKPC  .S2    loc_11804D8C, B3, 3  ; XREF OUT: 0x11804D8C:loc_11804D8C
  11804D88  D81F1002                  MV      .L1X   B4, A4
loc_11804D8C:
  ; XREF IN: 0x11804D84(Code_Near_Jump)
  11804D8C  A607                      MVK     .L1    0, A7
  11804D8E  2607                      MVK     .L1    0, A6
  11804D90  6812A003          ||      MVKH    .S1    40240000h, A7
  11804D94  B0851802                  MPYSPDP .M1    A4, A7:A6, A5:A4
  11804D98  2AE1FA02                  MVK     .S2    0FFFFF5C2h, B5
  11804D9C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11804DA0  2A7B1402                  MVK     .S2    28F6h, B4
  11804DA4  6AF89F02                  MVKH    .S2    3FF00000h, B5
  11804DA8  6AAE4702                  MVKH    .S2    8F5C0000h, B4
  11804DAC  00400000                  NOP            3
  11804DB0  02971002                  MPYDP   .M2X   B5:B4, B5:B4, B5:B4
  11804DB4  00000100                  NOP            9
  11804DB8  3A819402                  DPSP    .L2    B5:B4, B5
  11804DBC  6E310002                  LDW     .D2    *B14(0C4h), B4  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804DC0  2AA03003                  MVK     .S2    6140h, B6
  11804DC4  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816140:unk_11816140
  11804DC8  6E2C                      NOP            2
  11804DCA  5595                      STW     .D2    B5, *B6[B4]
  11804DCC  5A201002                  ADD     .L2    1, B4, B4
  11804DD0  7E310002                  STW     .D2    B4, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804DD4  280EB001                  MVK     .S1    601Ch, A3
  11804DD8  E9C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181601C:unk_1181601C
  11804DDC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11804DE0  6C330002          ||      LDW     .D2    *B14(0CCh), A4  ; XREF OUT: 0x1182D5D4:dword_1182D5D4
  11804DE4  64028C02                  LDW     .D1    *A3, A5
  11804DE8  00400000                  NOP            3
  11804DEC  08D61202                  EXTU    .S1    A4, 22, 22, A4
  11804DF0  C8099402                  CLR     .S1    A5, 0, 9, A5
  11804DF4  F88F1402                  OR      .L1    A4, A5, A4
  11804DF8  74020C02                  STW     .D1    A4, *A3
  11804DFC  122AFE1F                  CALLP   .S2    sub_11803F30, B3  ; XREF OUT: 0x11803F30:sub_11803F30
  11804E00  6E330002                  LDW     .D2    *B14(0CCh), B4  ; XREF OUT: 0x1182D5D4:dword_1182D5D4
  11804E04  6E6C                      NOP            4
  11804E06  4126                      ADD     .L2    1, B4, B4
  11804E08  7E330002                  STW     .D2    B4, *B14(0CCh)  ; XREF OUT: 0x1182D5D4:dword_1182D5D4
  11804E0C  2AB00402                  MVK     .S2    960h, B4
  11804E10  76A22802                  STW     .D1    B4, *A10(14h)
  11804E14  21A19400                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
  11804E18  6E0C              ||      NOP
  11804E1A  6E0C              ||      NOP
  11804E1C  001040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
loc_11804E20:
  ; XREF IN: 0x118048A8(Code_Near_Jump), 0x1182DDA4(Data_Offset)
  11804E20  132C2010                  CALLP   .S2    sub_11814F80, B3  ; XREF OUT: 0x11814F80:sub_11814F80
  11804E24  4692              ||      MV      .L1X   B4, A4
  11804E26  A607                      MVK     .L1    0, A7
  11804E28  28000003          ||      MVK     .S1    0, A6
  11804E2C  6812A003                  MVKH    .S1    40240000h, A7
  11804E30  B0851802                  MPYSPDP .M1    A4, A7:A6, A5:A4
  11804E34  2AE1FA02                  MVK     .S2    0FFFFF5C2h, B5
  11804E38  2A7B1402                  MVK     .S2    28F6h, B4
  11804E3C  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11804E40  6AF89F02                  MVKH    .S2    3FF00000h, B5
  11804E44  6AAE4702                  MVKH    .S2    8F5C0000h, B4
  11804E48  00400000                  NOP            3
  11804E4C  02971002                  MPYDP   .M2X   B5:B4, B5:B4, B5:B4
  11804E50  00000100                  NOP            9
  11804E54  3A811402                  DPSP    .L2    B5:B4, B4
  11804E58  00400000                  NOP            3
  11804E5C  7E300002                  STW     .D2    B4, *B14(0C0h)  ; XREF OUT: 0x1182D5C8:dword_1182D5C8
  11804E60  A3001003                  SPDP    .S2    B4, B7:B6
  11804E64  4683              ||      MV      .L1    A6, A4
  11804E66  A606                      MVK     .L1    0, A5
  11804E68  E81CE002                  MVKH    .S1    0C0390000h, A5
  11804E6C  609A1800                  CMPGTDP .S1X   A5:A4, B7:B6, A0
  11804E70  6E0C                      NOP
  11804E72  AAD0                [A0]  BNOP    .S1    loc_11804EE4, 5  ; XREF OUT: 0x11804EE4:loc_11804EE4
  11804E74  76222802                  STW     .D1    B4, *A10(4)
  11804E78  7E290002                  STW     .D2    B4, *B14(0A4h)  ; XREF OUT: 0x1182D5AC:dword_1182D5AC
  11804E7C  008040E2          .fphead n, l, W, BU, br, nosat, 0010010b
  11804E80  2800B001                  MVK     .S1    6000h, A3
  11804E84  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  11804E88  C681                      MV      .L1    A3, A4
  11804E8A  3C00                      LDW     .D1    *A4, A3
  11804E8C  6E6C                      NOP            4
  11804E8E  A2C1                      SET     .S1    A3, 6, 6, A3
  11804E90  3400                      STW     .D1    A3, *A4
  11804E92  3CE0                      LDW     .D1    *A4(1Ch), A3
  11804E94  2A007E02                  MVK     .S2    0FFFFFC00h, B4
  11804E98  6ABF7F02                  MVKH    .S2    0FF7E0000h, B4
  11804E9C  000080E3          .fphead n, l, W, BU, nobr, nosat, 0011100b
  11804EA0  00200000                  NOP            2
  11804EA4  7B9F0C02                  AND     .L2X   B4, A3, B4
  11804EA8  40FD9001          ||      ADDAW   .D1    A4, 7, A3
  11804EAC  8A311202                  SET     .S2    B4, 17, 17, B4
  11804EB0  76020C02                  STW     .D1    B4, *A3
  11804EB4  1012FE0F                  B       .S1    sub_11803F30  ; XREF OUT: 0x11803F30:sub_11803F30
  11804EB8  62818701                  ADDKPC  .S2    loc_11804EBC, B3, 4  ; XREF OUT: 0x11804EBC:loc_11804EBC
loc_11804EBC:
  ; XREF IN: 0x11804EB8(Code_Near_Jump)
  11804EBC  AA940002                  MVK     .S2    129h, B4
  11804EC0  7E330002                  STW     .D2    B4, *B14(0CCh)  ; XREF OUT: 0x1182D5D4:dword_1182D5D4
  11804EC4  5AA30002                  MVK     .L2    0, B4
  11804EC8  7E310002                  STW     .D2    B4, *B14(0C4h)  ; XREF OUT: 0x1182D5CC:dword_1182D5CC
  11804ECC  1311FF1F                  CALLP   .S2    sub_11804748, B3  ; XREF OUT: 0x11804748:sub_11804748
  11804ED0  0685              ||      MV      .L1    A10, A4
  11804ED2  2766              ||      MVK     .L2    3, B4
  11804ED4  2AB00402                  MVK     .S2    960h, B4
  11804ED8  76A22802                  STW     .D1    B4, *A10(14h)
  11804EDC  000100E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11804EE0  20A12400                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804EE4:
  ; XREF IN: 0x11804E72(Code_Near_Jump)
  11804EE4  A84C3002                  MVK     .S1    6099h, A4
  11804EE8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816099:unk_11816099
  11804EEC  3C02                      LDBU    .D1    *A4, A3
  11804EEE  6E6C                      NOP            4
  11804EF0  D84F8C01                  OR      .L1    2, A3, A3
  11804EF4  58CF8F01                  AND     .L1    -2, A3, A3
  11804EF8  34029001                  STB     .D1    A3, *A4
  11804EFC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11804F00  1009FF0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11804F04  D80F2802                  MV      .L1    A10, A4
  11804F08  62418401                  ADDKPC  .S2    loc_11804F10, B3, 2  ; XREF OUT: 0x11804F10:loc_11804F10
  11804F0C  5AA31802                  MVK     .L2    6, B4
loc_11804F10:
  ; XREF IN: 0x11804F08(Code_Near_Jump)
  11804F10  0AA5                      BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804F12:
  ; XREF IN: 0x118048A8(Code_Near_Jump), 0x1182DDA0(Data_Offset)
  11804F12  9B84                      CALLP   .S2    sub_11804748, B3  ; XREF OUT: 0x11804748:sub_11804748
  11804F14  0685              ||      MV      .L1    A10, A4
  11804F16  2746              ||      MVK     .L2    2, B4
  11804F18  28709701                  MVK     .S1    2EE0h, A3
  11804F1C  008600E6          .fphead n, l, W, BU, br, nosat, 0110000b
  11804F20  74A2A801                  STW     .D1    A3, *A10(14h)
  11804F24  20A10400                  BNOP    .S1    loc_11804F28, 5  ; XREF OUT: 0x11804F28:loc_11804F28
loc_11804F28:
  ; XREF IN: 0x11804894(Code_Near_Jump), 0x118049A8(Code_Near_Jump), 0x118049D8(Code_Near_Jump), 0x11804B20(Code_Near_Jump), 0x11804B50(Code_Near_Jump), 0x11804D4E(Code_Near_Jump), 0x11804D7C(Code_Near_Jump), 0x11804E14(Code_Near_Jump), ... (+3)
  11804F28  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11804F2A  7766                      LDW     .D2    *++B15(8), A12
  11804F2C  F771                      LDW     .D2    *++B15(8), B3
  11804F2E  6E6C                      NOP            4
  11804F30  62A38C00                  BNOP    .S2    B3, 5
