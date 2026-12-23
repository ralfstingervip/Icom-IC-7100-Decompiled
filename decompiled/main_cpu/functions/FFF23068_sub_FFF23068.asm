; ============================================================================
; Function: sub_FFF23068
; Address:  0xFFF23068 - 0xFFF2307B (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23068:
  ; XREF IN: 0xFFF7F53C(Data_Offset)
  FFF23068  FB227B30F2FF      mov.l   #sub_FFF2307B, r2  ; XREF OUT: 0xFFF2307B:sub_FFF2307B
  FFF2306E  6604              mov.l   #0, r4
  FFF23070  754325            mov.l   #25h, r3 ; '%'
  FFF23073  EF21              mov.l   r2, r1
  FFF23075  39DBBB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23078  6611              mov.l   #1, r1
  FFF2307A  02                rts
