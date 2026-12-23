; ============================================================================
; Function: sub_FFF35CD8
; Address:  0xFFF35CD8 - 0xFFF35CE1 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF00632 (sub_FFF00631) [Code_Near_Call]
; ============================================================================

sub_FFF35CD8:
  FFF35CD8  5B11              movu.b  r1, r1
  FFF35CDA  0558A9FC          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF35CDE  6601              mov.l   #0, r1
  FFF35CE0  02                rts
