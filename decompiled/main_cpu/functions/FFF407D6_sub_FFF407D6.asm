; ============================================================================
; Function: sub_FFF407D6
; Address:  0xFFF407D6 - 0xFFF407DA (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36ACE (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A3CD (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF4245F (sub_FFF423C3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40A40 (sub_FFF40A40) [Code_Near_Jump]
; ============================================================================

sub_FFF407D6:
  ; XREF IN: 0xFFF36ACE(Code_Near_Call), 0xFFF3A3CD(Code_Near_Call), 0xFFF4245F(Code_Near_Call)
  FFF407D6  046A0200          bra.a   sub_FFF40A40  ; XREF OUT: 0xFFF40A40:sub_FFF40A40
