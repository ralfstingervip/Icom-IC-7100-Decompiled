; ============================================================================
; Function: sub_FFF5583B
; Address:  0xFFF5583B - 0xFFF55843 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF557C1 (sub_FFF557AE) [Code_Near_Jump]
; ============================================================================

sub_FFF5583B:
  FFF5583B  F50601            btst    #6, 1[sp].b
  FFF5583E  FCDB52            scgeu.l r5
loc_FFF55841:
  ; XREF IN: 0xFFF557C1(Code_Near_Jump)
  FFF55841  EF57              mov.l   r5, r7
