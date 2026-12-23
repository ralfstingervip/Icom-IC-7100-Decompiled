; ============================================================================
; Function: sub_FFF21D5D
; Address:  0xFFF21D5D - 0xFFF21D65 (size=8 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF21D6D (sub_FFF21D6D) [Code_Near_Call]
; ============================================================================

sub_FFF21D5D:
  ; XREF IN: 0xFFF7F334(Data_Offset)
  FFF21D5D  6611              mov.l   #1, r1
  FFF21D5F  390E00            bsr.w   sub_FFF21D6D  ; XREF OUT: 0xFFF21D6D:sub_FFF21D6D
  FFF21D62  6601              mov.l   #0, r1
  FFF21D64  02                rts
