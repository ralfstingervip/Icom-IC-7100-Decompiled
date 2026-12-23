; ============================================================================
; Function: sub_FFF43084
; Address:  0xFFF43084 - 0xFFF4308A (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5FB2F (sub_FFF5FB2F) [Code_Near_Call]
; ============================================================================

sub_FFF43084:
  ; XREF IN: 0xFFF43088(Code_Near_Jump)
  FFF43084  05ABCA01          bsr.a   sub_FFF5FB2F  ; XREF OUT: 0xFFF5FB2F:sub_FFF5FB2F
  FFF43088  2EFC              bra.b   sub_FFF43084  ; XREF OUT: 0xFFF43084:sub_FFF43084
