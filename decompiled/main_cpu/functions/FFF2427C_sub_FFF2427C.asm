; ============================================================================
; Function: sub_FFF2427C
; Address:  0xFFF2427C - 0xFFF2428F (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2427C:
  ; XREF IN: 0xFFF7F9F4(Data_Offset)
  FFF2427C  FB226B42F2FF      mov.l   #sub_FFF2426B, r2  ; XREF OUT: 0xFFF2426B:sub_FFF2426B
  FFF24282  6604              mov.l   #0, r4
  FFF24284  754325            mov.l   #25h, r3 ; '%'
  FFF24287  EF21              mov.l   r2, r1
  FFF24289  39C7A9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2428C  6611              mov.l   #1, r1
  FFF2428E  02                rts
