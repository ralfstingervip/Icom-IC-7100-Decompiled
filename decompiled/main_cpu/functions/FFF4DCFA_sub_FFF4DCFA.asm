; ============================================================================
; Function: sub_FFF4DCFA
; Address:  0xFFF4DCFA - 0xFFF4DD08 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECFB (sub_FFF4ECED) [Code_Near_Call]
; ============================================================================

sub_FFF4DCFA:
  ; XREF IN: 0xFFF4ECFB(Code_Near_Call)
  FFF4DCFA  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4DD00  F457              btst    #7, [r5].b
  FFF4DD02  FCDB52            scgeu.l r5
  FFF4DD05  EF51              mov.l   r5, r1
  FFF4DD07  02                rts
