; ============================================================================
; Function: sub_FFF4325D
; Address:  0xFFF4325D - 0xFFF4326B (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF414D1 (sub_FFF41339) [Code_Near_Call]
; ============================================================================

sub_FFF4325D:
  ; XREF IN: 0xFFF414D1(Code_Near_Call)
  FFF4325D  FB5269DB0000      mov.l   #byte_DB69, r5  ; XREF OUT: 0x0000DB69:byte_DB69
  FFF43263  F455              btst    #5, [r5].b
  FFF43265  FCDB52            scgeu.l r5
  FFF43268  EF51              mov.l   r5, r1
  FFF4326A  02                rts
