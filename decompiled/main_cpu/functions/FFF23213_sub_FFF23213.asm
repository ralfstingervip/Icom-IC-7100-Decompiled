; ============================================================================
; Function: sub_FFF23213
; Address:  0xFFF23213 - 0xFFF23226 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23213:
  ; XREF IN: 0xFFF7F464(Data_Offset)
  FFF23213  FB222632F2FF      mov.l   #sub_FFF23226, r2  ; XREF OUT: 0xFFF23226:sub_FFF23226
  FFF23219  6604              mov.l   #0, r4
  FFF2321B  754325            mov.l   #25h, r3 ; '%'
  FFF2321E  EF21              mov.l   r2, r1
  FFF23220  3930BA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23223  6611              mov.l   #1, r1
  FFF23225  02                rts
