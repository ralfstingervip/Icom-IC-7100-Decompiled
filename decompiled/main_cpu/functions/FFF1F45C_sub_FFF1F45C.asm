; ============================================================================
; Function: sub_FFF1F45C
; Address:  0xFFF1F45C - 0xFFF1F46F (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F45C:
  ; XREF IN: 0xFFF7F69C(Data_Offset)
  FFF1F45C  FB226FF4F1FF      mov.l   #sub_FFF1F46F, r2  ; XREF OUT: 0xFFF1F46F:sub_FFF1F46F
  FFF1F462  6604              mov.l   #0, r4
  FFF1F464  754325            mov.l   #25h, r3 ; '%'
  FFF1F467  EF21              mov.l   r2, r1
  FFF1F469  39E7F7            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F46C  6611              mov.l   #1, r1
  FFF1F46E  02                rts
