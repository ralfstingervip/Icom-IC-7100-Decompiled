; ============================================================================
; Function: sub_FFF4F9C9
; Address:  0xFFF4F9C9 - 0xFFF4F9D2 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28B13 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF4BA20 (sub_FFF4B9FF) [Code_Near_Call]
; ============================================================================

sub_FFF4F9C9:
  ; XREF IN: 0xFFF28B13(Code_Near_Call), 0xFFF4BA20(Code_Near_Call)
  FFF4F9C9  FB522C3F0000      mov.l   #byte_3F2C, r5  ; XREF OUT: 0x00003F2C:byte_3F2C
  FFF4F9CF  EC51              mov.l   [r5], r1
  FFF4F9D1  02                rts
