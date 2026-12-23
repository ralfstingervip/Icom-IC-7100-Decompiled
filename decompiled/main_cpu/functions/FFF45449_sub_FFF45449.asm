; ============================================================================
; Function: sub_FFF45449
; Address:  0xFFF45449 - 0xFFF45457 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43E7F (sub_FFF43DFA) [Code_Near_Call]
; ============================================================================

sub_FFF45449:
  ; XREF IN: 0xFFF43E7F(Code_Near_Call)
  FFF45449  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF4544F  F452              btst    #2, [r5].b
  FFF45451  FCDB52            scgeu.l r5
  FFF45454  EF51              mov.l   r5, r1
  FFF45456  02                rts
