; ============================================================================
; Function: sub_FFF1F43F
; Address:  0xFFF1F43F - 0xFFF1F452 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F43F:
  ; XREF IN: 0xFFF7F694(Data_Offset)
  FFF1F43F  FB2252F4F1FF      mov.l   #sub_FFF1F452, r2  ; XREF OUT: 0xFFF1F452:sub_FFF1F452
  FFF1F445  6604              mov.l   #0, r4
  FFF1F447  754325            mov.l   #25h, r3 ; '%'
  FFF1F44A  EF21              mov.l   r2, r1
  FFF1F44C  3904F8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F44F  6611              mov.l   #1, r1
  FFF1F451  02                rts
