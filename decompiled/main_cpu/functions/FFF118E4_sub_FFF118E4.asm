; ============================================================================
; Function: sub_FFF118E4
; Address:  0xFFF118E4 - 0xFFF118E9 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1178D (sub_FFF1178D) [Code_Near_Jump]
; ============================================================================

sub_FFF118E4:
  ; XREF IN: 0xFFF7E4B8(Data_Offset)
  FFF118E4  6611              mov.l   #1, r1
  FFF118E6  38A7FE            bra.w   sub_FFF1178D  ; XREF OUT: 0xFFF1178D:sub_FFF1178D
