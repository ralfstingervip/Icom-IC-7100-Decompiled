; ============================================================================
; Function: sub_118004D8
; Address:  0x118004D8 - 0x11800638 (size=352 bytes, chunks=1)
; Callers (66):
;   <- 0x11800644 (sub_11800638) [Code_Near_Call]
;   <- 0x11800AD4 (sub_11800AAC) [Code_Near_Call]
;   <- 0x11800BE8 (sub_11800AEC) [Code_Near_Call]
;   <- 0x1180150C (sub_11801494) [Code_Near_Call]
;   <- 0x11801530 (sub_11801494) [Code_Near_Call]
;   <- 0x11801544 (sub_11801494) [Code_Near_Call]
;   <- 0x11801558 (sub_11801494) [Code_Near_Call]
;   <- 0x1180180C (sub_118016EC) [Code_Near_Call]
;   <- 0x11801830 (sub_118016EC) [Code_Near_Call]
;   <- 0x11801D6C (sub_11801B14) [Code_Near_Call]
;   <- 0x118021E0 (sub_11802094) [Code_Near_Call]
;   <- 0x11802204 (sub_11802094) [Code_Near_Call]
;   <- 0x11802460 (sub_118023CC) [Code_Near_Call]
;   <- 0x11802480 (sub_118023CC) [Code_Near_Call]
;   <- 0x1180272C (sub_11802590) [Code_Near_Call]
;   <- 0x11802744 (sub_11802590) [Code_Near_Call]
;   <- 0x11802754 (sub_11802590) [Code_Near_Call]
;   <- 0x1180276C (sub_11802590) [Code_Near_Call]
;   <- 0x11802AB0 (sub_118029EC) [Code_Near_Call]
;   <- 0x11802F4C (sub_11802B88) [Code_Near_Call]
;   <- 0x11802F74 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802F88 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802F9C (sub_11802B88) [Code_Near_Call]
;   <- 0x11802FB0 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802FC4 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802FD8 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802FEC (sub_11802B88) [Code_Near_Call]
;   <- 0x11803000 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803018 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803044 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803688 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803D38 (sub_11802B88) [Code_Near_Call]
;   <- 0x11804728 (sub_11803F30) [Code_Near_Call]
;   <- 0x11807EA4 (sub_11807338) [Code_Near_Call]
;   <- 0x11809298 (sub_11807F8C) [Code_Near_Call]
;   <- 0x118095E4 (sub_118094B4) [Code_Near_Call]
;   <- 0x11809608 (sub_118094B4) [Code_Near_Call]
;   <- 0x11809AF4 (sub_11809720) [Code_Near_Call]
;   <- 0x11809B18 (sub_11809720) [Code_Near_Call]
;   <- 0x11809B30 (sub_11809720) [Code_Near_Call]
;   <- 0x11809B44 (sub_11809720) [Code_Near_Call]
;   <- 0x11809B58 (sub_11809720) [Code_Near_Call]
;   <- 0x11809B6C (sub_11809720) [Code_Near_Call]
;   <- 0x11809B84 (sub_11809720) [Code_Near_Call]
;   <- 0x11809B90 (sub_11809720) [Code_Near_Call]
;   <- 0x11809BAC (sub_11809720) [Code_Near_Call]
;   <- 0x1180B640 (sub_1180B534) [Code_Near_Call]
;   <- 0x1180BE84 (sub_1180BE6C) [Code_Near_Call]
;   <- 0x1180C78C (sub_1180C6D8) [Code_Near_Call]
;   <- 0x1180CC88 (sub_1180CAB4) [Code_Near_Call]
;   ... (16 more callers)
; Callees (2):
;   -> 0x11815F40 (sub_11815F40) [Code_Near_Call]
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Call]
; ============================================================================

sub_118004D8:
  ; XREF IN: 0x11800644(Code_Near_Call), 0x11800AD4(Code_Near_Call), 0x11800BE8(Code_Near_Call), 0x1180150C(Code_Near_Call), 0x11801530(Code_Near_Call), 0x11801544(Code_Near_Call), 0x11801558(Code_Near_Call), 0x1180180C(Code_Near_Call), ... (+58)
  118004D8  F731                      STW     .D2    B3, *B15--(8)
  118004DA  7785                      STDW    .D2    A11:A10, *B15--(8)
  118004DC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118004E0  4646                      MV      .L1    A4, A10
  118004E2  4E76              ||      MV      .S1X   B4, A11
  118004E4  4612                      MV      .L1X   B4, A0
  118004E6  3AEA                [!A0] BNOP    .S1    loc_11800630, 5  ; XREF OUT: 0x11800630:loc_11800630
  118004E8  58A38001                  MVK     .L1    0, A3
  118004EC  3442A801                  STB     .D1    A3, *A10(2)
  118004F0  C4821002                  LDH     .D2    *B4(8), A4
  118004F4  46C22802                  LDH     .D1    *A10(0Ch), B4
  118004F8  6E4C                      NOP            3
  118004FA  4662                      MV      .L1    A4, A3
  118004FC  018060E8          .fphead n, l, W, BU, br, nosat, 1000011b
  11800500  E2A1                      EXT     .S1    A3, 16, 16, A3
  11800502  6E0C                      NOP
  11800504  FA9A1400                  CMPLT   .L2X   B4, A5, B0
  11800508  20A13330            [!B0] BNOP    .S1    loc_11800566, 5  ; XREF OUT: 0x11800566:loc_11800566
  1180050C  55C2A801                  STH     .D1    A3, *A10(0Ch)
  11800510  48108E01          ||      EXT     .S1    A3, 16, 16, A3
  11800514  44022800                  LDH     .D1    *A10, A0
  11800518  6E6C                      NOP            4
  1180051A  3AA7                [!A0] BNOP    .S1    loc_11800538, 5  ; XREF OUT: 0x11800538:loc_11800538
  1180051C  008020E8          .fphead n, l, W, BU, br, nosat, 1000001b
  11800520  10442B00                  B       .S1    sub_11815F40  ; XREF OUT: 0x11815F40:sub_11815F40
  11800524  64422802                  LDW     .D1    *A10(8), A4
  11800528  62618301                  ADDKPC  .S2    loc_1180052C, B3, 3  ; XREF OUT: 0x1180052C:loc_1180052C
loc_1180052C:
  ; XREF IN: 0x11800528(Code_Near_Jump)
  1180052C  13442B10                  CALLP   .S2    sub_11815F40, B3  ; XREF OUT: 0x11815F40:sub_11815F40
  11800530  64222902          ||      LDW     .D1    *A10(24h), A4
  11800534  44C2A801                  LDH     .D1    *A10(0Ch), A3
loc_11800538:
  ; XREF IN: 0x1180051A(Code_Near_Jump)
  11800538  104C2B00                  B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  1180053C  62618901                  ADDKPC  .S2    loc_11800544, B3, 3  ; XREF OUT: 0x11800544:loc_11800544
  11800540  A08C0C02                  SHL     .S1    A3, 4, A4
loc_11800544:
  ; XREF IN: 0x1180053C(Code_Near_Jump)
  11800544  74422802                  STW     .D1    A4, *A10(8)
  11800548  44C2A801                  LDH     .D1    *A10(0Ch), A3
  1180054C  6E6C                      NOP            4
  1180054E  CA65                      SHL     .S1    A3, 3, A4
  11800550  12482B10          ||      CALLP   .S2    sub_11815F80, B3  ; XREF OUT: 0x11815F80:sub_11815F80
  11800554  74222902                  STW     .D1    A4, *A10(24h)
  11800558  8795                      MV      .L2X   A11, B4
  1180055A  9320              ||      MVK     .S2    1, B1
  1180055C  801000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11800560  0A81                      BNOP    .S1    loc_11800568, 4  ; XREF OUT: 0x11800568:loc_11800568
  11800562  4D82              ||      LDH     .D2    *B4(8), A4
  11800564  4662                      MV      .L1    A4, A3
loc_11800566:
  ; XREF IN: 0x11800508(Code_Near_Jump)
  11800566  A704                      MVK     .L2    0, B1
loc_11800568:
  ; XREF IN: 0x11800560(Code_Near_Jump)
  11800568  54022802                  STH     .D1    A4, *A10
  1180056C  8795                      MV      .L2X   A11, B4
  1180056E  4D30                      LDW     .D2    *B4(4), B4
  11800570  00600000                  NOP            4
  11800574  76222802                  STW     .D1    B4, *A10(4)
  11800578  A611                      CMPLT   .L1    0, A3, A0
  1180057A  3AAD                [!A0] BNOP    .S1    loc_118005C8, 5  ; XREF OUT: 0x118005C8:loc_118005C8
  1180057C  018063E9          .fphead n, l, W, HU, br, nosat, 1001011b
  11800580  86A5                      MV      .L1    A11, A5
  11800582  CC00                      LDW     .D1    *A5, A4
  11800584  07D5                      MV      .L2X   A10, B6
  11800586  A605                      MVK     .L1    0, A3
  11800588  E6429802                  LDW     .D2    *B6(8), B5
  1180058C  00400010                  DINT
  11800590  4C64                      LDW     .D1    *A4[A3], A4
  11800592  2706                      MVK     .L2    0, B4
  11800594  6E4C                      NOP            3
  11800596  C584                      STW     .D2    A4, *B5[B4]
loc_11800598:
  ; XREF IN: 0x118005AC(Code_Near_Jump)
  11800598  DC92                      LDH     .D1    *A5(8), B5
  1180059A  6E0C                      NOP
  1180059C  000063EE          .fphead n, l, W, HU, nobr, nosat, 1110011b
  118005A0  CC00                      LDW     .D1    *A5, A4
  118005A2  6E2C                      NOP            2
  118005A4  4126                      ADD     .L2    1, B4, B4
  118005A6  8346              ||      SHL     .S2    B5, 2, B5
  118005A8  B025                      ADD     .L1    1, A3, A3
  118005AA  29AE              ||      CMPGT   .L2    B5, B4, B0
  118005AC  2181FC2F            [B0]  BNOP    .S1    loc_11800598, 4  ; XREF OUT: 0x11800598:loc_11800598
  118005B0  656A1022          ||[B0]  LDW     .D1    *A4[A3], A4
  118005B4  E6429802          ||      LDW     .D2    *B6(8), B5
  118005B8  F48A1422            [B0]  STW     .D2    A4, *B5[B4]
  118005BC  1400E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  118005C0  01600010                  RINT
  118005C4  D81F1805          ||      MV      .L1X   B6, A10
loc_118005C8:
  ; XREF IN: 0x1180057A(Code_Near_Jump)
  118005C8  20A13550            [!B1] BNOP    .S1    loc_1180062A, 5  ; XREF OUT: 0x1180062A:loc_1180062A
  118005CC  4402A801                  LDH     .D1    *A10, A3
  118005D0  6E6C                      NOP            4
  118005D2  A611                      CMPLT   .L1    0, A3, A0
  118005D4  20A135D0            [!A0] BNOP    .S1    loc_1180062A, 5  ; XREF OUT: 0x1180062A:loc_1180062A
  118005D8  2706                      MVK     .L2    0, B4
  118005DA  0665                      MV      .L1    A10, A3
  118005DC  000000EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  118005E0  66220D03                  LDW     .D1    *A3(24h), B6
  118005E4  DA0F9002                  MV      .L2    B4, B5
  118005E8  00400010                  DINT
  118005EC  6E2C                      NOP            2
  118005EE  45B5                      STW     .D2    B4, *B6[B5]
  118005F0  44020C02                  LDH     .D1    *A3, A4
  118005F4  00000000                  NOP
  118005F8  66228D02                  LDW     .D1    *A3(24h), B5
  118005FC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11800600  6E0C                      NOP
  11800602  E126                      ADD     .L2    1, B5, B6
loc_11800604:
  ; XREF IN: 0x11800608(Code_Near_Jump)
  11800604  4082                      ADD     .L1    A4, A4, A4
  11800606  289F                      CMPGT   .L1X   A4, B6, A0
  11800608  930000C0            [A0]  B       .S2    loc_11800604  ; XREF OUT: 0x11800604:loc_11800604
  1180060C  F6CA14C2          ||[A0]  STW     .D2    B4, *B5[B6]
  11800610  44020C02                  LDH     .D1    *A3, A4
  11800614  00000000                  NOP
  11800618  66228D02                  LDW     .D1    *A3(24h), B5
  1180061C  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11800620  6E0C                      NOP
  11800622  6127                      ADD     .L2    1, B6, B6
  11800624  01600010                  RINT
  11800628  C645              ||      MV      .L1    A3, A10
loc_1180062A:
  ; XREF IN: 0x118005C8(Code_Near_Jump), 0x118005D4(Code_Near_Jump)
  1180062A  A605                      MVK     .L1    0, A3
  1180062C  7402A901                  STW     .D1    A3, *A10(20h)
loc_11800630:
  ; XREF IN: 0x118004E6(Code_Near_Jump)
  11800630  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11800632  F771                      LDW     .D2    *++B15(8), B3
  11800634  6E6C                      NOP            4
  11800636  EFA1                      BNOP    .S2    B3, 5
