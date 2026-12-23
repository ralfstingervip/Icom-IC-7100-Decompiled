; ============================================================================
; Function: sub_FFF5CE59
; Address:  0xFFF5CE59 - 0xFFF5CE63 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E01E (sub_FFF0C94B) [Code_Near_Call]
; ============================================================================

sub_FFF5CE59:
  ; XREF IN: 0xFFF0E01E(Code_Near_Call)
  FFF5CE59  FB4289160100      mov.l   #byte_11689, r4  ; XREF OUT: 0x00011689:byte_11689
  FFF5CE5F  F84401            mov.b   #1, [r4]
  FFF5CE62  02                rts
