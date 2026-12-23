; ============================================================================
; Function: sub_FFF6EBF0
; Address:  0xFFF6EBF0 - 0xFFF6EBFA (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F14B (sub_FFF6EF1D) [Code_Near_Call]
; ============================================================================

sub_FFF6EBF0:
  ; XREF IN: 0xFFF6F14B(Code_Near_Call)
  FFF6EBF0  FB427D270100      mov.l   #byte_1277D, r4  ; XREF OUT: 0x0001277D:byte_1277D
  FFF6EBF6  F84401            mov.b   #1, [r4]
  FFF6EBF9  02                rts
