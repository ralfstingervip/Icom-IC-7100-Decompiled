; ============================================================================
; Function: sub_FFF6220F
; Address:  0xFFF6220F - 0xFFF62218 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65E83 (sub_FFF65E6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF621BF (sub_FFF621BF) [Code_Near_Jump]
; ============================================================================

sub_FFF6220F:
  ; XREF IN: 0xFFF65E83(Code_Near_Call)
  FFF6220F  B02B              movu.b  1[r2], r3
  FFF62211  5822              movu.b  [r2], r2
  FFF62213  71115E            add     #5Eh, r1, r1 ; '^'
  FFF62216  2EA9              bra.b   sub_FFF621BF  ; XREF OUT: 0xFFF621BF:sub_FFF621BF
