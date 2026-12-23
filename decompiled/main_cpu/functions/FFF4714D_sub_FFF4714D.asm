; ============================================================================
; Function: sub_FFF4714D
; Address:  0xFFF4714D - 0xFFF47156 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EA0B (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4714D:
  ; XREF IN: 0xFFF4EA0B(Code_Near_Call)
  FFF4714D  FB522FDD0000      mov.l   #byte_DD2F, r5  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF47153  C351              mov.b   r1, [r5]
  FFF47155  02                rts
