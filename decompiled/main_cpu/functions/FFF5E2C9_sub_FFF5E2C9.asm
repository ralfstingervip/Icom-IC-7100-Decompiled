; ============================================================================
; Function: sub_FFF5E2C9
; Address:  0xFFF5E2C9 - 0xFFF5E2CC (size=3 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF62EA3 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62EE5 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF6422E (sub_FFF641EA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5F525 (sub_FFF5F525) [Code_Near_Jump]
; ============================================================================

sub_FFF5E2C9:
  ; XREF IN: 0xFFF62EA3(Code_Near_Call), 0xFFF62EE5(Code_Near_Call), 0xFFF6422E(Code_Near_Call)
  FFF5E2C9  385C12            bra.w   sub_FFF5F525  ; XREF OUT: 0xFFF5F525:sub_FFF5F525
