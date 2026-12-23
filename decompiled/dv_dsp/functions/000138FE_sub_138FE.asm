; ============================================================================
; Function: sub_138FE
; Address:  0x000138FE - 0x00013906 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0x000161E3 (sub_1619A) [Code_Near_Call]
;   <- 0x000163E6 (sub_1638A) [Code_Near_Call]
; ============================================================================

sub_138FE:
  ; XREF IN: 0x000161E3(Code_Near_Call), 0x000163E6(Code_Near_Call)
  000138FE  E6310100456F      mov     #1, *(#word_8ADE)  ; XREF OUT: 0x00008ADE:word_8ADE
  00013904  4804              ret
