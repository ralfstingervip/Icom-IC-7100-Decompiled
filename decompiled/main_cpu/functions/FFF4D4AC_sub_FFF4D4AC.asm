; ============================================================================
; Function: sub_FFF4D4AC
; Address:  0xFFF4D4AC - 0xFFF4D4B0 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3C811 (sub_FFF3C7F9) [Code_Near_Call]
;   <- 0xFFF3C8F8 (sub_FFF3C8E0) [Code_Near_Call]
;   <- 0xFFF5315F (sub_FFF5310F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A965 (sub_FFF5A965) [Code_Near_Jump]
; ============================================================================

sub_FFF4D4AC:
  ; XREF IN: 0xFFF3C811(Code_Near_Call), 0xFFF3C8F8(Code_Near_Call), 0xFFF5315F(Code_Near_Call)
  FFF4D4AC  04B9D400          bra.a   sub_FFF5A965  ; XREF OUT: 0xFFF5A965:sub_FFF5A965
