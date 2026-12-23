; ============================================================================
; Function: sub_FFF3498C
; Address:  0xFFF3498C - 0xFFF34991 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF34866 (sub_FFF34866) [Code_Near_Jump]
; ============================================================================

sub_FFF3498C:
  ; XREF IN: 0xFFF7FDB0(Data_Offset)
  FFF3498C  6611              mov.l   #1, r1
  FFF3498E  38D8FE            bra.w   sub_FFF34866  ; XREF OUT: 0xFFF34866:sub_FFF34866
