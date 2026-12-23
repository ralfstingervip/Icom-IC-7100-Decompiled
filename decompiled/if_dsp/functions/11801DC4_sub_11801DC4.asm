; ============================================================================
; Function: sub_11801DC4
; Address:  0x11801DC4 - 0x11801DEC (size=40 bytes, chunks=1)
; ============================================================================

sub_11801DC4:
  11801DC4  2812B001                  MVK     .S1    6024h, A3
  11801DC8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816024:unk_11816024
  11801DCC  64028C01                  LDW     .D1    *A3, A3
  11801DD0  08188D01                  EXTU    .S1    A3, 8, 24, A3
  11801DD4  D84B0D00                  CMPLTU  .L1    0Ah, A3, A0
  11801DD8  58A3A8C1            [A0]  MVK     .L1    10, A3
  11801DDC  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11801DE0  28241402                  MVK     .S1    2848h, A4
  11801DE4  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11822848:flt_11822848
  11801DE8  4C64                      LDW     .D1    *A4[A3], A4
  11801DEA  EFA1                      BNOP    .S2    B3, 5
