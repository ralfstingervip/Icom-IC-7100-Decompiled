; ============================================================================
; Function: sub_FFF22F2B
; Address:  0xFFF22F2B - 0xFFF22F3E (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22F2B:
  ; XREF IN: 0xFFF7F604(Data_Offset)
  FFF22F2B  FB223E2FF2FF      mov.l   #sub_FFF22F3E, r2  ; XREF OUT: 0xFFF22F3E:sub_FFF22F3E
  FFF22F31  6604              mov.l   #0, r4
  FFF22F33  754325            mov.l   #25h, r3 ; '%'
  FFF22F36  EF21              mov.l   r2, r1
  FFF22F38  3918BD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22F3B  6611              mov.l   #1, r1
  FFF22F3D  02                rts
