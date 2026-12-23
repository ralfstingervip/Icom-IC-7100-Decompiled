; ============================================================================
; Function: sub_FFF17935
; Address:  0xFFF17935 - 0xFFF1793F (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD33 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF17935:
  ; XREF IN: 0xFFF1BD33(Code_Near_Call)
  FFF17935  FB42B5A80000      mov.l   #byte_A8B5, r4  ; XREF OUT: 0x0000A8B5:byte_A8B5
  FFF1793B  F84400            mov.b   #0, [r4]
  FFF1793E  02                rts
