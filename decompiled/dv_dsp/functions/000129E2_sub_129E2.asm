; ============================================================================
; Function: sub_129E2
; Address:  0x000129E2 - 0x00012A04 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x00014AF0 (sub_14AE7) [Code_Near_Call]
; ============================================================================

sub_129E2:
  ; XREF IN: 0x00014AF0(Code_Near_Call)
  000129E2  EC31BE018000      amar    *(#word_30000), XAR3  ; XREF OUT: 0x00030000:word_30000
  000129E8  E66D000CAC        mov     #0, *AR3(#0CACh)
  000129ED  EC61AE            amar    *AR3, XAR2
  000129F0  B44F0086          amar    *+AR2(#86h)
  000129F4  4C65              rpt     #65h
  000129F6  E64300            mov     #0, *AR2+
  000129F9  B46F01D0          amar    *+AR3(#1D0h)
  000129FD  4C07              rpt     #7
  000129FF  E66300            mov     #0, *AR3+
  00012A02  4804              ret
