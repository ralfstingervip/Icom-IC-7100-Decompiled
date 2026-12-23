; ============================================================================
; Function: sub_FFF222C0
; Address:  0xFFF222C0 - 0xFFF222C4 (size=4 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF222FA (sub_FFF222FA) [Code_Near_Jump]
; ============================================================================

sub_FFF222C0:
  ; XREF IN: 0xFFF7F3DC(Data_Offset)
  FFF222C0  66B1              mov.l   #0Bh, r1
  FFF222C2  2E38              bra.b   sub_FFF222FA  ; XREF OUT: 0xFFF222FA:sub_FFF222FA
