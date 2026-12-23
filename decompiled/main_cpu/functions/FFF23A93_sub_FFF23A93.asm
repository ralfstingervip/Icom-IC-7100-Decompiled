; ============================================================================
; Function: sub_FFF23A93
; Address:  0xFFF23A93 - 0xFFF23AA6 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23A93:
  ; XREF IN: 0xFFF7FA3C(Data_Offset)
  FFF23A93  FB22A63AF2FF      mov.l   #sub_FFF23AA6, r2  ; XREF OUT: 0xFFF23AA6:sub_FFF23AA6
  FFF23A99  6604              mov.l   #0, r4
  FFF23A9B  754325            mov.l   #25h, r3 ; '%'
  FFF23A9E  EF21              mov.l   r2, r1
  FFF23AA0  39B0B1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23AA3  6641              mov.l   #4, r1
  FFF23AA5  02                rts
