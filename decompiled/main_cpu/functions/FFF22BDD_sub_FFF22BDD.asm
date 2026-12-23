; ============================================================================
; Function: sub_FFF22BDD
; Address:  0xFFF22BDD - 0xFFF22BF0 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22BDD:
  ; XREF IN: 0xFFF7F454(Data_Offset)
  FFF22BDD  FB22F02BF2FF      mov.l   #sub_FFF22BF0, r2  ; XREF OUT: 0xFFF22BF0:sub_FFF22BF0
  FFF22BE3  6604              mov.l   #0, r4
  FFF22BE5  754325            mov.l   #25h, r3 ; '%'
  FFF22BE8  EF21              mov.l   r2, r1
  FFF22BEA  3966C0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22BED  6611              mov.l   #1, r1
  FFF22BEF  02                rts
