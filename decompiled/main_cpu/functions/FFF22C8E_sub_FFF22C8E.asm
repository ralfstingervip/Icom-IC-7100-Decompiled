; ============================================================================
; Function: sub_FFF22C8E
; Address:  0xFFF22C8E - 0xFFF22CA1 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22C8E:
  ; XREF IN: 0xFFF7F4F4(Data_Offset)
  FFF22C8E  FB22A12CF2FF      mov.l   #sub_FFF22CA1, r2  ; XREF OUT: 0xFFF22CA1:sub_FFF22CA1
  FFF22C94  6604              mov.l   #0, r4
  FFF22C96  754325            mov.l   #25h, r3 ; '%'
  FFF22C99  EF21              mov.l   r2, r1
  FFF22C9B  39B5BF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22C9E  6611              mov.l   #1, r1
  FFF22CA0  02                rts
