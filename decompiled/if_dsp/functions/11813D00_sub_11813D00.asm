; ============================================================================
; Function: sub_11813D00
; Address:  0x11813D00 - 0x11813DA8 (size=168 bytes, chunks=1)
; Callers (4):
;   <- 0x11805244 (sub_11805200) [Code_Near_Call]
;   <- 0x11805278 (sub_11805200) [Code_Near_Jump]
;   <- 0x118060C0 (sub_11806070) [Code_Near_Call]
;   <- 0x1180B450 (sub_1180B428) [Code_Near_Call]
; Callees (1):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
; ============================================================================

sub_11813D00:
  ; XREF IN: 0x11805244(Code_Near_Call), 0x11805278(Code_Near_Jump), 0x118060C0(Code_Near_Call), 0x1180B450(Code_Near_Call)
  11813D00  F614BD01                  STW     .D2    B3, *B15--(20h)
  11813D04  65EC                      STW     .D2    A10, *-B15(0Ch)
  11813D06  4672                      MV      .L1X   B4, A3
  11813D08  45AC              ||      STW     .D2    A8, *-B15(4)
  11813D0A  35CC                      STW     .D2    A7, *-B15(8)
  11813D0C  28F8E401                  MVK     .S1    0FFFFC9F0h, A3
  11813D10  E9C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181C9F0:unk_1181C9F0
  11813D14  5AA30C02          ||      MVK     .L2    3, B4
  11813D18  36020C02                  STB     .D1    B4, *A3
  11813D1C  0800C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11813D20  4DBC                      LDW     .D2    *-B15(4), A8
  11813D22  D135                      ADD     .L2X   1, A3, B5
  11813D24  6E4C                      NOP            3
  11813D26  4316                      SHRU    .S2    B4, 10h, B4
  11813D28  C512                      STB     .D2    B4, *B5
  11813D2A  4DBC                      LDW     .D2    *-B15(4), A8
  11813D2C  D126                      ADD     .L2    1, B5, B5
  11813D2E  6E4C                      NOP            3
  11813D30  A0199101                  SHRU    .S1X   B4, 8, A3
  11813D34  B502                      STB     .D2    A3, *B5
  11813D36  3DAC                      LDW     .D2    *-B15(4), A7
  11813D38  C036                      ADD     .L1X   1, B5, A4
  11813D3A  6E4C                      NOP            3
  11813D3C  0000E0ED          .fphead n, l, W, BU, nobr, nosat, 1101111b
  11813D40  3402                      STB     .D1    A3, *A4
  11813D42  4DFC                      LDW     .D2    *-B15(0Ch), A8
  11813D44  40AE                      ADD     .L1    -3, A4, A4
  11813D46  6E4C                      NOP            3
  11813D48  41A6                      ADD     .L2    5, B4, B4
  11813D4A  6392                      EXTU    .S2    B4, 16, 16, B4
  11813D4C  9BE6                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11813D4E  4DDC                      LDW     .D2    *-B15(8), A8
  11813D50  6E6C                      NOP            4
  11813D52  C5DC                      STW     .D2    A8, *-B15(18h)
  11813D54  4196                      ADD     .L2X   4, A4, B4
  11813D56  C5BC                      STW     .D2    A8, *-B15(14h)
  11813D58  2706                      MVK     .L2    0, B4
  11813D5A  C59C                      STW     .D2    A8, *-B15(10h)
  11813D5C  0080E0EF          .fphead n, l, W, BU, br, nosat, 1111111b
  11813D60  4DFC                      LDW     .D2    *-B15(0Ch), A8
  11813D62  DD9C                      LDW     .D2    *-B15(10h), A9
  11813D64  6E6C                      NOP            4
  11813D66  49AE                      CMPLTU  .L2    B5, B4, B0
  11813D68  20A12030            [!B0] BNOP    .S1    loc_11813DA0, 5  ; XREF OUT: 0x11813DA0:loc_11813DA0
loc_11813D6C:
  ; XREF IN: 0x11813D98(Code_Near_Jump)
  11813D6C  DDBC                      LDW     .D2    *-B15(14h), A9
  11813D6E  CDDC                      LDW     .D2    *-B15(18h), A8
  11813D70  6E4C                      NOP            3
  11813D72  ED1E                      LDBU    .D2    *B5++(1), B6
  11813D74  5A20900F                  ADD     .L2    1, B4, B31
  11813D78  F6A2BC02                  STW     .D2    B5, *B15(14h)
  11813D7C  000060E3          .fphead n, l, W, BU, nobr, nosat, 0011011b
  11813D80  F6C2BC0F                  STW     .D2    B31, *B15(18h)
  11813D84  6E0C                      NOP
  11813D86  6512                      STB     .D2    B6, *B4
  11813D88  CD9C                      LDW     .D2    *-B15(10h), A8
  11813D8A  6E6C                      NOP            4
  11813D8C  4126                      ADD     .L2    1, B4, B4
  11813D8E  C59C                      STW     .D2    A8, *-B15(10h)
  11813D90  4DFC                      LDW     .D2    *-B15(0Ch), A8
  11813D92  DD9C                      LDW     .D2    *-B15(10h), A9
  11813D94  6E6C                      NOP            4
  11813D96  49AE                      CMPLTU  .L2    B5, B4, B0
  11813D98  20A1F62F            [B0]  BNOP    .S1    loc_11813D6C, 5  ; XREF OUT: 0x11813D6C:loc_11813D6C
  11813D9C  0000C0E7          .fphead n, l, W, BU, nobr, nosat, 0111110b
loc_11813DA0:
  ; XREF IN: 0x11813D68(Code_Near_Jump)
  11813DA0  E612BD01                  LDW     .D2    *++B15(20h), B3
  11813DA4  6E6C                      NOP            4
  11813DA6  EFA1                      BNOP    .S2    B3, 5
