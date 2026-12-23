; ============================================================================
; Function: sub_FFF0E45D
; Address:  0xFFF0E45D - 0xFFF0E46C (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A29E (sub_FFF6A226) [Code_Near_Call]
; ============================================================================

sub_FFF0E45D:
  ; XREF IN: 0xFFF6A29E(Code_Near_Call)
  FFF0E45D  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0E463  F55112            btst    #1, 12h[r5].b
  FFF0E466  FCDB52            scgeu.l r5
  FFF0E469  EF51              mov.l   r5, r1
  FFF0E46B  02                rts
