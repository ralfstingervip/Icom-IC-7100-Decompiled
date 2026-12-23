; ============================================================================
; Function: app_code_start
; Address:  0xFFF004E4 - 0xFFF004E6 (size=2 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF009FF (app_reset) [Code_Near_Jump]
; ============================================================================

app_code_start:
  ; XREF IN: 0xFFF004E4(Code_Near_Jump), 0xFFF009FF(Code_Near_Jump)
  FFF004E4  2E00              bra.b   app_code_start  ; XREF OUT: 0xFFF004E4:app_code_start
