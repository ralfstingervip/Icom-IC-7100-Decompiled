; ============================================================================
; Function: sub_14E7A
; Address:  0x00014E7A - 0x00014E87 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0x000146E7 (sub_1469B) [Code_Near_Call]
; ============================================================================

sub_14E7A:
  ; XREF IN: 0x000146E7(Code_Near_Call)
  00014E7A  EC31BE0047E0      amar    *(#word_8FC0), XAR3  ; XREF OUT: 0x00008FC0:word_8FC0
  00014E80  4C22              rpt     #22h
  00014E82  E66300            mov     #0, *AR3+
  00014E85  4804              ret
