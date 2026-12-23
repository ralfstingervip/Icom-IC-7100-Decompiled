; ============================================================================
; Function: sub_FFF233AA
; Address:  0xFFF233AA - 0xFFF233BD (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF233AA:
  ; XREF IN: 0xFFF7F4D4(Data_Offset)
  FFF233AA  FB22BD33F2FF      mov.l   #sub_FFF233BD, r2  ; XREF OUT: 0xFFF233BD:sub_FFF233BD
  FFF233B0  6604              mov.l   #0, r4
  FFF233B2  754325            mov.l   #25h, r3 ; '%'
  FFF233B5  EF21              mov.l   r2, r1
  FFF233B7  3999B8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF233BA  6611              mov.l   #1, r1
  FFF233BC  02                rts
