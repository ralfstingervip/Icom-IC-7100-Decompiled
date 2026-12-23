; ============================================================================
; Function: sub_FFF125CA
; Address:  0xFFF125CA - 0xFFF125D9 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18C80 (sub_FFF18C80) [Code_Near_Jump]
; ============================================================================

sub_FFF125CA:
  ; XREF IN: 0xFFF18C80(Code_Near_Jump)
  FFF125CA  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF125D0  F55207            btst    #2, 7[r5].b
  FFF125D3  FCDB52            scgeu.l r5
  FFF125D6  EF51              mov.l   r5, r1
  FFF125D8  02                rts
