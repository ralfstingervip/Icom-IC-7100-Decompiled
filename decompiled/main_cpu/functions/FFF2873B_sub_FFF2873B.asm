; ============================================================================
; Function: sub_FFF2873B
; Address:  0xFFF2873B - 0xFFF2874B (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2898B (sub_FFF288CC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF28586 (sub_FFF28586) [Code_Near_Jump]
; ============================================================================

sub_FFF2873B:
  ; XREF IN: 0xFFF2898B(Code_Near_Call)
  FFF2873B  FB42FFAE0000      mov.l   #byte_AEFF, r4  ; XREF OUT: 0x0000AEFF:byte_AEFF
  FFF28741  6612              mov.l   #1, r2
  FFF28743  F8440E            mov.b   #0Eh, [r4]
  FFF28746  EF21              mov.l   r2, r1
  FFF28748  383EFE            bra.w   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
