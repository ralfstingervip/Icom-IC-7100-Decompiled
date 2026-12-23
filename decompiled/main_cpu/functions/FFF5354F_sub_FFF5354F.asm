; ============================================================================
; Function: sub_FFF5354F
; Address:  0xFFF5354F - 0xFFF53559 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E977 (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF5354F:
  ; XREF IN: 0xFFF4E977(Code_Near_Call)
  FFF5354F  FB42EBEB0000      mov.l   #byte_EBEB, r4  ; XREF OUT: 0x0000EBEB:byte_EBEB
  FFF53555  F84401            mov.b   #1, [r4]
  FFF53558  02                rts
