; ============================================================================
; Function: sub_FFF2409F
; Address:  0xFFF2409F - 0xFFF240B2 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2409F:
  ; XREF IN: 0xFFF7F9AC(Data_Offset)
  FFF2409F  FB228940F2FF      mov.l   #sub_FFF24089, r2  ; XREF OUT: 0xFFF24089:sub_FFF24089
  FFF240A5  6604              mov.l   #0, r4
  FFF240A7  754325            mov.l   #25h, r3 ; '%'
  FFF240AA  EF21              mov.l   r2, r1
  FFF240AC  39A4AB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF240AF  6611              mov.l   #1, r1
  FFF240B1  02                rts
