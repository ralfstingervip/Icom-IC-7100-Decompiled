; ============================================================================
; Function: sub_FFF0F30B
; Address:  0xFFF0F30B - 0xFFF0F31F (size=20 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF0F30B:
  ; XREF IN: 0xFFF7F584(Data_Offset)
  FFF0F30B  FB221FF3F0FF      mov.l   #sub_FFF0F31F, r2  ; XREF OUT: 0xFFF0F31F:sub_FFF0F31F
  FFF0F311  6604              mov.l   #0, r4
  FFF0F313  754325            mov.l   #25h, r3 ; '%'
  FFF0F316  EF21              mov.l   r2, r1
  FFF0F318  0538F900          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF0F31C  6611              mov.l   #1, r1
  FFF0F31E  02                rts
