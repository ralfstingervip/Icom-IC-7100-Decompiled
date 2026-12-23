; ============================================================================
; Function: sub_FFF6FDFE
; Address:  0xFFF6FDFE - 0xFFF6FE0C (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7022D (sub_FFF701FA) [Code_Near_Call]
; ============================================================================

sub_FFF6FDFE:
  ; XREF IN: 0xFFF7022D(Code_Near_Call)
  FFF6FDFE  FB52682A0000      mov.l   #byte_2A68, r5  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FE04  F457              btst    #7, [r5].b
  FFF6FE06  FCDB52            scgeu.l r5
  FFF6FE09  EF51              mov.l   r5, r1
  FFF6FE0B  02                rts
