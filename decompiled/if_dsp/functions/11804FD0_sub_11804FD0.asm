; ============================================================================
; Function: sub_11804FD0
; Address:  0x11804FD0 - 0x11804FE4 (size=20 bytes, chunks=1)
; Callees (1):
;   -> 0x118140C4 (sub_118140C4) [Code_Near_Call]
; ============================================================================

sub_11804FD0:
  11804FD0  F731                      STW     .D2    B3, *B15--(8)
  11804FD2  2706                      MVK     .L2    0, B4
  11804FD4  2312                      SET     .S2    B4, 16, 16, B4
  11804FD6  0216                      SHL     .S1    A4, 10h, A4
  11804FD8  92201E10          ||      CALLP   .S2    sub_118140C4, B3  ; XREF OUT: 0x118140C4:sub_118140C4
  11804FDC  000880E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11804FE0  F771                      LDW     .D2    *++B15(8), B3
  11804FE2  EFA1                      BNOP    .S2    B3, 5
