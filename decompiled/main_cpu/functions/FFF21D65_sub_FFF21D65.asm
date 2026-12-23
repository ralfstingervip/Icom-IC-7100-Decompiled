; ============================================================================
; Function: sub_FFF21D65
; Address:  0xFFF21D65 - 0xFFF21D6D (size=8 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF21D6D (sub_FFF21D6D) [Code_Near_Call]
; ============================================================================

sub_FFF21D65:
  ; XREF IN: 0xFFF7F33C(Data_Offset)
  FFF21D65  6601              mov.l   #0, r1
  FFF21D67  390600            bsr.w   sub_FFF21D6D  ; XREF OUT: 0xFFF21D6D:sub_FFF21D6D
  FFF21D6A  6601              mov.l   #0, r1
  FFF21D6C  02                rts
