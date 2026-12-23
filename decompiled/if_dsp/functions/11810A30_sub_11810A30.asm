; ============================================================================
; Function: sub_11810A30
; Address:  0x11810A30 - 0x11810B28 (size=248 bytes, chunks=1)
; ============================================================================

sub_11810A30:
  11810A30  0C08                      LDW     .D1    *A4(20h), A0
  11810A32  7A0F                [!A0] BNOP    .S1    loc_11810A9A, 0  ; XREF OUT: 0x11810A9A:loc_11810A9A
  11810A34  2628              ||      CMPEQ   .L1    1, A0, A1
  11810A36  E668                [!A0] MVK     .L1    1, A1
  11810A38  20618290            [!A1] BNOP    .S1    loc_11810B24, 3  ; XREF OUT: 0x11810B24:loc_11810B24
  11810A3C  008210E6          .fphead p, l, W, BU, br, nosat, 0110000b
  11810A40  6E2C                      NOP            2
  11810A42  3C02                      LDH     .D1    *A4, A3
  11810A44  A706                      MVK     .L2    0, B5
  11810A46  2706                      MVK     .L2    0, B4
  11810A48  6E2C                      NOP            2
  11810A4A  A611                      CMPLT   .L1    0, A3, A0
  11810A4C  BADC                [!A0] BNOP    .S1    loc_11810B24, 5  ; XREF OUT: 0x11810B24:loc_11810B24
  11810A4E  6728              ||[A0]  MVK     .L2    1, B0
  11810A50  00E08326            [B0]  SPLOOPW        0Eh
  11810A54  6E4C                      NOP            3
  11810A56  3C40                      LDW     .D1    *A4(8), A3
  11810A58  6E4C                      NOP            3
  11810A5A  672C                      SPMASK         1
  11810A5C  40A0E3ED          .fphead n, l, W, HU, br, nosat, 1101111b
  11810A60  46B2              ||      MV      .L1X   B4, A5
  11810A62  B0A1                      ADD     .L1    A5, A3, A3
  11810A64  58808D01                  ADD     .L1    0Ch, A3, A3
  11810A68  64020C23            [B0]  LDW     .D1    *A3, A6
  11810A6C  6E2C                      NOP            2
  11810A6E  662E                      SPMASK         8
  11810A70  4F92              ||      MV      .S2X   A4, B4
  11810A72  2707              ||      MVK     .L2    0, B6
  11810A74  8AFF1B03                  SET     .S2    B6, 31, 31, B6
  11810A78  FADD1803                  XOR     .L2X   B6, A6, B6
  11810A7C  800120E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  11810A80  76020C03                  STW     .D1    B6, *A3
  11810A84  6D12                      LDH     .D2    *B4, B6
  11810A86  6E4C                      NOP            3
  11810A88  AE96                      ADDK    .S1    20, A5
  11810A8A  D126              ||      ADD     .L2    1, B5, B5
  11810A8C  FAC81403                  CMPGT   .L2    B6, B5, B6
  11810A90  4703                      MV      .L2    B6, B0
  11810A92  6E2C                      NOP            2
  11810A94  6E0C                      NOP
  11810A96  661C                      SPKERNEL        0,0
  11810A98  8AD4                      BNOP    .S1    loc_11810B24, 5  ; XREF OUT: 0x11810B24:loc_11810B24
loc_11810A9A:
  ; XREF IN: 0x11810A32(Code_Near_Jump)
  11810A9A  3C02                      LDH     .D1    *A4, A3
  11810A9C  1080C3EE          .fphead n, l, W, HU, br, nosat, 1110110b
  11810AA0  A706                      MVK     .L2    0, B5
  11810AA2  2706                      MVK     .L2    0, B4
  11810AA4  6E2C                      NOP            2
  11810AA6  A611                      CMPLT   .L1    0, A3, A0
  11810AA8  218142D0            [!A0] BNOP    .S1    loc_11810B24, 4  ; XREF OUT: 0x11810B24:loc_11810B24
  11810AAC  644290C1          ||[A0]  LDW     .D1    *A4(8), A3
  11810AB0  3072                      ADD     .L1X   A3, B4, A3
  11810AB2  B085                      ADD     .L1    4, A3, A3
  11810AB4  64028C03                  LDW     .D1    *A3, A7
  11810AB8  DA1F9003                  MV      .L2X   A4, B7
  11810ABC  000060E2          .fphead n, l, W, BU, nobr, nosat, 0010011b
  11810AC0  00400010                  DINT
  11810AC4  C6B2                      MV      .L1X   B5, A5
  11810AC6  A2FA                      SET     .S1    A5, 31, 31, A5
  11810AC8  F9ED1403                  XOR     .L1    A7, A5, A6
  11810ACC  A0169402          ||      MV      .S1X   B5, A5
loc_11810AD0:
  ; XREF IN: 0x11810B08(Code_Near_Jump)
  11810AD0  74020C03                  STW     .D1    A6, *A3
  11810AD4  6C50                      LDW     .D1    *A4(8), B6
  11810AD6  51A3                      ADD     .L2    B5, B6, B5
  11810AD8  5A809502                  ADD     .L2    0Ch, B5, B5
  11810ADC  000050E4          .fphead p, l, W, BU, nobr, nosat, 0100010b
  11810AE0  ED10                      LDW     .D2    *B5, B6
  11810AE2  6E2C                      NOP            2
  11810AE4  5AA30003                  MVK     .L2    0, B6
  11810AE8  8AFF1B04                  SET     .S2    B6, 31, 31, B8
  11810AEC  E2C22003                  XOR     .S2    B6, B8, B6
  11810AF0  E510                      STW     .D2    B6, *B5
  11810AF2  3C40                      LDW     .D1    *A4(8), A3
  11810AF4  ED03                      LDH     .D2    *B7, A6
  11810AF6  6E0C                      NOP
  11810AF8  2F96                      ADDK    .S2    20, B4
  11810AFA  6E0C                      NOP
  11810AFC  000023EE          .fphead n, l, W, HU, nobr, nosat, 1110001b
  11810B00  D026                      ADD     .L1    1, A5, A5
  11810B02  3A72              ||      ADD     .S1X   A3, B4, A3
  11810B04  A8CE                      CMPGT   .L1    A6, A5, A0
  11810B06  AE85              ||      ADDK    .S1    4, A3
  11810B08  2341E8CF            [A0]  BNOP    .S2    loc_11810AD0, 2  ; XREF OUT: 0x11810AD0:loc_11810AD0
  11810B0C  64028CC3          ||[A0]  LDW     .D1    *A3, A7
  11810B10  47A2                      MV      .L2    B4, B5
  11810B12  2607              ||      MVK     .L1    0, A6
  11810B14  88FF1B03                  SET     .S1    A6, 31, 31, A6
  11810B18  E0E21803                  XOR     .S1    A7, A6, A6
  11810B1C  050160E2          .fphead n, l, W, BU, nobr, nosat, 0010011b
  11810B20  00600010                  RINT
loc_11810B24:
  ; XREF IN: 0x11810A38(Code_Near_Jump), 0x11810A4C(Code_Near_Jump), 0x11810A98(Code_Near_Jump), 0x11810AA8(Code_Near_Jump)
  11810B24  62A38C00                  BNOP    .S2    B3, 5
