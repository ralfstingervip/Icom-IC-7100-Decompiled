; ============================================================================
; Function: sub_11810788
; Address:  0x11810788 - 0x11810924 (size=412 bytes, chunks=1)
; Callers (5):
;   <- 0x1180F640 (sub_1180F498) [Code_Near_Jump]
;   <- 0x11810734 (sub_1180F498) [Code_Near_Jump]
;   <- 0x11810740 (sub_1180F498) [Code_Near_Jump]
;   <- 0x11810756 (sub_1180F498) [Code_Near_Jump]
;   <- 0x11810786 (sub_1180F498) [Code_Near_Jump]
; Callees (1):
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_11810788:
  11810788  EC348001                  LDW     .D2    *B15(0D0h), A3
  1181078C  2A6E0102                  MVK     .S2    2DCh, B4
  11810790  6E4C                      NOP            3
  11810792  F191                      ADD     .L2X   B4, A3, B7
  11810794  6E0C              ||      NOP
  11810796  6E0C              ||      NOP
  11810798  6E0C              ||      NOP
  1181079A  6E0C              ||      NOP
  1181079C  009E40EE          .fphead n, l, W, BU, br, nosat, 1110010b
loc_118107A0:
  ; XREF IN: 0x11810756(Code_Near_Jump)
  118107A0  2984B101                  MVK     .S1    6308h, A3
  118107A4  FD2A8018          ||      ADDAW   .D1X   B15, 2Ah, A17 ; '*'
  118107A8  5AA39000          ||      MVK     .L2    4, B1
  118107AC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816308:unk_11816308
  118107B0  D80F0C09                  MV      .L1    A3, A18
loc_118107B4:
  ; XREF IN: 0x118107D8(Code_Near_Jump)
  118107B4  E6021C02                  LDW     .D2    *B7, B4
  118107B8  9011E00F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118107BC  62618901                  ADDKPC  .S2    loc_118107C4, B3, 3  ; XREF OUT: 0x118107C4:loc_118107C4
  118107C0  D80F4802                  MV      .L1    A18, A4
loc_118107C4:
  ; XREF IN: 0x118107BC(Code_Near_Jump)
  118107C4  74524402                  STW     .D1    A4, *++A17(8)
  118107C8  CD1D                      LDW     .D2    *B7++(4), B4
  118107CA  0689                      MV      .L1    A18, A4
  118107CC  920DE01F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  118107D0  74224402                  STW     .D1    A4, *A17(4)
  118107D4  5AE08700                  SUB     .L2    B1, 1, B1
  118107D8  90FEFF4F            [B1]  B       .S1    loc_118107B4  ; XREF OUT: 0x118107B4:loc_118107B4
  118107DC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118107E0  20812550            [!B1] BNOP    .S1    loc_11810874, 4  ; XREF OUT: 0x11810874:loc_11810874
  118107E4  ED348001                  LDW     .D2    *B15(0D0h), A3
  118107E8  2AB00002          ||      MVK     .S2    160h, B4
loc_118107EC:
  ; XREF IN: 0x11810740(Code_Near_Jump)
  118107EC  2884B101                  MVK     .S1    6308h, A3
  118107F0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816308:unk_11816308
  118107F4  D90F8C09                  MV      .L1    A3, A19
  118107F8  EC348001          ||      LDW     .D2    *B15(0D0h), A3
  118107FC  FC2C0019                  ADDAW   .D1X   B15, 2Ch, A18 ; ','
  11810800  5AA3A000                  MVK     .L2    8, B1
  11810804  28768108                  MVK     .S1    2ECh, A17
  11810808  00000000                  NOP
  1181080C  78208E01                  ADD     .L1    A17, A3, A3
  11810810  64028C01                  LDW     .D1    *A3, A3
loc_11810814:
  ; XREF IN: 0x11810830(Code_Near_Jump)
  11810814  9005E00F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11810818  62618901                  ADDKPC  .S2    loc_11810824, B3, 3  ; XREF OUT: 0x11810824:loc_11810824
  1181081C  D90F4C02                  MV      .L1    A19, A4
  11810820  DA1F0C02          ||      MV      .L2X   A3, B4
loc_11810824:
  ; XREF IN: 0x11810818(Code_Near_Jump)
  11810824  74364802                  STW     .D1    A4, *A18++(4)
  11810828  ED348001                  LDW     .D2    *B15(0D0h), A3
  1181082C  5AE08700          ||      SUB     .L2    B1, 1, B1
  11810830  90FEFF4F            [B1]  B       .S1    loc_11810814  ; XREF OUT: 0x11810814:loc_11810814
  11810834  20411550            [!B1] BNOP    .S1    loc_11810874, 2  ; XREF OUT: 0x11810874:loc_11810874
  11810838  78208E01                  ADD     .L1    A17, A3, A3
  1181083C  64028C41            [B1]  LDW     .D1    *A3, A3
  11810840  ED348001                  LDW     .D2    *B15(0D0h), A3
  11810844  2AB00002          ||      MVK     .S2    160h, B4
loc_11810848:
  ; XREF IN: 0x11810734(Code_Near_Jump)
  11810848  2746                      MVK     .L2    2, B4
  1181084A  E70C                      SPLOOPD        2
  1181084C  FD248011          ||      ADDAW   .D1X   B15, 24h, A3 ; '$'
  11810850  A2039006          ||      MVC     .S2    B4, ILC
  11810854  64370C02                  LDDW    .D1    *A3++(8), A5:A4
  11810858  6E6C                      NOP            4
  1181085A  66AC                      SPMASK         20h ; ' '
  1181085C  202080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11810860  FF2C0013          ||      ADDAW   .D2    B15, 2Ch, B6 ; ','
  11810864  C7B2              ||      MV      .L2X   A5, B5
  11810866  4792                      MV      .L2X   A4, B4
  11810868  679C                      SPKERNEL        3,0
  1181086A  451D              ||      STDW    .D2    B5:B4, *B6++(8)
loc_1181086C:
  ; XREF IN: 0x11810786(Code_Near_Jump)
  1181086C  ED348001                  LDW     .D2    *B15(0D0h), A3
  11810870  2AB00002          ||      MVK     .S2    160h, B4
loc_11810874:
  ; XREF IN: 0x118107E0(Code_Near_Jump), 0x11810834(Code_Near_Jump)
  11810874  00600000                  NOP            4
  11810878  7A908C04                  ADD     .L2X   B4, A3, B9
  1181087C  1000C4E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000110b
  11810880  FD2C0014                  ADDAW   .D1X   B15, 2Ch, A8 ; ','
  11810884  27C7              ||      MVK     .L2    6, B6
  11810886  670D                      SPLOOPD        3
  11810888  6FDB              ||      MVC     .S2    B6, ILC
  1181088A  E62C                      SPMASK         2
  1181088C  65362003          ||      LDW     .D1    *A8++(4), A6
  11810890  07F4              ||      MV      .L2X   A8, B7
  11810892  6E4C                      NOP            3
  11810894  01003300                  SPMASK         S1,S2
  11810898  A93BDF01          ||      MVK     .S1    0FFFFBE77h, A3
  1181089C  2800C0E2          .fphead n, l, W, BU, nobr, nosat, 0010110b
  118108A0  AA3BDF02          ||      MVK     .S2    0FFFFBE77h, B5
  118108A4  662F                      SPMASK         0Ch
  118108A6  47D3              ||      MV      .L2X   A6, B6
  118108A8  E9BFDF01          ||      MVKH    .S1    0BF7F0000h, A3
  118108AC  EABF9F02          ||      MVKH    .S2    3F7F0000h, B5
  118108B0  62CE9400                  CMPGTSP .S2    B6, B5, B1
  118108B4  672E                      SPMASK         9
  118108B6  CF91              ||      MV      .S2X   A3, B4
  118108B8  A1069852          ||[!B1] MV      .S1    A6, A5
  118108BC  0C0C40E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  118108C0  DB0F1443          ||[B1]  MV      .L2    B5, B6
  118108C4  D81F1402          ||      MV      .L1X   B5, A4
  118108C8  A3CE1000                  CMPLTSP .S2    B6, B4, B0
  118108CC  D80F9042          ||[B1]  MV      .L1    A4, A5
  118108D0  DA1F0C24            [B0]  MV      .L2X   A3, B8
  118108D4  A3161434            [!B0] MV      .S2X   A5, B8
  118108D8  F0081438          ||[!B0] MV      .D1    A5, A16
  118108DC  01004300                  SPMASK         D1
  118108E0  F108A804          ||      MV      .D1    A10, A9
  118108E4  A0060C28          ||[B0]  MV      .S1    A3, A16
  118108E8  F7361C04                  STW     .D2    B8, *B7++(4)
  118108EC  002EC103          ||      MPYSP   .M1    A9, A16, A7
  118108F0  00400000                  NOP            3
  118108F4  78019C03                  SPTRUNC .L1    A7, A7
  118108F8  6E2C                      NOP            2
  118108FA  6E0C                      NOP
  118108FC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11810900  01400306                  SPKERNEL        6,0
  11810904  F436A403          ||      STW     .D2    A7, *B9++(4)
loc_11810908:
  ; XREF IN: 0x1180F640(Code_Near_Jump)
  11810908  526C8007                  ADDK    .S2    216, B15
  1181090C  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1181090E  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11810910  7767                      LDW     .D2    *++B15(8), A14
  11810912  F771                      LDW     .D2    *++B15(8), B3
  11810914  6E0C                      NOP
  11810916  77D5                      LDDW    .D2    *++B15(8), B11:B10
  11810918  77D6                      LDDW    .D2    *++B15(8), B13:B12
  1181091A  F767                      LDW     .D2    *++B15(8), A15
  1181091C  000000EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  11810920  62A38C00                  BNOP    .S2    B3, 5
