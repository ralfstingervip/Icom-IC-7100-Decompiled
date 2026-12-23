; ============================================================================
; Function: sub_FFF057C0
; Address:  0xFFF057C0 - 0xFFF057CA (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BCFC (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF057C0:
  ; XREF IN: 0xFFF1BCFC(Code_Near_Call)
  FFF057C0  FB5284020000      mov.l   #byte_284, r5  ; XREF OUT: 0x00000284:byte_284
  FFF057C6  F85400            mov.b   #0, [r5]
  FFF057C9  02                rts
