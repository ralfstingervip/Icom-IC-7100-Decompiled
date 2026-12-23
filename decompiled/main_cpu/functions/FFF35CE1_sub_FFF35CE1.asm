; ============================================================================
; Function: sub_FFF35CE1
; Address:  0xFFF35CE1 - 0xFFF35CEA (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0066E (sub_FFF0066D) [Code_Near_Call]
; ============================================================================

sub_FFF35CE1:
  FFF35CE1  5B11              movu.b  r1, r1
  FFF35CE3  058BA9FC          bsr.a   loc_FFF0066E  ; XREF OUT: 0xFFF0066E:loc_FFF0066E
  FFF35CE7  6601              mov.l   #0, r1
  FFF35CE9  02                rts
