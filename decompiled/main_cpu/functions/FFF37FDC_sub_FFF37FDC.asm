; ============================================================================
; Function: sub_FFF37FDC
; Address:  0xFFF37FDC - 0xFFF37FE2 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4D1EF (sub_FFF4D1EF) [Code_Near_Jump]
; ============================================================================

sub_FFF37FDC:
  ; XREF IN: 0xFFF80258(Data_Offset)
  FFF37FDC  6611              mov.l   #1, r1
  FFF37FDE  04115201          bra.a   sub_FFF4D1EF  ; XREF OUT: 0xFFF4D1EF:sub_FFF4D1EF
