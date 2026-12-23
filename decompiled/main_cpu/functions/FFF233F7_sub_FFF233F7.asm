; ============================================================================
; Function: sub_FFF233F7
; Address:  0xFFF233F7 - 0xFFF2340A (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF233F7:
  ; XREF IN: 0xFFF7F8BC(Data_Offset)
  FFF233F7  FB220A34F2FF      mov.l   #sub_FFF2340A, r2  ; XREF OUT: 0xFFF2340A:sub_FFF2340A
  FFF233FD  6604              mov.l   #0, r4
  FFF233FF  754325            mov.l   #25h, r3 ; '%'
  FFF23402  EF21              mov.l   r2, r1
  FFF23404  394CB8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23407  6641              mov.l   #4, r1
  FFF23409  02                rts
