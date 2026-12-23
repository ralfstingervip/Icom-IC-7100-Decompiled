; ============================================================================
; Function: sub_11803EF0
; Address:  0x11803EF0 - 0x11803F30 (size=64 bytes, chunks=1)
; Callees (1):
;   -> 0x11814F80 (sub_11814F80) [Code_Near_Call]
; ============================================================================

sub_11803EF0:
  11803EF0  F731                      STW     .D2    B3, *B15--(8)
  11803EF2  4692                      MV      .L1X   B4, A4
  11803EF4  12142210                  CALLP   .S2    sub_11814F80, B3  ; XREF OUT: 0x11814F80:sub_11814F80
  11803EF8  A607                      MVK     .L1    0, A7
  11803EFA  2607                      MVK     .L1    0, A6
  11803EFC  0020E0EA          .fphead n, l, W, BU, nobr, nosat, 1010111b
  11803F00  6812A003          ||      MVKH    .S1    40240000h, A7
  11803F04  B0851802                  MPYSPDP .M1    A4, A7:A6, A5:A4
  11803F08  2AE1FA02                  MVK     .S2    0FFFFF5C2h, B5
  11803F0C  2A7B1402                  MVK     .S2    28F6h, B4
  11803F10  6AF89F02                  MVKH    .S2    3FF00000h, B5
  11803F14  6AAE4702                  MVKH    .S2    8F5C0000h, B4
  11803F18  00400000                  NOP            3
  11803F1C  02971002                  MPYDP   .M2X   B5:B4, B5:B4, B5:B4
  11803F20  00000100                  NOP            9
  11803F24  3A811402                  DPSP    .L2    B5:B4, B4
  11803F28  6E6C                      NOP            4
  11803F2A  4692                      MV      .L1X   B4, A4
  11803F2C  F771                      LDW     .D2    *++B15(8), B3
  11803F2E  EFA1                      BNOP    .S2    B3, 5
