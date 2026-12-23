; ============================================================================
; Function: sub_FFF22F48
; Address:  0xFFF22F48 - 0xFFF22F5B (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22F48:
  ; XREF IN: 0xFFF7F60C(Data_Offset)
  FFF22F48  FB225B2FF2FF      mov.l   #off_FFF22F5B, r2  ; XREF OUT: 0xFFF22F5B:off_FFF22F5B
  FFF22F4E  6604              mov.l   #0, r4
  FFF22F50  754325            mov.l   #25h, r3 ; '%'
  FFF22F53  EF21              mov.l   r2, r1
  FFF22F55  39FBBC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22F58  6611              mov.l   #1, r1
  FFF22F5A  02                rts
