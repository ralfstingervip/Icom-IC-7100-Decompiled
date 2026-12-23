; ============================================================================
; Function: sub_11815AA0
; Address:  0x11815AA0 - 0x11815B40 (size=160 bytes, chunks=1)
; Callers (5):
;   <- 0x1181475C (sub_11814600) [Code_Near_Call]
;   <- 0x118147A0 (sub_11814600) [Code_Near_Call]
;   <- 0x118147D0 (sub_11814600) [Code_Near_Call]
;   <- 0x11814814 (sub_11814600) [Code_Near_Call]
;   <- 0x11814D4C (sub_11814C20) [Code_Near_Call]
; ============================================================================

sub_11815AA0:
  ; XREF IN: 0x1181475C(Code_Near_Call), 0x118147A0(Code_Near_Call), 0x118147D0(Code_Near_Call), 0x11814814(Code_Near_Call), 0x11814D4C(Code_Near_Call)
  11815AA0  2850E604                  MVK     .S1    0FFFFCCA0h, A9
  11815AA4  E8C08804                  MVKH    .S1    11810000h, A9  ; XREF OUT: 0x1181CCA0:off_1181CCA0
  11815AA8  64022404                  LDW     .D1    *A9, A8
  11815AAC  2706                      MVK     .L2    0, B4
  11815AAE  A605                      MVK     .L1    0, A3
  11815AB0  460A                      MV      .L1    A4, A16
  11815AB2  6E0C                      NOP
  11815AB4  0604                      MV      .L1    A8, A0
  11815AB6  46A0                      MV      .L1    A0, A5
  11815AB8  202148D0          ||[!A0] BNOP    .S1    loc_11815B30, 1  ; XREF OUT: 0x11815B30:loc_11815B30
  11815ABC  000800E7          .fphead n, l, W, BU, nobr, nosat, 0111000b
  11815AC0  640214C2            [A0]  LDW     .D1    *A5, A4
  11815AC4  6402C0C3            [A0]  LDW     .D1    *A16, A7
  11815AC8  740224D8            [!A0] STW     .D1    A16, *A9
  11815ACC  7422C0D1            [!A0] STW     .D1    A3, *A16(4)
  11815AD0  01400010                  DINT
  11815AD4  46D2              ||      MV      .L1X   B4, A6
  11815AD6  4660                      MV      .L1    A0, A3
  11815AD8  F88B1C00                  CMPLTU  .L1    A4, A7, A0
  11815ADC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
loc_11815AE0:
  ; XREF IN: 0x11815AF0(Code_Near_Jump)
  11815AE0  D80F0CC3            [A0]  MV      .L1    A3, A6
  11815AE4  642298C2            [A0]  LDW     .D1    *A6(4), A5
  11815AE8  6E6C                      NOP            4
  11815AEA  CE22                      MV      .S1    A5, A1
  11815AEC  58A380D0            [!A0] MVK     .L1    0, A1
  11815AF0  23610080            [A1]  BNOP    .S2    loc_11815AE0, 3  ; XREF OUT: 0x11815AE0:loc_11815AE0
  11815AF4  64021482          ||[A1]  LDW     .D1    *A5, A4
  11815AF8  C662                      MV      .L1    A5, A3
  11815AFA  C88F                      CMPLTU  .L1    A4, A7, A0
  11815AFC  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11815B00  C602                      MV      .L1    A5, A0
  11815B02  4713              ||      MV      .L2X   A6, B0
  11815B04  6768                [!A0] MVK     .L2    1, B0
  11815B06  4733                      MV      .L2X   A6, B1
  11815B08  74224034          ||[!B0] STW     .D1    A8, *A16(4)
  11815B0C  75022438            [!B0] STW     .D1    A16, *A9
  11815B10  E748              ||[!A0] MVK     .L2    0, B1
  11815B12  4793                      MV      .L2X   A6, B4
  11815B14  74224040          ||[B1]  STW     .D1    A0, *A16(4)
  11815B18  F42210D8            [!A0] STW     .D2    A16, *B4(4)
  11815B1C  090260E2          .fphead n, l, W, BU, nobr, nosat, 0010011b
  11815B20  F5221048            [B1]  STW     .D2    A16, *B4(4)
  11815B24  58A38001          ||      MVK     .L1    0, A3
  11815B28  7522C0D1            [!A0] STW     .D1    A3, *A16(4)
  11815B2C  00600010          ||      RINT
loc_11815B30:
  ; XREF IN: 0x11815AB8(Code_Near_Jump)
  11815B30  62A38C00                  BNOP    .S2    B3, 5
  11815B34  00000000                  NOP
  11815B38  00000000                  NOP
  11815B3C  00000000                  NOP
