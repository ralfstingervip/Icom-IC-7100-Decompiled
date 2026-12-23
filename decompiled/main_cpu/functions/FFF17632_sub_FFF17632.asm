; ============================================================================
; Function: sub_FFF17632
; Address:  0xFFF17632 - 0xFFF1763A (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28FC9 (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF182DB (sub_FFF182DB) [Code_Near_Call]
;   -> 0xFFF1453E (sub_FFF1453E) [Code_Near_Jump]
; ============================================================================

sub_FFF17632:
  ; XREF IN: 0xFFF28FC9(Code_Near_Call)
  FFF17632  05A90C00          bsr.a   sub_FFF182DB  ; XREF OUT: 0xFFF182DB:sub_FFF182DB
  FFF17636  0408CFFF          bra.a   sub_FFF1453E  ; XREF OUT: 0xFFF1453E:sub_FFF1453E
