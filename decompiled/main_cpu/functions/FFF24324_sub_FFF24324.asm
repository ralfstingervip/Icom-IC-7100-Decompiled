; ============================================================================
; Function: sub_FFF24324
; Address:  0xFFF24324 - 0xFFF24337 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF24324:
  ; XREF IN: 0xFFF7FA0C(Data_Offset)
  FFF24324  FB221043F2FF      mov.l   #sub_FFF24310, r2  ; XREF OUT: 0xFFF24310:sub_FFF24310
  FFF2432A  6604              mov.l   #0, r4
  FFF2432C  754325            mov.l   #25h, r3 ; '%'
  FFF2432F  EF21              mov.l   r2, r1
  FFF24331  391FA9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF24334  6641              mov.l   #4, r1
  FFF24336  02                rts
