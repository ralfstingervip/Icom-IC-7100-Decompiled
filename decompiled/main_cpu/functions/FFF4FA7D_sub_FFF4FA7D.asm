; ============================================================================
; Function: sub_FFF4FA7D
; Address:  0xFFF4FA7D - 0xFFF4FA86 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF12169 (sub_FFF12159) [Code_Near_Call]
; ============================================================================

sub_FFF4FA7D:
  ; XREF IN: 0xFFF12169(Code_Near_Call)
  FFF4FA7D  FB52483F0000      mov.l   #byte_3F48, r5  ; XREF OUT: 0x00003F48:byte_3F48
  FFF4FA83  EC51              mov.l   [r5], r1
  FFF4FA85  02                rts
