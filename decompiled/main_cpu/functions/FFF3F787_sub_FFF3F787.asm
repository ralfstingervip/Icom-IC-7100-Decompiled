; ============================================================================
; Function: sub_FFF3F787
; Address:  0xFFF3F787 - 0xFFF3F790 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C542 (sub_FFF1C530) [Code_Near_Call]
;   <- 0xFFF1C552 (sub_FFF1C550) [Code_Near_Call]
; ============================================================================

sub_FFF3F787:
  ; XREF IN: 0xFFF1C542(Code_Near_Call), 0xFFF1C552(Code_Near_Call)
  FFF3F787  FB52FAD90000      mov.l   #byte_D9FA, r5  ; XREF OUT: 0x0000D9FA:byte_D9FA
  FFF3F78D  C351              mov.b   r1, [r5]
  FFF3F78F  02                rts
