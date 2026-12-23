; ============================================================================
; Function: sub_11814A60
; Address:  0x11814A60 - 0x11814B6E (size=270 bytes, chunks=1)
; Callers (1):
;   <- 0x11815DAC (sub_11815D80) [Code_Near_Call]
; Callees (4):
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Jump]
;   -> 0x11814BE8 (sub_11814BE8) [Code_Near_Call]
;   -> 0x11814BE8 (sub_11814BE8) [Code_Near_Jump]
;   -> 0x11815F60 (sub_11815F60) [Code_Near_Call]
; ============================================================================

sub_11814A60:
  ; XREF IN: 0x11815DAC(Code_Near_Call)
  11814A60  DB0FBC0F                  MV      .L2    B15, B31
  11814A64  D91FBC07          ||      MV      .L1X   B15, A15
  11814A68  F594BD07          ||      STW     .D2    A15, *B15--(30h)
  11814A6C  4E02              ||      MV      .S1    A4, A0
  11814A6E  0F05              ||      MV      .S2    B10, B0
  11814A70  75203C07                  STW     .D1    A14, *-A15(4)
  11814A74  46C7              ||      MV      .L1    A6, A14
  11814A76  47A6              ||      MV      .L2    B4, B13
  11814A78  C7417C06          ||      STDW    .D2    B13:B12, *-B31(10h)
  11814A7C  400C00E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11814A80  A2062006          ||      MV      .S2    B8, B12
  11814A84  45A13C05                  STDW    .D1    A11:A10, *-A15(28h)
  11814A88  01D81105          ||      MPY32   .M1X   A14, B4, A10
  11814A8C  2706              ||      MVK     .L2    0, B4
  11814A8E  4F76              ||      MV      .S2X   A4, B11
  11814A90  D90FA005          ||      MV      .L1    A8, A11
  11814A94  C6617C05          ||      STDW    .D2    B11:B10, *-B31(18h)
  11814A98  676A                [!A0] MVK     .L2    1, B4
  11814A9A  4697              ||      MV      .L1X   B6, A12
  11814A9C  C03000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11814AA0  45813C06          ||      STDW    .D1    A13:A12, *-A15(20h)
  11814AA4  F640FC01          ||      STW     .D2    B3, *-B31(8)
  11814AA8  FBCF9000                  OR      .L2    B6, B4, B1
  11814AAC  6422BC06          ||      LDW     .D1    *A15(4), A13
  11814AB0  59A30050            [!B1] MVK     .L1    0, A0
  11814AB4  91100050          ||[!B1] B       .S1    loc_11814B24  ; XREF OUT: 0x11814B24:loc_11814B24
  11814AB8  01D83555          ||[!B1] MPY32   .M1X   A14, B13, A10
  11814ABC  DA1F3042          ||[B1]  MV      .L2X   A12, B4
  11814AC0  204126C0            [A0]  BNOP    .S1    loc_11814B0C, 2  ; XREF OUT: 0x11814B0C:loc_11814B0C
  11814AC4  7A902842            [B1]  ADD     .L2X   B4, A10, B4
  11814AC8  8606                      MV      .L1    A13, A0
  11814ACA  6E0C                      NOP
  11814ACC  90060030            [!B0] B       .S1    loc_11814AF4  ; XREF OUT: 0x11814AF4:loc_11814AF4
  11814AD0  62030020            [B0]  B       .S2    B0
  11814AD4  10980230            [!B0] B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  11814AD8  4692                      MV      .L1X   B4, A4
  11814ADA  6E2C                      NOP            2
  11814ADC  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11814AE0  62018101                  ADDKPC  .S2    loc_11814AE4, B3, 0  ; XREF OUT: 0x11814AE4:loc_11814AE4
loc_11814AE4:
  ; XREF IN: 0x11814AE0(Code_Near_Jump)
  11814AE4  4A05                      BNOP    .S1    loc_11814B0A, 0  ; XREF OUT: 0x11814B0A:loc_11814B0A
  11814AE6  4712              ||      MV      .L2X   A4, B0
  11814AE8  7A103020            [B0]  ADD     .L2X   B0, A12, B0
  11814AEC  21618430            [!B0] BNOP    .S1    sub_11814BE8, 3  ; XREF OUT: 0x11814BE8:sub_11814BE8
  11814AF0  DA0F8005          ||      MV      .L2    B0, B11
loc_11814AF4:
  ; XREF IN: 0x11814ACC(Code_Near_Jump)
  11814AF4  62218601                  ADDKPC  .S2    loc_11814AF8, B3, 1  ; XREF OUT: 0x11814AF8:loc_11814AF8
loc_11814AF8:
  ; XREF IN: 0x11814AF4(Code_Near_Jump)
  11814AF8  DA1F1000                  MV      .L2X   A4, B0
  11814AFC  048040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  11814B00  7A103020            [B0]  ADD     .L2X   B0, A12, B0
  11814B04  20417430            [!B0] BNOP    .S1    sub_11814BE8, 2  ; XREF OUT: 0x11814BE8:sub_11814BE8
  11814B08  4764                      MV      .L2    B0, B11
loc_11814B0A:
  ; XREF IN: 0x11814AE4(Code_Near_Jump)
  11814B0A  6E2C                      NOP            2
loc_11814B0C:
  ; XREF IN: 0x11814AC0(Code_Near_Jump)
  11814B0C  6E6D0102                  LDW     .D2    *B14(5B4h), B4  ; XREF OUT: 0x1182DABC:dword_1182DABC
  11814B10  0606                      MV      .L1    A12, A0
  11814B12  6E4C                      NOP            3
  11814B14  FA601102                  SUB     .L2    B11, B4, B4
  11814B18  F70290C6            [A0]  STW     .D2    B13, *B4
  11814B1C  000080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11814B20  D80F3400          ||      MV      .L1    A13, A0
loc_11814B24:
  ; XREF IN: 0x11814AB4(Code_Near_Jump)
  11814B24  110700D0            [!A0] B       .S1    loc_11814B58  ; XREF OUT: 0x11814B58:loc_11814B58
  11814B28  4620              ||      MV      .L1    A0, A1
  11814B2A  0795              ||      MV      .L2X   A10, B4
  11814B2C  F018ACD6          ||[!A0] MV      .D1X   B11, A13
  11814B30  118802C0            [A0]  B       .S1    sub_11815F60  ; XREF OUT: 0x11815F60:sub_11815F60
  11814B34  D81F30D0          ||[!A0] MV      .L1X   B12, A0
  11814B38  59A30480            [A1]  MVK     .L1    1, A0
  11814B3C  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11814B40  A0162C02          ||      MV      .S1X   B11, A4
  11814B44  20412AD0            [!A0] BNOP    .S1    sub_11814BE8, 2  ; XREF OUT: 0x11814BE8:sub_11814BE8
  11814B48  62018301                  ADDKPC  .S2    loc_11814B4C, B3, 0  ; XREF OUT: 0x11814B4C:loc_11814B4C
loc_11814B4C:
  ; XREF IN: 0x11814B48(Code_Near_Jump)
  11814B4C  D81F3000                  MV      .L1X   B12, A0
  11814B50  21412AD0            [!A0] BNOP    .S1    sub_11814BE8, 2  ; XREF OUT: 0x11814BE8:sub_11814BE8
  11814B54  D81FAC06          ||      MV      .L1X   B11, A13
loc_11814B58:
  ; XREF IN: 0x11814B24(Code_Near_Jump)
  11814B58  D90F8000                  MV      .L1    A0, A1
  11814B5C  A01634C0          ||[A0]  MV      .S1X   B13, A0
  11814B60  58A30490            [!A1] MVK     .L1    1, A0
  11814B64  101100D0            [!A0] B       .S1    sub_11814BE8  ; XREF OUT: 0x11814BE8:sub_11814BE8
  11814B68  D80F2CC0            [A0]  MV      .L1    A11, A0
  11814B6C  6E6C                      NOP            4
