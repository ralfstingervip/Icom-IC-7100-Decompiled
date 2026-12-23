; ============================================================================
; Function: sub_1180B664
; Address:  0x1180B664 - 0x1180B718 (size=180 bytes, chunks=1)
; Callers (1):
;   <- 0x1180E164 (sub_1180DAC0) [Code_Near_Call]
; Callees (2):
;   -> 0x1180B534 (sub_1180B534) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_1180B664:
  ; XREF IN: 0x1180E164(Code_Near_Call)
  1180B664  7735                      STW     .D2    B10, *B15--(8)
  1180B666  F731                      STW     .D2    B3, *B15--(8)
  1180B668  7725                      STW     .D2    A10, *B15--(8)
  1180B66A  4746                      MV      .L2    B4, B10
  1180B66C  D80F1005          ||      MV      .L1    A4, A10
  1180B670  2912B001                  MVK     .S1    6024h, A3
  1180B674  2A4A4502          ||      MVK     .S2    0FFFF8A94h, B4
  1180B678  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816024:unk_11816024
  1180B67C  2000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  1180B680  64028C02                  LDW     .D1    *A3, A5
  1180B684  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818A94:unk_11818A94
  1180B688  5D10                      LDW     .D2    *B4, B5
  1180B68A  6E2C                      NOP            2
  1180B68C  081C1702                  EXTU    .S1    A5, 24, 28, A4
  1180B690  58EF9501                  AND     .L1    15, A5, A3
  1180B694  A3819002                  ADD     .S2    4, B4, B5
  1180B698  7ABA1000          ||      CMPEQ   .L2X   B5, A4, B0
  1180B69C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180B6A0  E6029422            [B0]  LDW     .D2    *B5, B5
  1180B6A4  58EF9531            [!B0] AND     .L1    15, A5, A3
  1180B6A8  66C8                [!B0] MVK     .L1    0, A0
  1180B6AA  6E2C                      NOP            2
  1180B6AC  787A1420            [B0]  CMPEQ   .L1X   A3, B5, A0
  1180B6B0  20A114C0            [A0]  BNOP    .S1    loc_1180B6C8, 5  ; XREF OUT: 0x1180B6C8:loc_1180B6C8
  1180B6B4  4500                      STW     .D2    A4, *B4
  1180B6B6  3520                      STW     .D2    A3, *B4(4)
  1180B6B8  90D2FF0F                  B       .S1    sub_1180B534  ; XREF OUT: 0x1180B534:sub_1180B534
  1180B6BC  000080E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  1180B6C0  62618201                  ADDKPC  .S2    loc_1180B6C8, B3, 3  ; XREF OUT: 0x1180B6C8:loc_1180B6C8
  1180B6C4  D80F2802                  MV      .L1    A10, A4
loc_1180B6C8:
  ; XREF IN: 0x1180B6B0(Code_Near_Jump), 0x1180B6C0(Code_Near_Jump)
  1180B6C8  6422A901                  LDW     .D1    *A10(24h), A3
  1180B6CC  58A38002                  MVK     .L1    0, A5
  1180B6D0  6864A102                  MVKH    .S1    42C80000h, A5
  1180B6D4  6E2C                      NOP            2
  1180B6D6  B005                      ADD     .L1    8, A3, A3
  1180B6D8  64020C02                  LDW     .D1    *A3, A4
  1180B6DC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180B6E0  00600000                  NOP            4
  1180B6E4  608E1400                  CMPGTSP .S1    A4, A5, A0
  1180B6E8  58A300C2            [A0]  MVK     .L1    0, A4
  1180B6EC  74020CC2            [A0]  STW     .D1    A4, *A3
  1180B6F0  6422A9C1            [A0]  LDW     .D1    *A10(24h), A3
  1180B6F4  74620CC2            [A0]  STW     .D1    A4, *A3(0Ch)
  1180B6F8  9029EA0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180B6FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180B700  D80F2802                  MV      .L1    A10, A4
  1180B704  62418301                  ADDKPC  .S2    loc_1180B70C, B3, 2  ; XREF OUT: 0x1180B70C:loc_1180B70C
  1180B708  DA0F2802                  MV      .L2    B10, B4
loc_1180B70C:
  ; XREF IN: 0x1180B704(Code_Near_Jump)
  1180B70C  7765                      LDW     .D2    *++B15(8), A10
  1180B70E  F771                      LDW     .D2    *++B15(8), B3
  1180B710  6E4C                      NOP            3
  1180B712  7775                      LDW     .D2    *++B15(8), B10
  1180B714  62A38C00                  BNOP    .S2    B3, 5
