; ============================================================================
; Function: sub_FFF22D7A
; Address:  0xFFF22D7A - 0xFFF22D8D (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22D7A:
  ; XREF IN: 0xFFF7F5DC(Data_Offset)
  FFF22D7A  FB228D2DF2FF      mov.l   #sub_FFF22D8D, r2  ; XREF OUT: 0xFFF22D8D:sub_FFF22D8D
  FFF22D80  6604              mov.l   #0, r4
  FFF22D82  754325            mov.l   #25h, r3 ; '%'
  FFF22D85  EF21              mov.l   r2, r1
  FFF22D87  39C9BE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22D8A  6611              mov.l   #1, r1
  FFF22D8C  02                rts
