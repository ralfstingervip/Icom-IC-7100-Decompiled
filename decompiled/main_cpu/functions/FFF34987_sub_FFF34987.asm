; ============================================================================
; Function: sub_FFF34987
; Address:  0xFFF34987 - 0xFFF3498C (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF34866 (sub_FFF34866) [Code_Near_Jump]
; ============================================================================

sub_FFF34987:
  ; XREF IN: 0xFFF7FDA4(Data_Offset)
  FFF34987  6601              mov.l   #0, r1
  FFF34989  38DDFE            bra.w   sub_FFF34866  ; XREF OUT: 0xFFF34866:sub_FFF34866
