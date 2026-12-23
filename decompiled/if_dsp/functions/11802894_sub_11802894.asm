; ============================================================================
; Function: sub_11802894
; Address:  0x11802894 - 0x118029EC (size=344 bytes, chunks=1)
; Callers (2):
;   <- 0x11803030 (sub_11802B88) [Code_Near_Call]
;   <- 0x1180BEA8 (sub_1180BE6C) [Code_Near_Call]
; Callees (2):
;   -> 0x11815F40 (sub_11815F40) [Code_Near_Call]
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Call]
; ============================================================================

sub_11802894:
  ; XREF IN: 0x11803030(Code_Near_Call), 0x1180BEA8(Code_Near_Call)
  11802894  F731                      STW     .D2    B3, *B15--(8)
  11802896  7785                      STDW    .D2    A11:A10, *B15--(8)
  11802898  4666                      MV      .L1    A4, A11
  1180289A  4E56              ||      MV      .S1X   B4, A10
  1180289C  0010E0EE          .fphead n, l, W, BU, nobr, nosat, 1110111b
  118028A0  4612                      MV      .L1X   B4, A0
  118028A2  BAE8                [!A0] BNOP    .S1    loc_118029E4, 5  ; XREF OUT: 0x118029E4:loc_118029E4
  118028A4  58A38401                  MVK     .L1    1, A3
  118028A8  3442AC01                  STB     .D1    A3, *A11(2)
  118028AC  C4421002                  LDH     .D2    *B4(4), A4
  118028B0  46C2AC02                  LDH     .D1    *A11(0Ch), B5
  118028B4  6E4C                      NOP            3
  118028B6  6262                      EXT     .S1    A4, 16, 16, A4
  118028B8  6E0C                      NOP
  118028BA  C791                      MV      .L2X   A3, B4
  118028BC  008020EC          .fphead n, l, W, BU, br, nosat, 1100001b
  118028C0  63C2                      EXT     .S2    B4, 16, 16, B4
  118028C2  A9CE                      CMPGT   .L2    B6, B5, B0
  118028C4  20A13630            [!B0] BNOP    .S1    loc_1180292C, 5  ; XREF OUT: 0x1180292C:loc_1180292C
  118028C8  4A109202                  EXT     .S2    B4, 16, 16, B5
  118028CC  56C22C02                  STH     .D1    B4, *A11(0Ch)
  118028D0  D81F9401                  MV      .L1X   B5, A3
  118028D4  44022C00                  LDH     .D1    *A11, A0
  118028D8  6E6C                      NOP            4
  118028DA  3AA7                [!A0] BNOP    .S1    loc_118028F8, 5  ; XREF OUT: 0x118028F8:loc_118028F8
  118028DC  008020E8          .fphead n, l, W, BU, br, nosat, 1000001b
  118028E0  10CC2600                  B       .S1    sub_11815F40  ; XREF OUT: 0x11815F40:sub_11815F40
  118028E4  64422C02                  LDW     .D1    *A11(8), A4
  118028E8  62618301                  ADDKPC  .S2    loc_118028EC, B3, 3  ; XREF OUT: 0x118028EC:loc_118028EC
loc_118028EC:
  ; XREF IN: 0x118028E8(Code_Near_Jump)
  118028EC  13CC2610                  CALLP   .S2    sub_11815F40, B3  ; XREF OUT: 0x11815F40:sub_11815F40
  118028F0  64222D02          ||      LDW     .D1    *A11(24h), A4
  118028F4  44C2AC01                  LDH     .D1    *A11(0Ch), A3
loc_118028F8:
  ; XREF IN: 0x118028DA(Code_Near_Jump)
  118028F8  10D42600                  B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  118028FC  62618901                  ADDKPC  .S2    loc_11802904, B3, 3  ; XREF OUT: 0x11802904:loc_11802904
  11802900  A04C0C02                  SHL     .S1    A3, 2, A4
loc_11802904:
  ; XREF IN: 0x118028FC(Code_Near_Jump)
  11802904  74422C02                  STW     .D1    A4, *A11(8)
  11802908  44C2AC01                  LDH     .D1    *A11(0Ch), A3
  1180290C  6E6C                      NOP            4
  1180290E  CA45                      SHL     .S1    A3, 2, A4
  11802910  12D02610          ||      CALLP   .S2    sub_11815F80, B3  ; XREF OUT: 0x11815F80:sub_11815F80
  11802914  74222D02                  STW     .D1    A4, *A11(24h)
  11802918  AB000004                  MVK     .S2    1, B8
  1180291C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11802920  0795              ||      MV      .L2X   A10, B4
  11802922  3D42                      LDH     .D2    *B4(4), A3
  11802924  0A62                      BNOP    .S1    loc_11802930, 3  ; XREF OUT: 0x11802930:loc_11802930
  11802926  C791                      MV      .L2X   A3, B4
  11802928  C681              ||      MV      .L1    A3, A4
  1180292A  6382                      EXT     .S2    B4, 16, 16, B4
loc_1180292C:
  ; XREF IN: 0x118028C4(Code_Near_Jump)
  1180292C  5AA30004                  MVK     .L2    0, B8
loc_11802930:
  ; XREF IN: 0x11802924(Code_Near_Jump)
  11802930  54022C02                  STH     .D1    A4, *A11
  11802934  DA0A1000                  CMPLT   .L2    0, B4, B0
  11802938  20A13630            [!B0] BNOP    .S1    loc_1180298C, 5  ; XREF OUT: 0x1180298C:loc_1180298C
  1180293C  0880E3E0          .fphead n, l, W, HU, br, nosat, 0000111b
  11802940  06A5                      MV      .L1    A10, A5
  11802942  CC00                      LDW     .D1    *A5, A4
  11802944  A605                      MVK     .L1    0, A3
  11802946  87D5                      MV      .L2X   A11, B6
  11802948  E6429802                  LDW     .D2    *B6(8), B5
  1180294C  00400010                  DINT
  11802950  4C64                      LDW     .D1    *A4[A3], A4
  11802952  2706                      MVK     .L2    0, B4
  11802954  6E4C                      NOP            3
  11802956  C584                      STW     .D2    A4, *B5[B4]
loc_11802958:
  ; XREF IN: 0x1180296C(Code_Near_Jump)
  11802958  FC52                      LDH     .D1    *A5(4), B7
  1180295A  6E0C                      NOP
  1180295C  000063EE          .fphead n, l, W, HU, nobr, nosat, 1110011b
  11802960  CC00                      LDW     .D1    *A5, A4
  11802962  6E2C                      NOP            2
  11802964  4126                      ADD     .L2    1, B4, B4
  11802966  E3A3              ||      EXT     .S2    B7, 16, 16, B7
  11802968  B025                      ADD     .L1    1, A3, A3
  1180296A  29AE              ||      CMPGT   .L2    B5, B4, B0
  1180296C  2181FC2F            [B0]  BNOP    .S1    loc_11802958, 4  ; XREF OUT: 0x11802958:loc_11802958
  11802970  656A1022          ||[B0]  LDW     .D1    *A4[A3], A4
  11802974  E6429802          ||      LDW     .D2    *B6(8), B5
  11802978  F48A1422            [B0]  STW     .D2    A4, *B5[B4]
  1180297C  1400E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  11802980  4677                      MV      .L1X   B6, A11
  11802982  C673                      MV      .L1X   B7, A3
  11802984  01600010          ||      RINT
  11802988  A0061405          ||      MV      .S1    A5, A10
loc_1180298C:
  ; XREF IN: 0x11802938(Code_Near_Jump)
  1180298C  5A2A2002                  CMPEQ   .L2    1, B8, B4
  11802990  D80A8C01                  CMPLT   .L1    0, A3, A3
  11802994  0876                      AND     .L1X   A3, B4, A0
  11802996  7AAB                [!A0] BNOP    .S1    loc_118029DA, 5  ; XREF OUT: 0x118029DA:loc_118029DA
  11802998  2607                      MVK     .L1    0, A6
  1180299A  87B5                      MV      .L2X   A11, B5
  1180299C  028020EC          .fphead n, l, W, BU, br, nosat, 1100001b
  118029A0  BD28                      LDW     .D2    *B5(24h), A3
  118029A2  06A5                      MV      .L1    A10, A5
  118029A4  D80F1802                  MV      .L1    A6, A4
  118029A8  00400010                  DINT
  118029AC  DA1F1802                  MV      .L2X   A6, B4
  118029B0  748A0C03                  STW     .D1    A6, *A3[A4]
  118029B4  EC52                      LDH     .D1    *A5(4), B6
  118029B6  BD28                      LDW     .D2    *B5(24h), A3
  118029B8  4126                      ADD     .L2    1, B4, B4
  118029BA  6E2C                      NOP            2
  118029BC  000023EC          .fphead n, l, W, HU, nobr, nosat, 1100001b
loc_118029C0:
  ; XREF IN: 0x118029C4(Code_Near_Jump)
  118029C0  4026                      ADD     .L1    1, A4, A4
  118029C2  29CE              ||      CMPGT   .L2    B6, B4, B0
  118029C4  11000020            [B0]  B       .S1    loc_118029C0  ; XREF OUT: 0x118029C0:loc_118029C0
  118029C8  748A0C23          ||[B0]  STW     .D1    A6, *A3[A4]
  118029CC  EC52                      LDH     .D1    *A5(4), B6
  118029CE  BD28                      LDW     .D2    *B5(24h), A3
  118029D0  6E2C                      NOP            2
  118029D2  4126                      ADD     .L2    1, B4, B4
  118029D4  01600010                  RINT
  118029D8  C676              ||      MV      .L1X   B5, A11
loc_118029DA:
  ; XREF IN: 0x11802996(Code_Near_Jump)
  118029DA  A605                      MVK     .L1    0, A3
  118029DC  010023EB          .fphead n, l, W, HU, nobr, nosat, 1011001b
  118029E0  7402AD01                  STW     .D1    A3, *A11(20h)
loc_118029E4:
  ; XREF IN: 0x118028A2(Code_Near_Jump)
  118029E4  77C5                      LDDW    .D2    *++B15(8), A11:A10
  118029E6  F771                      LDW     .D2    *++B15(8), B3
  118029E8  6E6C                      NOP            4
  118029EA  EFA1                      BNOP    .S2    B3, 5
