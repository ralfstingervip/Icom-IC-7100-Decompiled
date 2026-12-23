; ============================================================================
; Function: sub_11813EA4
; Address:  0x11813EA4 - 0x11813FCC (size=296 bytes, chunks=1)
; Callers (2):
;   <- 0x11805260 (sub_11805200) [Code_Near_Call]
;   <- 0x1180532C (sub_118052B0) [Code_Near_Call]
; Callees (2):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
;   -> 0x11813CD4 (sub_11813CD4) [Code_Near_Call]
; ============================================================================

sub_11813EA4:
  ; XREF IN: 0x11805260(Code_Near_Call), 0x1180532C(Code_Near_Call)
  11813EA4  F614BD01                  STW     .D2    B3, *B15--(20h)
  11813EA8  65EC                      STW     .D2    A10, *-B15(0Ch)
  11813EAA  45DC                      STW     .D2    A8, *-B15(8)
  11813EAC  45AC                      STW     .D2    A8, *-B15(4)
  11813EAE  4792                      MV      .L2X   A4, B4
  11813EB0  C5FC                      STW     .D2    A8, *-B15(1Ch)
  11813EB2  4793                      MV      .L2X   A6, B4
  11813EB4  C5BC                      STW     .D2    A8, *-B15(14h)
  11813EB6  4702                      MV      .L2    B4, B0
  11813EB8  20A19230            [!B0] BNOP    .S1    loc_11813FC4, 5  ; XREF OUT: 0x11813FC4:loc_11813FC4
  11813EBC  0000A0E7          .fphead n, l, W, BU, nobr, nosat, 0111101b
loc_11813EC0:
  ; XREF IN: 0x11813FC0(Code_Near_Jump)
  11813EC0  4780                      MV      .L2    B0, B4
  11813EC2  C5DC                      STW     .D2    A8, *-B15(18h)
  11813EC4  2A808002                  MVK     .S2    100h, B5
  11813EC8  FA891400                  CMPGTU  .L2    B4, B5, B0
  11813ECC  20A10A30            [!B0] BNOP    .S1    loc_11813ED4, 5  ; XREF OUT: 0x11813ED4:loc_11813ED4
  11813ED0  C782                      MV      .L2    B5, B4
  11813ED2  C5DC                      STW     .D2    A8, *-B15(18h)
loc_11813ED4:
  ; XREF IN: 0x11813ECC(Code_Near_Jump)
  11813ED4  5DDC                      LDW     .D2    *-B15(8), A9
  11813ED6  47C2                      MV      .L2    B4, B6
  11813ED8  6E4C                      NOP            3
  11813EDA  C182                      ADD     .L2    B4, B5, B4
  11813EDC  000020EE          .fphead n, l, W, BU, nobr, nosat, 1110001b
  11813EE0  CA071002                  CLR     .S2    B4, 0, 7, B4
  11813EE4  CA079402                  CLR     .S2    B5, 0, 7, B5
  11813EE8  7AAA1000                  CMPEQ   .L2    B5, B4, B0
  11813EEC  20A11420            [B0]  BNOP    .S1    loc_11813F08, 5  ; XREF OUT: 0x11813F08:loc_11813F08
  11813EF0  7DDC                      LDW     .D2    *-B15(8), A11
  11813EF2  6E6C                      NOP            4
  11813EF4  D1C3                      ADD     .L2    B6, B7, B5
  11813EF6  FBC3              ||      ADD     .S2    B6, B7, B7
  11813EF8  CA071C02                  CLR     .S2    B7, 0, 7, B4
  11813EFC  000400E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11813F00  41AA                      SUB     .L2    B5, B4, B4
  11813F02  41CA                      SUB     .L2    B6, B4, B4
  11813F04  F6C23C02                  STW     .D2    B4, *B15(18h)
loc_11813F08:
  ; XREF IN: 0x11813EEC(Code_Near_Jump)
  11813F08  28F86402                  MVK     .S1    0FFFFC9F0h, A4
  11813F0C  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C9F0:unk_1181C9F0
  11813F10  A6C5              ||      MVK     .L1    6, A3
  11813F12  3402                      STB     .D1    A3, *A4
  11813F14  9BCA                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11813F16  2706              ||      MVK     .L2    0, B4
  11813F18  A645                      MVK     .L1    2, A3
  11813F1A  3402                      STB     .D1    A3, *A4
  11813F1C  008420EE          .fphead n, l, W, BU, br, nosat, 1110001b
  11813F20  4DDC                      LDW     .D2    *-B15(8), A8
  11813F22  4026                      ADD     .L1    1, A4, A4
  11813F24  00400000                  NOP            3
  11813F28  A0199201                  SHRU    .S1X   B4, 10h, A3
  11813F2C  3402                      STB     .D1    A3, *A4
  11813F2E  4DDC                      LDW     .D2    *-B15(8), A8
  11813F30  5136                      ADD     .L2X   1, A4, B5
  11813F32  6E4C                      NOP            3
  11813F34  430E                      SHRU    .S2    B4, 8, B4
  11813F36  C512                      STB     .D2    B4, *B5
  11813F38  96023D02                  LDBU    .D2    *B15(8), B4
  11813F3C  000020E7          .fphead n, l, W, BU, nobr, nosat, 0111001b
  11813F40  D126                      ADD     .L2    1, B5, B5
  11813F42  6E4C                      NOP            3
  11813F44  C512                      STB     .D2    B4, *B5
  11813F46  2706                      MVK     .L2    0, B4
  11813F48  C59C                      STW     .D2    A8, *-B15(10h)
  11813F4A  CDDC                      LDW     .D2    *-B15(18h), A8
  11813F4C  DD9C                      LDW     .D2    *-B15(10h), A9
  11813F4E  6E6C                      NOP            4
  11813F50  FAAB1000                  CMPLTU  .L2    B5, B4, B0
  11813F54  20A12230            [!B0] BNOP    .S1    loc_11813F84, 5  ; XREF OUT: 0x11813F84:loc_11813F84
loc_11813F58:
  ; XREF IN: 0x11813F80(Code_Near_Jump)
  11813F58  FDFC                      LDW     .D2    *-B15(1Ch), A11
  11813F5A  C186                      ADD     .L2    4, B5, B4
  11813F5C  0000E0E9          .fphead n, l, W, BU, nobr, nosat, 1001111b
  11813F60  51FE                      ADD     .L2X   -1, A4, B5
  11813F62  6E2C                      NOP            2
  11813F64  ED1F                      LDBU    .D2    *B7++(1), B6
  11813F66  F5FC                      STW     .D2    A11, *-B15(1Ch)
  11813F68  6E4C                      NOP            3
  11813F6A  65B6                      STB     .D2    B6, *B4[B5]
  11813F6C  CD9C                      LDW     .D2    *-B15(10h), A8
  11813F6E  6E6C                      NOP            4
  11813F70  4126                      ADD     .L2    1, B4, B4
  11813F72  C59C                      STW     .D2    A8, *-B15(10h)
  11813F74  CDDC                      LDW     .D2    *-B15(18h), A8
  11813F76  DD9C                      LDW     .D2    *-B15(10h), A9
  11813F78  6E6C                      NOP            4
  11813F7A  49AE                      CMPLTU  .L2    B5, B4, B0
  11813F7C  0000E0EF          .fphead n, l, W, BU, nobr, nosat, 1111111b
  11813F80  20A1EC2F            [B0]  BNOP    .S1    loc_11813F58, 5  ; XREF OUT: 0x11813F58:loc_11813F58
loc_11813F84:
  ; XREF IN: 0x11813F54(Code_Near_Jump)
  11813F84  4166                      ADD     .L2    3, B4, B4
  11813F86  6392                      EXTU    .S2    B4, 16, 16, B4
  11813F88  9BC2                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11813F8A  40EE              ||      ADD     .L1    -1, A4, A4
  11813F8C  92AAFF1F                  CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11813F90  582F1000                  AND     .L1    1, A4, A0
  11813F94  BAA4                [!A0] BNOP    .S1    loc_11813FA4, 5  ; XREF OUT: 0x11813FA4:loc_11813FA4
loc_11813F96:
  ; XREF IN: 0x11813FA0(Code_Near_Jump)
  11813F96  5BD5                      CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11813F98  582F1000                  AND     .L1    1, A4, A0
  11813F9C  1080C0E4          .fphead n, l, W, BU, br, nosat, 0100110b
  11813FA0  20A1FBCF            [A0]  BNOP    .S1    loc_11813F96, 5  ; XREF OUT: 0x11813F96:loc_11813F96
loc_11813FA4:
  ; XREF IN: 0x11813F94(Code_Near_Jump)
  11813FA4  CDDC                      LDW     .D2    *-B15(18h), A8
  11813FA6  DDBC                      LDW     .D2    *-B15(14h), A9
  11813FA8  6E6C                      NOP            4
  11813FAA  41AA                      SUB     .L2    B5, B4, B4
  11813FAC  C5BC                      STW     .D2    A8, *-B15(14h)
  11813FAE  4DDC                      LDW     .D2    *-B15(8), A8
  11813FB0  DDDC                      LDW     .D2    *-B15(18h), A9
  11813FB2  6E6C                      NOP            4
  11813FB4  41A2                      ADD     .L2    B5, B4, B4
  11813FB6  45DC                      STW     .D2    A8, *-B15(8)
  11813FB8  8DBC                      LDW     .D2    *-B15(14h), A4
  11813FBA  6E6C                      NOP            4
  11813FBC  0000C0EF          .fphead n, l, W, BU, nobr, nosat, 1111110b
  11813FC0  20A1802F            [B0]  BNOP    .S1    loc_11813EC0, 5  ; XREF OUT: 0x11813EC0:loc_11813EC0
loc_11813FC4:
  ; XREF IN: 0x11813EB8(Code_Near_Jump)
  11813FC4  E612BD01                  LDW     .D2    *++B15(20h), B3
  11813FC8  62A38C00                  BNOP    .S2    B3, 5
