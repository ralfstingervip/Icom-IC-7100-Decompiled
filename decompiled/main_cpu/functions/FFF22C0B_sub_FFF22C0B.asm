; ============================================================================
; Function: sub_FFF22C0B
; Address:  0xFFF22C0B - 0xFFF22C1E (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22C0B:
  ; XREF IN: 0xFFF7F474(Data_Offset)
  FFF22C0B  FB221E2CF2FF      mov.l   #sub_FFF22C1E, r2  ; XREF OUT: 0xFFF22C1E:sub_FFF22C1E
  FFF22C11  6604              mov.l   #0, r4
  FFF22C13  754325            mov.l   #25h, r3 ; '%'
  FFF22C16  EF21              mov.l   r2, r1
  FFF22C18  3938C0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22C1B  6611              mov.l   #1, r1
  FFF22C1D  02                rts
