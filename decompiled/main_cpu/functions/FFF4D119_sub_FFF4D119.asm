; ============================================================================
; Function: sub_FFF4D119
; Address:  0xFFF4D119 - 0xFFF4D11F (size=6 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D052 (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D088 (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0BC (sub_FFF4D0A0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5720E (sub_FFF5720E) [Code_Near_Jump]
; ============================================================================

sub_FFF4D119:
  ; XREF IN: 0xFFF4D052(Code_Near_Call), 0xFFF4D088(Code_Near_Call), 0xFFF4D0BC(Code_Near_Call)
  FFF4D119  5F11              movu.w  r1, r1
  FFF4D11B  04F3A000          bra.a   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
