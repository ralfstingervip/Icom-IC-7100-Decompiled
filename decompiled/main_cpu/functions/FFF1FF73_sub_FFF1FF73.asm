; ============================================================================
; Function: sub_FFF1FF73
; Address:  0xFFF1FF73 - 0xFFF1FF86 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FF73:
  ; XREF IN: 0xFFF7F804(Data_Offset)
  FFF1FF73  FB2286FFF1FF      mov.l   #sub_FFF1FF86, r2  ; XREF OUT: 0xFFF1FF86:sub_FFF1FF86
  FFF1FF79  6604              mov.l   #0, r4
  FFF1FF7B  754325            mov.l   #25h, r3 ; '%'
  FFF1FF7E  EF21              mov.l   r2, r1
  FFF1FF80  39D0EC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FF83  6641              mov.l   #4, r1
  FFF1FF85  02                rts
