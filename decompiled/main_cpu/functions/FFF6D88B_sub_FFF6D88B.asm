; ============================================================================
; Function: sub_FFF6D88B
; Address:  0xFFF6D88B - 0xFFF6D896 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6358B (sub_FFF6357E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6D8A4 (sub_FFF6D8A4) [Code_Near_Jump]
; ============================================================================

sub_FFF6D88B:
  ; XREF IN: 0xFFF6358B(Code_Near_Call)
  FFF6D88B  FB421C260000      mov.l   #byte_261C, r4  ; XREF OUT: 0x0000261C:byte_261C
  FFF6D891  F84601            mov.l   #1, [r4]
  FFF6D894  2E10              bra.b   sub_FFF6D8A4  ; XREF OUT: 0xFFF6D8A4:sub_FFF6D8A4
