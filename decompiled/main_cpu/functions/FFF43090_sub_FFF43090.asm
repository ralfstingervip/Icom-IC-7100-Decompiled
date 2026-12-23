; ============================================================================
; Function: sub_FFF43090
; Address:  0xFFF43090 - 0xFFF43096 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF63D4F (sub_FFF63D4F) [Code_Near_Call]
; ============================================================================

sub_FFF43090:
  ; XREF IN: 0xFFF43094(Code_Near_Jump)
  FFF43090  05BF0C02          bsr.a   sub_FFF63D4F  ; XREF OUT: 0xFFF63D4F:sub_FFF63D4F
  FFF43094  2EFC              bra.b   sub_FFF43090  ; XREF OUT: 0xFFF43090:sub_FFF43090
