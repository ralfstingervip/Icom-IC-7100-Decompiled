; ============================================================================
; Function: sub_FFF23673
; Address:  0xFFF23673 - 0xFFF23686 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23673:
  ; XREF IN: 0xFFF7F65C(Data_Offset)
  FFF23673  FB228636F2FF      mov.l   #sub_FFF23686, r2  ; XREF OUT: 0xFFF23686:sub_FFF23686
  FFF23679  6604              mov.l   #0, r4
  FFF2367B  754325            mov.l   #25h, r3 ; '%'
  FFF2367E  EF21              mov.l   r2, r1
  FFF23680  39D0B5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23683  6611              mov.l   #1, r1
  FFF23685  02                rts
