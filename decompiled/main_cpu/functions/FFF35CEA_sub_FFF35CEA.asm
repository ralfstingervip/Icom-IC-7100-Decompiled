; ============================================================================
; Function: sub_FFF35CEA
; Address:  0xFFF35CEA - 0xFFF35CF3 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF00578 (sub_FFF00578) [Code_Near_Call]
; ============================================================================

sub_FFF35CEA:
  FFF35CEA  5B11              movu.b  r1, r1
  FFF35CEC  058CA8FC          bsr.a   sub_FFF00578  ; XREF OUT: 0xFFF00578:sub_FFF00578
  FFF35CF0  6601              mov.l   #0, r1
  FFF35CF2  02                rts
