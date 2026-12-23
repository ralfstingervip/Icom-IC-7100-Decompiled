; ============================================================================
; Function: sub_FFF22C71
; Address:  0xFFF22C71 - 0xFFF22C84 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22C71:
  ; XREF IN: 0xFFF7F4EC(Data_Offset)
  FFF22C71  FB22842CF2FF      mov.l   #sub_FFF22C84, r2  ; XREF OUT: 0xFFF22C84:sub_FFF22C84
  FFF22C77  6604              mov.l   #0, r4
  FFF22C79  754325            mov.l   #25h, r3 ; '%'
  FFF22C7C  EF21              mov.l   r2, r1
  FFF22C7E  39D2BF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22C81  6611              mov.l   #1, r1
  FFF22C83  02                rts
