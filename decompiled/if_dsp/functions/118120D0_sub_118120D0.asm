; ============================================================================
; Function: sub_118120D0
; Address:  0x118120D0 - 0x11812148 (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0x11811F92 (dsp_init) [Code_Near_Call]
; Callees (2):
;   -> 0x11812148 (sub_11812148) [Code_Near_Call]
;   -> 0x11812238 (sub_11812238) [Code_Near_Call]
; ============================================================================

sub_118120D0:
  ; XREF IN: 0x11811F92(Code_Near_Call)
  118120D0  F731                      STW     .D2    B3, *B15--(8)
  118120D2  9B08                      CALLP   .S2    sub_11812148, B3  ; XREF OUT: 0x11812148:sub_11812148
  118120D4  2606              ||      MVK     .L1    0, A4
  118120D6  2706              ||      MVK     .L2    0, B4
  118120D8  6E0C              ||      NOP
  118120DA  6E0C              ||      NOP
  118120DC  009E00EF          .fphead n, l, W, BU, br, nosat, 1111000b
  118120E0  130D0010                  CALLP   .S2    sub_11812148, B3  ; XREF OUT: 0x11812148:sub_11812148
  118120E4  59A30002          ||      MVK     .L1    0, A4
  118120E8  5AA30402          ||      MVK     .L2    1, B4
  118120EC  130D0010                  CALLP   .S2    sub_11812148, B3  ; XREF OUT: 0x11812148:sub_11812148
  118120F0  59A30002          ||      MVK     .L1    0, A4
  118120F4  5BA31002          ||      MVK     .L2    4, B4
  118120F8  01000000          ||      NOP
  118120FC  00000000          ||      NOP
  11812100  13090010                  CALLP   .S2    sub_11812148, B3  ; XREF OUT: 0x11812148:sub_11812148
  11812104  59A30002          ||      MVK     .L1    0, A4
  11812108  5AA32C02          ||      MVK     .L2    11, B4
  1181210C  13090010                  CALLP   .S2    sub_11812148, B3  ; XREF OUT: 0x11812148:sub_11812148
  11812110  59A30002          ||      MVK     .L1    0, A4
  11812114  5BA33002          ||      MVK     .L2    12, B4
  11812118  01000000          ||      NOP
  1181211C  00000000          ||      NOP
  11812120  9B11                      CALLP   .S2    sub_11812238, B3  ; XREF OUT: 0x11812238:sub_11812238
  11812122  2606              ||      MVK     .L1    0, A4
  11812124  2766              ||      MVK     .L2    3, B4
  11812126  9B11                      CALLP   .S2    sub_11812238, B3  ; XREF OUT: 0x11812238:sub_11812238
  11812128  2606              ||      MVK     .L1    0, A4
  1181212A  27E6              ||      MVK     .L2    7, B4
  1181212C  9B11                      CALLP   .S2    sub_11812238, B3  ; XREF OUT: 0x11812238:sub_11812238
  1181212E  2606              ||      MVK     .L1    0, A4
  11812130  270E              ||      MVK     .L2    8, B4
  11812132  9B11                      CALLP   .S2    sub_11812238, B3  ; XREF OUT: 0x11812238:sub_11812238
  11812134  2606              ||      MVK     .L1    0, A4
  11812136  276E              ||      MVK     .L2    11, B4
  11812138  135A                      MVK     .S2    26, B4
  1181213A  9B11                      CALLP   .S2    sub_11812238, B3  ; XREF OUT: 0x11812238:sub_11812238
  1181213C  DBA6E0EF          .fphead n, l, W, BU, br, nosat, 1111111b
  11812140  2606              ||      MVK     .L1    0, A4
  11812142  F771                      LDW     .D2    *++B15(8), B3
  11812144  6E6C                      NOP            4
  11812146  EFA1                      BNOP    .S2    B3, 5
