; ============================================================================
; Function: sub_FFF6EBE2
; Address:  0xFFF6EBE2 - 0xFFF6EBF0 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F280 (sub_FFF6F26B) [Code_Near_Call]
; ============================================================================

sub_FFF6EBE2:
  ; XREF IN: 0xFFF6F280(Code_Near_Call)
  FFF6EBE2  FB52A0260000      mov.l   #byte_26A0, r5  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6EBE8  F457              btst    #7, [r5].b
  FFF6EBEA  FCDB52            scgeu.l r5
  FFF6EBED  EF51              mov.l   r5, r1
  FFF6EBEF  02                rts
