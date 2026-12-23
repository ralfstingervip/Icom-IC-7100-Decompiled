; ============================================================================
; Function: sub_FFF222C4
; Address:  0xFFF222C4 - 0xFFF222C8 (size=4 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF222FA (sub_FFF222FA) [Code_Near_Jump]
; ============================================================================

sub_FFF222C4:
  ; XREF IN: 0xFFF7F3E4(Data_Offset)
  FFF222C4  66C1              mov.l   #0Ch, r1
  FFF222C6  2E34              bra.b   sub_FFF222FA  ; XREF OUT: 0xFFF222FA:sub_FFF222FA
