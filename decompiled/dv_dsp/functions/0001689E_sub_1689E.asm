; ============================================================================
; Function: sub_1689E
; Address:  0x0001689E - 0x000168AC (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x0001619C (sub_1619A) [Code_Near_Call]
; ============================================================================

sub_1689E:
  ; XREF IN: 0x0001619C(Code_Near_Call)
  0001689E  EC31BE015B1C      amar    *(#word_2B638), XAR3  ; XREF OUT: 0x0002B638:word_2B638
  000168A4  0C0C04            rpt     #0C04h
  000168A7  E66300            mov     #0, *AR3+
  000168AA  4804              ret
