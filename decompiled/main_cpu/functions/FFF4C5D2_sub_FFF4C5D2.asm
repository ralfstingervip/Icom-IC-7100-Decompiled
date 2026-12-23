; ============================================================================
; Function: sub_FFF4C5D2
; Address:  0xFFF4C5D2 - 0xFFF4C5E1 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B620 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B95E (sub_FFF2B8AD) [Code_Near_Call]
; ============================================================================

sub_FFF4C5D2:
  ; XREF IN: 0xFFF2B620(Code_Near_Call), 0xFFF2B95E(Code_Near_Call)
  FFF4C5D2  FB52FA390000      mov.l   #byte_39FA, r5  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C5D8  F55696            btst    #6, 96h[r5].b
  FFF4C5DB  FCDB52            scgeu.l r5
  FFF4C5DE  EF51              mov.l   r5, r1
  FFF4C5E0  02                rts
