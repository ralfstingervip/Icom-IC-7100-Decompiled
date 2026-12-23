; ============================================================================
; Function: sub_FFF4D1E1
; Address:  0xFFF4D1E1 - 0xFFF4D1E5 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D055 (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D08B (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0BF (sub_FFF4D0A0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5721B (sub_FFF5721B) [Code_Near_Jump]
; ============================================================================

sub_FFF4D1E1:
  ; XREF IN: 0xFFF4D055(Code_Near_Call), 0xFFF4D08B(Code_Near_Call), 0xFFF4D0BF(Code_Near_Call)
  FFF4D1E1  043AA000          bra.a   sub_FFF5721B  ; XREF OUT: 0xFFF5721B:sub_FFF5721B
