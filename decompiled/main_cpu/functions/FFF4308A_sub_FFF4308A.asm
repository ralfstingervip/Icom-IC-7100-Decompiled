; ============================================================================
; Function: sub_FFF4308A
; Address:  0xFFF4308A - 0xFFF43090 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5F679 (sub_FFF5F679) [Code_Near_Call]
; ============================================================================

sub_FFF4308A:
  ; XREF IN: 0xFFF4308E(Code_Near_Jump)
  FFF4308A  05EFC501          bsr.a   sub_FFF5F679  ; XREF OUT: 0xFFF5F679:sub_FFF5F679
  FFF4308E  2EFC              bra.b   sub_FFF4308A  ; XREF OUT: 0xFFF4308A:sub_FFF4308A
