; ============================================================================
; Function: sub_FFF49950
; Address:  0xFFF49950 - 0xFFF4995F (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF315D2 (sub_FFF315A4) [Code_Near_Call]
; ============================================================================

sub_FFF49950:
  ; XREF IN: 0xFFF315D2(Code_Near_Call)
  FFF49950  FB52AE390000      mov.l   #byte_39AE, r5  ; XREF OUT: 0x000039AE:byte_39AE
  FFF49956  F55612            btst    #6, 12h[r5].b
  FFF49959  FCDB52            scgeu.l r5
  FFF4995C  EF51              mov.l   r5, r1
  FFF4995E  02                rts
