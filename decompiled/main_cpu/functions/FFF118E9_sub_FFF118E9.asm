; ============================================================================
; Function: sub_FFF118E9
; Address:  0xFFF118E9 - 0xFFF118F2 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46BB4 (sub_FFF46A7B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1178D (sub_FFF1178D) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF118E9:
  ; XREF IN: 0xFFF46BB4(Code_Near_Call)
  FFF118E9  6601              mov.l   #0, r1
  FFF118EB  39A2FE            bsr.w   sub_FFF1178D  ; XREF OUT: 0xFFF1178D:sub_FFF1178D
  FFF118EE  041AC503          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
