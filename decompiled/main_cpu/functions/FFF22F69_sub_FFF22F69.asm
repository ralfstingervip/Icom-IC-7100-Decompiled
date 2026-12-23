; ============================================================================
; Function: sub_FFF22F69
; Address:  0xFFF22F69 - 0xFFF22F7C (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22F69:
  ; XREF IN: 0xFFF7F614(Data_Offset)
  FFF22F69  FB227C2FF2FF      mov.l   #sub_FFF22F7C, r2  ; XREF OUT: 0xFFF22F7C:sub_FFF22F7C
  FFF22F6F  6604              mov.l   #0, r4
  FFF22F71  754325            mov.l   #25h, r3 ; '%'
  FFF22F74  EF21              mov.l   r2, r1
  FFF22F76  39DABC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22F79  6611              mov.l   #1, r1
  FFF22F7B  02                rts
