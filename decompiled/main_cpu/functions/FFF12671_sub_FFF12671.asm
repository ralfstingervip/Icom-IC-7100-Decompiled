; ============================================================================
; Function: sub_FFF12671
; Address:  0xFFF12671 - 0xFFF12680 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19767 (sub_FFF19765) [Code_Near_Call]
; ============================================================================

sub_FFF12671:
  ; XREF IN: 0xFFF19767(Code_Near_Call)
  FFF12671  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12677  F55203            btst    #2, 3[r5].b
  FFF1267A  FCDB52            scgeu.l r5
  FFF1267D  EF51              mov.l   r5, r1
  FFF1267F  02                rts
