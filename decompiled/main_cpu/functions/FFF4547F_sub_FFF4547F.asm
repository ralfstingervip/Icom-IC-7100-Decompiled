; ============================================================================
; Function: sub_FFF4547F
; Address:  0xFFF4547F - 0xFFF45488 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EDF6 (sub_FFF4EDE1) [Code_Near_Call]
; ============================================================================

sub_FFF4547F:
  ; XREF IN: 0xFFF4EDF6(Code_Near_Call)
  FFF4547F  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF45485  F059              bclr    #1, [r5].b
  FFF45487  02                rts
