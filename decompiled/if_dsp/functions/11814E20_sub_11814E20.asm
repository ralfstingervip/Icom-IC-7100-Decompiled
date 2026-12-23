; ============================================================================
; Function: sub_11814E20
; Address:  0x11814E20 - 0x11814F60 (size=320 bytes, chunks=1)
; Callers (4):
;   <- 0x1180BB70 (sub_1180B804) [Code_Near_Call]
;   <- 0x11814DC0 (sub_11814DC0) [Code_Near_Jump]
;   <- 0x11814DF0 (sub_11814DF0) [Code_Near_Jump]
;   <- 0x11815210 (sub_11815100) [Code_Near_Jump]
; ============================================================================

sub_11814E20:
  ; XREF IN: 0x1180BB70(Code_Near_Call), 0x11815210(Code_Near_Jump), 0x118151EC(Data_Offset)
  11814E20  29003804                  MVK     .S1    7000h, A8
  11814E24  AA1D5500          ||      MVK     .S2    0FFFFAA3Bh, B0
  11814E28  E9981E04                  MVKH    .S1    3D310000h, A8
  11814E2C  6ADC2000          ||      MVKH    .S2    41B80000h, B0
  11814E30  29FAFE03                  MVK     .S1    0FFFFFDF4h, A7
  11814E34  009E8001          ||      MPYSP   .M1X   A4, B0, A3
  11814E38  E9029B03                  MVKH    .S1    36050000h, A7
  11814E3C  FA040004          ||      SUB     .L2    B0, B0, B9:B8
  11814E40  FB040002                  SUB     .L2    B0, B0, B5:B4
  11814E44  6AC09F04          ||      MVKH    .S2    3F800000h, B9
loc_11814E48:
  ; XREF IN: 0x11814DC0(Code_Near_Jump), 0x11814DF0(Code_Near_Jump)
  11814E48  6B809F02                  MVKH    .S2    3F000000h, B5
  11814E4C  009E2403          ||      MPYSP   .M1X   A4, B9, A6
  11814E50  18729401                  ADDSP   .L1X   A3, B5, A3
  11814E54  2A398000                  MVK     .S2    72h, B1
  11814E58  8AF71603                  SET     .S2    B5, 23, 23, B6
  11814E5C  08389804                  EXTU    .S1    A6, 1, 24, A9
  11814E60  78010C00                  SPTRUNC .L1    A3, A0
  11814E64  F93A0501                  CMPLT   .L1X   A9, B1, A2
  11814E68  2A018003          ||      MVK     .S2    2, B7
  11814E6C  19D218A2            [A2]  ADDSP   .L1X   A6, B6, A4
  11814E70  62030CA0          ||[A2]  B       .S2    B3
  11814E74  629E0C00                  CMPGTSP .S2X   B4, A3, B0
  11814E78  C1290020            [B0]  SUB     .D1    A0, 1, A0
  11814E7C  2A526603          ||      MVK     .S2    0FFFFCCA4h, B6
  11814E80  590980B1            [!A2] INTSP   .L1    A0, A3
  11814E84  EAC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181CCA4:dword_1181CCA4
  11814E88  AA0BB900                  MVK     .S2    7217h, B1
  11814E8C  EA58A100                  MVKH    .S2    42B10000h, B1
  11814E90  A23E9800                  CMPLTSP .S2X   B1, A6, B1
  11814E94  006EA002                  MPYSP   .M1    A3, A8, A5
  11814E98  A8FF7F42            [B1]  MVK     .S1    0FFFFFFFFh, A4
  11814E9C  E8BF3F42            [B1]  MVKH    .S1    7F7F0000h, A4
  11814EA0  63030C40            [B1]  B       .S2    B3
  11814EA4  F6029843          ||[B1]  STW     .D2    B7, *B6
  11814EA8  016E9C51            [!B1] MPYSP   .M1    A3, A7, A3
  11814EAC  38829452          ||[!B1] SUBSP   .L1    A4, A5, A5
  11814EB0  2A7CED54            [!B1] MVK     .S2    0FFFFDAF8h, B9
  11814EB4  6AC18854            [!B1] MVKH    .S2    11820000h, B9  ; XREF OUT: 0x1182DAF8:dbl_1182DAF8
  11814EB8  4328A154            [!B1] ADD     .D2    B8, B9, B9
  11814EBC  00000000          ||      NOP
  11814EC0  39A28C53            [!B1] SUBSP   .L1    A5, A3, A7
  11814EC4  089E0351          ||[!B1] EXTU    .S1    A0, 28, 30, A2
  11814EC8  E6562404                  LDW     .D2    *B9++(8), B8
  11814ECC  E434A404                  LDW     .D2    *B9--(4), A9
  11814ED0  E636A404                  LDW     .D2    *B9++(4), B9
  11814ED4  00EE1C03                  MPYSP   .M1    A7, A7, A6
  11814ED8  2860ED01                  MVK     .S1    0FFFFDAC0h, A3
  11814EDC  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x1182DAC0:dbl_1182DAC0
  11814EE0  586F8000                  AND     .L1    3, A0, A1
  11814EE4  00EE1804                  MPYSP   .M1    A7, A6, A8
  11814EE8  644B0C02                  LDDW    .D1    *A3[A2], A5:A4
  11814EEC  A0618480            [A1]  ADD     .S1    3, A1, A1
  11814EF0  023E9902                  MPYSP   .M2X   B9, A6, B5
  11814EF4  031E2102                  MPYSP   .M2X   B8, A8, B4
  11814EF8  642B0C01          ||      LDDW    .D1    *A3[A1], A3:A2
  11814EFC  00EE2403                  MPYSP   .M1    A7, A9, A6
  11814F00  00200000                  NOP            2
  11814F04  1A821402                  ADDSP   .L2    B4, B5, B4
  11814F08  00870802                  MPYDP   .M1    A5:A4, A3:A2, A5:A4
  11814F0C  00200000                  NOP            2
  11814F10  1A921802                  ADDSP   .L2X   B4, A6, B4
  11814F14  00000000                  NOP
  11814F18  FA040004                  SUB     .L2    B0, B0, B9:B8
  11814F1C  6AF89F04                  MVKH    .S2    3FF00000h, B9
  11814F20  A2001003                  SPDP    .S2    B4, B7:B6
  11814F24  1AC32003                  ADDDP   .L2    B7:B6, B9:B8, B7:B6
  11814F28  A29D0002                  SHR     .S2X   A0, 4, B4
  11814F2C  A28C1202                  SHL     .S2    B4, 14h, B4
  11814F30  00000000                  NOP
  11814F34  7A951402                  ADDU    .L2X   B4, A5, B5:B4
  11814F38  A0119002                  MV      .S1X   B4, A5
  11814F3C  00971802                  MPYDP   .M1X   A5:A4, A7:A6, A5:A4
  11814F40  00C00000                  NOP            7
  11814F44  62030C00                  B       .S2    B3
  11814F48  00000000                  NOP
  11814F4C  38811402                  DPSP    .L1    A5:A4, A4
  11814F50  00400000                  NOP            3
  11814F54  00000000                  NOP
  11814F58  00000000                  NOP
  11814F5C  00000000                  NOP
