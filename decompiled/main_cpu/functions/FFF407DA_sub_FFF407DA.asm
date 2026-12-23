; ============================================================================
; Function: sub_FFF407DA
; Address:  0xFFF407DA - 0xFFF407DE (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36A7D (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A35F (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF42437 (sub_FFF423C3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40A5E (sub_FFF40A5E) [Code_Near_Jump]
; ============================================================================

sub_FFF407DA:
  ; XREF IN: 0xFFF36A7D(Code_Near_Call), 0xFFF3A35F(Code_Near_Call), 0xFFF42437(Code_Near_Call)
  FFF407DA  04840200          bra.a   sub_FFF40A5E  ; XREF OUT: 0xFFF40A5E:sub_FFF40A5E
