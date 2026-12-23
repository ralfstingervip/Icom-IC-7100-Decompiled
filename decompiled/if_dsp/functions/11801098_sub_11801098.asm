; ============================================================================
; Function: sub_11801098
; Address:  0x11801098 - 0x118011E4 (size=332 bytes, chunks=1)
; Callers (3):
;   <- 0x118013B8 (sub_118011E4) [Code_Near_Call]
;   <- 0x1180F0C8 (sub_1180EE70) [Code_Near_Call]
;   <- 0x1180F110 (sub_1180EE70) [Code_Near_Call]
; Callees (1):
;   -> 0x11815274 (sub_11815274) [Code_Near_Call]
; ============================================================================

sub_11801098:
  ; XREF IN: 0x118013B8(Code_Near_Call), 0x1180F0C8(Code_Near_Call), 0x1180F110(Code_Near_Call)
  11801098  F654BC01                  STW     .D2    B3, *B15--(8)
  1180109C  000000E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  118010A0  F4223C05                  STW     .D2    A10, *B15(4)
  118010A4  D80F1005                  MV      .L1    A4, A10
  118010A8  64422802                  LDW     .D1    *A10(8), A4
  118010AC  6462A801                  LDW     .D1    *A10(0Ch), A3
  118010B0  00600000                  NOP            4
  118010B4  18828C01                  ADDSP   .L1    A4, A3, A3
  118010B8  00400000                  NOP            3
  118010BC  7462A801                  STW     .D1    A3, *A10(0Ch)
  118010C0  58A30002                  MVK     .L1    0, A4
  118010C4  606E1000                  CMPGTSP .S1    A3, A4, A0
  118010C8  64A2A8D2            [!A0] LDW     .D1    *A10(14h), A5
  118010CC  AA6666C2            [A0]  MVK     .S2    0FFFFCCCDh, B4
  118010D0  6AE61EC2            [A0]  MVKH    .S2    3DCC0000h, B4
  118010D4  76A228C2            [A0]  STW     .D1    B4, *A10(14h)
  118010D8  D81F90C2            [A0]  MV      .L1X   B4, A5
  118010DC  A0AE9000                  CMPLTSP .S1    A5, A4, A1
  118010E0  6482A891            [!A1] LDW     .D1    *A10(10h), A3
  118010E4  6482A881            [A1]  LDW     .D1    *A10(10h), A3
  118010E8  28333383            [A1]  MVK     .S1    6666h, A6
  118010EC  68B35F83            [A1]  MVKH    .S1    0BF660000h, A6
  118010F0  00200000                  NOP            2
  118010F4  606E1880            [A1]  CMPGTSP .S1    A3, A6, A0
  118010F8  58A30490            [!A1] MVK     .L1    1, A0
  118010FC  5AA300D2            [!A0] MVK     .L2    0, B4
  11801100  6AC05FD2            [!A0] MVKH    .S2    0BF800000h, B4
  11801104  768228D2            [!A0] STW     .D1    B4, *A10(10h)
  11801108  75A228D2            [!A0] STW     .D1    A4, *A10(14h)
  1180110C  D80F90D2          ||[!A0] MV      .L1    A4, A5
  11801110  D81F90D1            [!A0] MV      .L1X   B4, A3
  11801114  D80F1090            [!A1] MV      .L1    A4, A0
  11801118  18A28CC1            [A0]  ADDSP   .L1    A5, A3, A3
  1180111C  00400000                  NOP            3
  11801120  7482A8C1            [A0]  STW     .D1    A3, *A10(10h)
  11801124  60AE1000                  CMPGTSP .S1    A5, A4, A0
  11801128  18A28CC1            [A0]  ADDSP   .L1    A5, A3, A3
  1180112C  E668                [!A0] MVK     .L1    1, A1
  1180112E  6E2C                      NOP            2
  11801130  606E90C0            [A0]  CMPGTSP .S1    A3, A4, A1
  11801134  7482A891            [!A1] STW     .D1    A3, *A10(10h)
  11801138  D80F90D0            [!A0] MV      .L1    A4, A1
  1180113C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11801140  74822882            [A1]  STW     .D1    A4, *A10(10h)
  11801144  74A22882            [A1]  STW     .D1    A4, *A10(14h)
  11801148  D80F9081            [A1]  MV      .L1    A4, A3
  1180114C  A06E1000                  CMPLTSP .S1    A3, A4, A0
  11801150  748228D2            [!A0] STW     .D1    A4, *A10(10h)
  11801154  74A228D2            [!A0] STW     .D1    A4, *A10(14h)
  11801158  742228D2            [!A0] STW     .D1    A4, *A10(4)
  1180115C  740228D2            [!A0] STW     .D1    A4, *A10
  11801160  20A13CD0            [!A0] BNOP    .S1    loc_118011D8, 5  ; XREF OUT: 0x118011D8:loc_118011D8
  11801164  64022802                  LDW     .D1    *A10, A4
  11801168  6422A801                  LDW     .D1    *A10(4), A3
  1180116C  00600000                  NOP            4
  11801170  18828C01                  ADDSP   .L1    A4, A3, A3
  11801174  A606                      MVK     .L1    0, A5
  11801176  1202              ||      MVK     .S1    0, A4
  11801178  881D9702                  SET     .S1    A5, 24, 29, A5
  1180117C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11801180  88FD1202                  SET     .S1    A4, 23, 29, A4
  11801184  A06E1400                  CMPLTSP .S1    A3, A5, A0
  11801188  386290D1            [!A0] SUBSP   .L1    A3, A4, A3
  1180118C  00400000                  NOP            3
  11801190  7422A8D1            [!A0] STW     .D1    A3, *A10(4)
  11801194  670A                [A0]  MVK     .L2    0, B4
  11801196  6F68              ||[!A0] MVK     .S2    1, B0
  11801198  6A805FC2            [A0]  MVKH    .S2    0BF000000h, B4
  1180119C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118011A0  629E0CC0            [A0]  CMPGTSP .S2X   B4, A3, B0
  118011A4  7522A831            [!B0] STW     .D1    A3, *A10(4)
  118011A8  6748              ||[!A0] MVK     .L2    0, B0
  118011AA  8A82                      BNOP    .S1    loc_118011B4, 4  ; XREF OUT: 0x118011B4:loc_118011B4
  118011AC  18828C21          ||[B0]  ADDSP   .L1    A4, A3, A3
  118011B0  7422A821            [B0]  STW     .D1    A3, *A10(4)
loc_118011B4:
  ; XREF IN: 0x118011AA(Code_Near_Jump)
  118011B4  A9ED0702                  MVK     .S1    0FDBh, A4
  118011B8  921A2800          ||      B       .S2    sub_11815274  ; XREF OUT: 0x11815274:sub_11815274
  118011BC  208080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  118011C0  E8642002                  MVKH    .S1    40C90000h, A4
  118011C4  008E0C02                  MPYSP   .M1    A4, A3, A4
  118011C8  62418301                  ADDKPC  .S2    loc_118011CC, B3, 2  ; XREF OUT: 0x118011CC:loc_118011CC
loc_118011CC:
  ; XREF IN: 0x118011C8(Code_Near_Jump)
  118011CC  6482A801                  LDW     .D1    *A10(10h), A3
  118011D0  00600000                  NOP            4
  118011D4  008E0C02                  MPYSP   .M1    A4, A3, A4
loc_118011D8:
  ; XREF IN: 0x11801160(Code_Near_Jump)
  118011D8  E4223C05                  LDW     .D2    *B15(4), A10
  118011DC  E652BC01                  LDW     .D2    *++B15(8), B3
  118011E0  6E6C                      NOP            4
  118011E2  EFA1                      BNOP    .S2    B3, 5
