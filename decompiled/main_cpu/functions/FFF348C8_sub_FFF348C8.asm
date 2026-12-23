; ============================================================================
; Function: sub_FFF348C8
; Address:  0xFFF348C8 - 0xFFF348DD (size=21 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF55979 (sub_FFF55979) [Code_Near_Call]
;   -> 0xFFF34866 (sub_FFF34866) [Code_Near_Jump]
; ============================================================================

sub_FFF348C8:
  ; XREF IN: 0xFFF7FD68(Data_Offset)
  FFF348C8  058B1002          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF348CC  6111              cmp     #1, r1
  FFF348CE  210E              bne.b   loc_FFF348DC  ; XREF OUT: 0xFFF348DC:loc_FFF348DC
  FFF348D0  6602              mov.l   #0, r2
  FFF348D2  6611              mov.l   #1, r1
  FFF348D4  05A51002          bsr.a   sub_FFF55979  ; XREF OUT: 0xFFF55979:sub_FFF55979
  FFF348D8  6621              mov.l   #2, r1
  FFF348DA  2E8C              bra.b   sub_FFF34866  ; XREF OUT: 0xFFF34866:sub_FFF34866
loc_FFF348DC:
  ; XREF IN: 0xFFF348CE(Code_Near_Jump)
  FFF348DC  02                rts
