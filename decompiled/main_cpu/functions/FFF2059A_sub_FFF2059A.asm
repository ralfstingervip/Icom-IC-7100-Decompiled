; ============================================================================
; Function: sub_FFF2059A
; Address:  0xFFF2059A - 0xFFF205AD (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2059A:
  ; XREF IN: 0xFFF7F3BC(Data_Offset)
  FFF2059A  FB22AD05F2FF      mov.l   #sub_FFF205AD, r2  ; XREF OUT: 0xFFF205AD:sub_FFF205AD
  FFF205A0  6604              mov.l   #0, r4
  FFF205A2  754325            mov.l   #25h, r3 ; '%'
  FFF205A5  EF21              mov.l   r2, r1
  FFF205A7  39A9E6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF205AA  6611              mov.l   #1, r1
  FFF205AC  02                rts
