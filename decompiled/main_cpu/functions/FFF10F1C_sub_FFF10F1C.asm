; ============================================================================
; Function: sub_FFF10F1C
; Address:  0xFFF10F1C - 0xFFF10F2B (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A9FA (sub_FFF6A9F6) [Code_Near_Call]
; ============================================================================

sub_FFF10F1C:
  ; XREF IN: 0xFFF6A9FA(Code_Near_Call)
  FFF10F1C  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF10F22  F55705            btst    #7, 5[r5].b
  FFF10F25  FCDB52            scgeu.l r5
  FFF10F28  EF51              mov.l   r5, r1
  FFF10F2A  02                rts
