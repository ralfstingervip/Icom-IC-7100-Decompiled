; ============================================================================
; Function: sub_140A4
; Address:  0x000140A4 - 0x000140B2 (size=14 bytes, chunks=1)
; Callers (4):
;   <- 0x000140FE (sub_140ED) [Code_Near_Call]
;   <- 0x00014427 (sub_14425) [Code_Near_Call]
;   <- 0x00014483 (sub_14466) [Code_Near_Call]
;   <- 0x000144BA (sub_144B0) [Code_Near_Call]
; ============================================================================

sub_140A4:
  ; XREF IN: 0x000140FE(Code_Near_Call), 0x00014427(Code_Near_Call), 0x00014483(Code_Near_Call), 0x000144BA(Code_Near_Call)
  000140A4  EC31BE002986      amar    *(#word_530C), XAR3  ; XREF OUT: 0x0000530C:word_530C
  000140AA  0C0286            rpt     #286h
  000140AD  E66300            mov     #0, *AR3+
  000140B0  4804              ret
