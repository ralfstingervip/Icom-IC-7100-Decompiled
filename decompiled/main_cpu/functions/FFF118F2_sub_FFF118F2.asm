; ============================================================================
; Function: sub_FFF118F2
; Address:  0xFFF118F2 - 0xFFF118FE (size=12 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
; ============================================================================

sub_FFF118F2:
  ; XREF IN: 0xFFF46BBA(Data_Offset)
  FFF118F2  F81404            mov.b   #4, [r1]
  FFF118F5  6601              mov.l   #0, r1
  FFF118F7  05C83304          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF118FB  6621              mov.l   #2, r1
  FFF118FD  02                rts
