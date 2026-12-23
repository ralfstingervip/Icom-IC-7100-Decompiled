; ============================================================================
; Function: sub_FFF1FBF0
; Address:  0xFFF1FBF0 - 0xFFF1FC03 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FBF0:
  ; XREF IN: 0xFFF7F77C(Data_Offset)
  FFF1FBF0  FB2203FCF1FF      mov.l   #sub_FFF1FC03, r2  ; XREF OUT: 0xFFF1FC03:sub_FFF1FC03
  FFF1FBF6  6604              mov.l   #0, r4
  FFF1FBF8  754325            mov.l   #25h, r3 ; '%'
  FFF1FBFB  EF21              mov.l   r2, r1
  FFF1FBFD  3953F0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FC00  6641              mov.l   #4, r1
  FFF1FC02  02                rts
