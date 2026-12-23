; ============================================================================
; Function: sub_FFF4A594
; Address:  0xFFF4A594 - 0xFFF4A59D (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65F4C (sub_FFF65F18) [Code_Near_Call]
; ============================================================================

sub_FFF4A594:
  ; XREF IN: 0xFFF65F4C(Code_Near_Call)
  FFF4A594  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF4A59A  A8C9              mov.l   0Ch[r4], r1
  FFF4A59C  02                rts
