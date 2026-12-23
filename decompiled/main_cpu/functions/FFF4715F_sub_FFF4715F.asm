; ============================================================================
; Function: sub_FFF4715F
; Address:  0xFFF4715F - 0xFFF47168 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EE6A (sub_FFF4EE0F) [Code_Near_Call]
; ============================================================================

sub_FFF4715F:
  ; XREF IN: 0xFFF4EE6A(Code_Near_Call)
  FFF4715F  FB5200DD0000      mov.l   #byte_DD00, r5  ; XREF OUT: 0x0000DD00:byte_DD00
  FFF47165  C351              mov.b   r1, [r5]
  FFF47167  02                rts
