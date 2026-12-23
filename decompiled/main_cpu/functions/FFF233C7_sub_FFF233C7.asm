; ============================================================================
; Function: sub_FFF233C7
; Address:  0xFFF233C7 - 0xFFF233DA (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF233C7:
  ; XREF IN: 0xFFF7F47C(Data_Offset)
  FFF233C7  FB22DA33F2FF      mov.l   #sub_FFF233DA, r2  ; XREF OUT: 0xFFF233DA:sub_FFF233DA
  FFF233CD  6604              mov.l   #0, r4
  FFF233CF  754325            mov.l   #25h, r3 ; '%'
  FFF233D2  EF21              mov.l   r2, r1
  FFF233D4  397CB8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF233D7  6611              mov.l   #1, r1
  FFF233D9  02                rts
