; ============================================================================
; Function: sub_FFF2398F
; Address:  0xFFF2398F - 0xFFF239A2 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2398F:
  ; XREF IN: 0xFFF7F5BC(Data_Offset)
  FFF2398F  FB22A239F2FF      mov.l   #sub_FFF239A2, r2  ; XREF OUT: 0xFFF239A2:sub_FFF239A2
  FFF23995  6604              mov.l   #0, r4
  FFF23997  754325            mov.l   #25h, r3 ; '%'
  FFF2399A  EF21              mov.l   r2, r1
  FFF2399C  39B4B2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2399F  6611              mov.l   #1, r1
  FFF239A1  02                rts
