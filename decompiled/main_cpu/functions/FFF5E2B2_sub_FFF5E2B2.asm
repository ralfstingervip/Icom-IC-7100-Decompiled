; ============================================================================
; Function: sub_FFF5E2B2
; Address:  0xFFF5E2B2 - 0xFFF5E2BC (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64B63 (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF5E2B2:
  ; XREF IN: 0xFFF64B63(Code_Near_Call)
  FFF5E2B2  FB4207160100      mov.l   #byte_11607, r4  ; XREF OUT: 0x00011607:byte_11607
  FFF5E2B8  F84400            mov.b   #0, [r4]
  FFF5E2BB  02                rts
