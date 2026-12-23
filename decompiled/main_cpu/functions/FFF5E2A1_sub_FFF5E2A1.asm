; ============================================================================
; Function: sub_FFF5E2A1
; Address:  0xFFF5E2A1 - 0xFFF5E2B2 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64B35 (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF5E2A1:
  ; XREF IN: 0xFFF64B35(Code_Near_Call)
  FFF5E2A1  FB4206160100      mov.l   #byte_11606, r4  ; XREF OUT: 0x00011606:byte_11606
  FFF5E2A7  5841              movu.b  [r4], r1
  FFF5E2A9  FB4207160100      mov.l   #byte_11607, r4  ; XREF OUT: 0x00011607:byte_11607
  FFF5E2AF  5441              or      [r4], r1
  FFF5E2B1  02                rts
