; ============================================================================
; Function: sub_11815EC0
; Address:  0x11815EC0 - 0x11815F00 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x1180B72C (sub_1180B718) [Code_Near_Call]
; ============================================================================

sub_11815EC0:
  ; XREF IN: 0x1180B72C(Code_Near_Call)
  11815EC0  D90F100F                  MV      .L1    A4, A30
  11815EC4  A25D980F          ||      SHR     .S2X   A6, 2, B31
  11815EC8  DB0F100F                  MV      .L2    B4, B30
  11815ECC  A281FF0F          ||      ADD     .S2    -4, B31, B31
  11815ED0  01A00300                  SPLOOPD        1
  11815ED4  A203FC06          ||      MVC     .S2    B31, ILC
  11815ED8  E636F80F                  LDW     .D2    *B30++(4), B31
  11815EDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11815EE0  D81FFC0F                  MV      .L1X   B31, A31
  11815EE4  01400300                  SPKERNEL        0,0
  11815EE8  7436F80F          ||      STW     .D1    A31, *A30++(4)
  11815EEC  62A38C00                  BNOP    .S2    B3, 5
  11815EF0  00000000                  NOP
  11815EF4  00000000                  NOP
  11815EF8  00000000                  NOP
  11815EFC  00000000                  NOP
