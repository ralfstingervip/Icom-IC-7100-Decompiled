; ============================================================================
; Function: sub_FFF22C37
; Address:  0xFFF22C37 - 0xFFF22C4A (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22C37:
  ; XREF IN: 0xFFF7F4DC(Data_Offset)
  FFF22C37  FB224A2CF2FF      mov.l   #sub_FFF22C4A, r2  ; XREF OUT: 0xFFF22C4A:sub_FFF22C4A
  FFF22C3D  6604              mov.l   #0, r4
  FFF22C3F  754325            mov.l   #25h, r3 ; '%'
  FFF22C42  EF21              mov.l   r2, r1
  FFF22C44  390CC0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22C47  6611              mov.l   #1, r1
  FFF22C49  02                rts
