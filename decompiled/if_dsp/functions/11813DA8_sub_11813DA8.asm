; ============================================================================
; Function: sub_11813DA8
; Address:  0x11813DA8 - 0x11813EA4 (size=252 bytes, chunks=1)
; Callees (2):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
;   -> 0x11813CD4 (sub_11813CD4) [Code_Near_Call]
; ============================================================================

sub_11813DA8:
  11813DA8  F6D4BC01                  STW     .D2    B3, *B15--(18h)
  11813DAC  45DC                      STW     .D2    A8, *-B15(8)
  11813DAE  45AC                      STW     .D2    A8, *-B15(4)
  11813DB0  4792                      MV      .L2X   A4, B4
  11813DB2  C5BC                      STW     .D2    A8, *-B15(14h)
  11813DB4  4DDC                      LDW     .D2    *-B15(8), A8
  11813DB6  6E6C                      NOP            4
  11813DB8  45FC                      STW     .D2    A8, *-B15(0Ch)
  11813DBA  4702                      MV      .L2    B4, B0
  11813DBC  000040EF          .fphead n, l, W, BU, nobr, nosat, 1111010b
  11813DC0  20A16C30            [!B0] BNOP    .S1    loc_11813E98, 5  ; XREF OUT: 0x11813E98:loc_11813E98
loc_11813DC4:
  ; XREF IN: 0x11813E94(Code_Near_Jump)
  11813DC4  4780                      MV      .L2    B0, B4
  11813DC6  C59C                      STW     .D2    A8, *-B15(10h)
  11813DC8  2A008802                  MVK     .S2    1000h, B5
  11813DCC  FA891400                  CMPGTU  .L2    B4, B5, B0
  11813DD0  20A10C30            [!B0] BNOP    .S1    loc_11813DD8, 5  ; XREF OUT: 0x11813DD8:loc_11813DD8
  11813DD4  C782                      MV      .L2    B5, B4
  11813DD6  C59C                      STW     .D2    A8, *-B15(10h)
loc_11813DD8:
  ; XREF IN: 0x11813DD0(Code_Near_Jump)
  11813DD8  E6A2BC02                  LDW     .D2    *B15(14h), B5
  11813DDC  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11813DE0  2A00880F                  MVK     .S2    1000h, B31
  11813DE4  6E4C                      NOP            3
  11813DE6  E182                      ADD     .L2    B4, B5, B6
  11813DE8  A2061402          ||      MV      .S2    B5, B4
  11813DEC  7BEF9302                  AND     .L2    B31, B4, B5
  11813DF0  CA0B1802          ||      CLR     .S2    B6, 0, 11, B4
  11813DF4  7AAA1000                  CMPEQ   .L2    B5, B4, B0
  11813DF8  20A11C20            [B0]  BNOP    .S1    loc_11813E18, 5  ; XREF OUT: 0x11813E18:loc_11813E18
  11813DFC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11813E00  ED9C                      LDW     .D2    *-B15(10h), A10
  11813E02  DDBC                      LDW     .D2    *-B15(14h), A9
  11813E04  6E6C                      NOP            4
  11813E06  C1C2                      ADD     .L2    B6, B5, B4
  11813E08  E2C19402          ||      ADD     .S2    B6, B5, B5
  11813E0C  CA0B9402                  CLR     .S2    B5, 0, 11, B5
  11813E10  C18A                      SUB     .L2    B4, B5, B4
  11813E12  41CA                      SUB     .L2    B6, B4, B4
  11813E14  F6823C02                  STW     .D2    B4, *B15(10h)
loc_11813E18:
  ; XREF IN: 0x11813DF8(Code_Near_Jump)
  11813E18  28F86402                  MVK     .S1    0FFFFC9F0h, A4
  11813E1C  080060E2          .fphead n, l, W, BU, nobr, nosat, 0010011b
  11813E20  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C9F0:unk_1181C9F0
  11813E24  A6C5              ||      MVK     .L1    6, A3
  11813E26  3402                      STB     .D1    A3, *A4
  11813E28  9BD8                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11813E2A  2706              ||      MVK     .L2    0, B4
  11813E2C  4662                      MV      .L1    A4, A3
  11813E2E  3302              ||      MVK     .S2    32, B4
  11813E30  36020C02                  STB     .D1    B4, *A3
  11813E34  CDBC                      LDW     .D2    *-B15(14h), A8
  11813E36  C025                      ADD     .L1    1, A3, A4
  11813E38  00400000                  NOP            3
  11813E3C  5080C0E5          .fphead n, l, W, BU, br, nosat, 0101110b
  11813E40  A0199201                  SHRU    .S1X   B4, 10h, A3
  11813E44  3402                      STB     .D1    A3, *A4
  11813E46  CDBC                      LDW     .D2    *-B15(14h), A8
  11813E48  5136                      ADD     .L2X   1, A4, B5
  11813E4A  6E4C                      NOP            3
  11813E4C  430E                      SHRU    .S2    B4, 8, B4
  11813E4E  C512                      STB     .D2    B4, *B5
  11813E50  96823E02                  LDBU    .D2    *B15(14h), B4
  11813E54  D126                      ADD     .L2    1, B5, B5
  11813E56  6E4C                      NOP            3
  11813E58  C512                      STB     .D2    B4, *B5
  11813E5A  40EE                      ADD     .L1    -1, A4, A4
  11813E5C  0020C0ED          .fphead n, l, W, BU, nobr, nosat, 1101110b
  11813E60  9BD4              ||      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11813E62  2766              ||      MVK     .L2    3, B4
  11813E64  92CEFF1F                  CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11813E68  582F1000                  AND     .L1    1, A4, A0
  11813E6C  FAA2                [!A0] BNOP    .S1    loc_11813E76, 5  ; XREF OUT: 0x11813E76:loc_11813E76
loc_11813E6E:
  ; XREF IN: 0x11813E74(Code_Near_Jump)
  11813E6E  5BE7                      CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11813E70  582F1000                  AND     .L1    1, A4, A0
  11813E74  EAA1                [A0]  BNOP    .S1    loc_11813E6E, 5  ; XREF OUT: 0x11813E6E:loc_11813E6E
loc_11813E76:
  ; XREF IN: 0x11813E6C(Code_Near_Jump)
  11813E76  CD9C                      LDW     .D2    *-B15(10h), A8
  11813E78  5DFC                      LDW     .D2    *-B15(0Ch), A9
  11813E7A  6E6C                      NOP            4
  11813E7C  018020ED          .fphead n, l, W, BU, br, nosat, 1101001b
  11813E80  41AA                      SUB     .L2    B5, B4, B4
  11813E82  45FC                      STW     .D2    A8, *-B15(0Ch)
  11813E84  CDBC                      LDW     .D2    *-B15(14h), A8
  11813E86  DD9C                      LDW     .D2    *-B15(10h), A9
  11813E88  6E6C                      NOP            4
  11813E8A  41A2                      ADD     .L2    B5, B4, B4
  11813E8C  C5BC                      STW     .D2    A8, *-B15(14h)
  11813E8E  0DFC                      LDW     .D2    *-B15(0Ch), A4
  11813E90  00600000                  NOP            4
  11813E94  20A1A22F            [B0]  BNOP    .S1    loc_11813DC4, 5  ; XREF OUT: 0x11813DC4:loc_11813DC4
loc_11813E98:
  ; XREF IN: 0x11813DC0(Code_Near_Jump)
  11813E98  E6D2BC01                  LDW     .D2    *++B15(18h), B3
  11813E9C  0000E0E1          .fphead n, l, W, BU, nobr, nosat, 0001111b
  11813EA0  6E6C                      NOP            4
  11813EA2  EFA1                      BNOP    .S2    B3, 5
