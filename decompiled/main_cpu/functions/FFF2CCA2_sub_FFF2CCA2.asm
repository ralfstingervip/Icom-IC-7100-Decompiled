; ============================================================================
; Function: sub_FFF2CCA2
; Address:  0xFFF2CCA2 - 0xFFF2CCAF (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2CD87 (sub_FFF2CD5F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Jump]
; ============================================================================

sub_FFF2CCA2:
  ; XREF IN: 0xFFF2CD87(Code_Near_Call)
  FFF2CCA2  5B24              movu.b  r2, r4
  FFF2CCA4  754317            mov.l   #17h, r3
  FFF2CCA7  6602              mov.l   #0, r2
  FFF2CCA9  5B11              movu.b  r1, r1
  FFF2CCAB  04BEE0FE          bra.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
