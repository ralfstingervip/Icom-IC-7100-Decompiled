; ============================================================================
; Function: sub_11813FCC
; Address:  0x11813FCC - 0x118140C4 (size=248 bytes, chunks=1)
; Callees (2):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
;   -> 0x11813CD4 (sub_11813CD4) [Code_Near_Call]
; ============================================================================

sub_11813FCC:
  11813FCC  F6D4BC01                  STW     .D2    B3, *B15--(18h)
  11813FD0  45DC                      STW     .D2    A8, *-B15(8)
  11813FD2  45AC                      STW     .D2    A8, *-B15(4)
  11813FD4  4DBC                      LDW     .D2    *-B15(4), A8
  11813FD6  C5BC                      STW     .D2    A8, *-B15(14h)
  11813FD8  4DDC                      LDW     .D2    *-B15(8), A8
  11813FDA  45FC                      STW     .D2    A8, *-B15(0Ch)
  11813FDC  000010EE          .fphead p, l, W, BU, nobr, nosat, 1110000b
  11813FE0  DA0A1000                  CMPLT   .L2    0, B4, B0
  11813FE4  20A16C30            [!B0] BNOP    .S1    loc_118140B8, 5  ; XREF OUT: 0x118140B8:loc_118140B8
loc_11813FE8:
  ; XREF IN: 0x118140B4(Code_Near_Jump)
  11813FE8  F6823C02                  STW     .D2    B4, *B15(10h)
  11813FEC  2A008802                  MVK     .S2    1000h, B5
  11813FF0  FA881400                  CMPGT   .L2    B4, B5, B0
  11813FF4  20A11030            [!B0] BNOP    .S1    loc_11814000, 5  ; XREF OUT: 0x11814000:loc_11814000
  11813FF8  C782                      MV      .L2    B5, B4
  11813FFA  C59C                      STW     .D2    A8, *-B15(10h)
  11813FFC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
loc_11814000:
  ; XREF IN: 0x11813FF4(Code_Near_Jump)
  11814000  E6A2BC02                  LDW     .D2    *B15(14h), B5
  11814004  2A00880F                  MVK     .S2    1000h, B31
  11814008  6E4C                      NOP            3
  1181400A  E182                      ADD     .L2    B4, B5, B6
  1181400C  A2061402          ||      MV      .S2    B5, B4
  11814010  7BEF9302                  AND     .L2    B31, B4, B5
  11814014  CA0B1802          ||      CLR     .S2    B6, 0, 11, B4
  11814018  7AAA1000                  CMPEQ   .L2    B5, B4, B0
  1181401C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11814020  20A11020            [B0]  BNOP    .S1    loc_11814040, 5  ; XREF OUT: 0x11814040:loc_11814040
  11814024  ED9C                      LDW     .D2    *-B15(10h), A10
  11814026  DDBC                      LDW     .D2    *-B15(14h), A9
  11814028  FD9C                      LDW     .D2    *-B15(10h), A11
  1181402A  6E4C                      NOP            3
  1181402C  C1C2                      ADD     .L2    B6, B5, B4
  1181402E  DBC2              ||      ADD     .S2    B6, B5, B5
  11814030  CA0B9402                  CLR     .S2    B5, 0, 11, B5
  11814034  C18A                      SUB     .L2    B4, B5, B4
  11814036  41EA                      SUB     .L2    B7, B4, B4
  11814038  F6823C02                  STW     .D2    B4, *B15(10h)
  1181403C  4000C0E5          .fphead n, l, W, BU, nobr, nosat, 0101110b
loc_11814040:
  ; XREF IN: 0x11814020(Code_Near_Jump)
  11814040  28F86402                  MVK     .S1    0FFFFC9F0h, A4
  11814044  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C9F0:unk_1181C9F0
  11814048  A6C5              ||      MVK     .L1    6, A3
  1181404A  3402                      STB     .D1    A3, *A4
  1181404C  9BB6                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  1181404E  2706              ||      MVK     .L2    0, B4
  11814050  4662                      MV      .L1    A4, A3
  11814052  3302              ||      MVK     .S2    32, B4
  11814054  36020C02                  STB     .D1    B4, *A3
  11814058  CDBC                      LDW     .D2    *-B15(14h), A8
  1181405A  C025                      ADD     .L1    1, A3, A4
  1181405C  408180EB          .fphead n, l, W, BU, br, nosat, 1011100b
  11814060  6E4C                      NOP            3
  11814062  3A1E                      SHR     .S1X   B4, 10h, A3
  11814064  3402                      STB     .D1    A3, *A4
  11814066  CDBC                      LDW     .D2    *-B15(14h), A8
  11814068  5136                      ADD     .L2X   1, A4, B5
  1181406A  6E4C                      NOP            3
  1181406C  230E                      SHR     .S2    B4, 8, B4
  1181406E  C512                      STB     .D2    B4, *B5
  11814070  96823E02                  LDBU    .D2    *B15(14h), B4
  11814074  D126                      ADD     .L2    1, B5, B5
  11814076  6E4C                      NOP            3
  11814078  C512                      STB     .D2    B4, *B5
  1181407A  40EE                      ADD     .L1    -1, A4, A4
  1181407C  0020E0ED          .fphead n, l, W, BU, nobr, nosat, 1101111b
  11814080  9BB2              ||      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11814082  2766              ||      MVK     .L2    3, B4
  11814084  928AFF1F                  CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11814088  582F1000                  AND     .L1    1, A4, A0
  1181408C  FAA2                [!A0] BNOP    .S1    loc_11814096, 5  ; XREF OUT: 0x11814096:loc_11814096
loc_1181408E:
  ; XREF IN: 0x11814094(Code_Near_Jump)
  1181408E  5BC5                      CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11814090  582F1000                  AND     .L1    1, A4, A0
  11814094  EAA1                [A0]  BNOP    .S1    loc_1181408E, 5  ; XREF OUT: 0x1181408E:loc_1181408E
loc_11814096:
  ; XREF IN: 0x1181408C(Code_Near_Jump)
  11814096  CD9C                      LDW     .D2    *-B15(10h), A8
  11814098  5DFC                      LDW     .D2    *-B15(0Ch), A9
  1181409A  6E6C                      NOP            4
  1181409C  018020ED          .fphead n, l, W, BU, br, nosat, 1101001b
  118140A0  41AA                      SUB     .L2    B5, B4, B4
  118140A2  45FC                      STW     .D2    A8, *-B15(0Ch)
  118140A4  CDBC                      LDW     .D2    *-B15(14h), A8
  118140A6  DD9C                      LDW     .D2    *-B15(10h), A9
  118140A8  6E6C                      NOP            4
  118140AA  41A2                      ADD     .L2    B5, B4, B4
  118140AC  C5BC                      STW     .D2    A8, *-B15(14h)
  118140AE  4DFC                      LDW     .D2    *-B15(0Ch), A8
  118140B0  6E6C                      NOP            4
  118140B2  2712                      CMPLT   .L2    0, B4, B0
  118140B4  20A1A42F            [B0]  BNOP    .S1    loc_11813FE8, 5  ; XREF OUT: 0x11813FE8:loc_11813FE8
loc_118140B8:
  ; XREF IN: 0x11813FE4(Code_Near_Jump)
  118140B8  E6D2BC01                  LDW     .D2    *++B15(18h), B3
  118140BC  0000E0E3          .fphead n, l, W, BU, nobr, nosat, 0011111b
  118140C0  6E6C                      NOP            4
  118140C2  EFA1                      BNOP    .S2    B3, 5
