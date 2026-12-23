; ============================================================================
; Function: sub_FFF4D361
; Address:  0xFFF4D361 - 0xFFF4D367 (size=6 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF120EC (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF12192 (sub_FFF12159) [Code_Near_Call]
;   <- 0xFFF12237 (sub_FFF121E0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Jump]
; ============================================================================

sub_FFF4D361:
  ; XREF IN: 0xFFF120EC(Code_Near_Call), 0xFFF12192(Code_Near_Call), 0xFFF12237(Code_Near_Call)
  FFF4D361  5F22              movu.w  r2, r2
  FFF4D363  04EBBA00          bra.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
