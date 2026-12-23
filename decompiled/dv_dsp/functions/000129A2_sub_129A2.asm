; ============================================================================
; Function: sub_129A2
; Address:  0x000129A2 - 0x000129BC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000146DE (sub_1469B) [Code_Near_Call]
; ============================================================================

sub_129A2:
  ; XREF IN: 0x000146DE(Code_Near_Call)
  000129A2  EC31BE018000      amar    *(#word_30000), XAR3  ; XREF OUT: 0x00030000:word_30000
  000129A8  EC61AE            amar    *AR3, XAR2
  000129AB  B44F0B67          amar    *+AR2(#0B67h)
  000129AF  0C0144            rpt     #144h
  000129B2  E64300            mov     #0, *AR2+
  000129B5  4C85              rpt     #85h
  000129B7  E66300            mov     #0, *AR3+
  000129BA  4804              ret
