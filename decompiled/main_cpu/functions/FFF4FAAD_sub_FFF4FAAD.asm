; ============================================================================
; Function: sub_FFF4FAAD
; Address:  0xFFF4FAAD - 0xFFF4FAB6 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1190E (sub_FFF110E6) [Code_Near_Call]
; ============================================================================

sub_FFF4FAAD:
  ; XREF IN: 0xFFF1190E(Code_Near_Call)
  FFF4FAAD  FB52C43F0000      mov.l   #byte_3FC4, r5  ; XREF OUT: 0x00003FC4:byte_3FC4
  FFF4FAB3  EC51              mov.l   [r5], r1
  FFF4FAB5  02                rts
