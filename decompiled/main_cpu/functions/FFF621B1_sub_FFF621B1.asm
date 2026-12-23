; ============================================================================
; Function: sub_FFF621B1
; Address:  0xFFF621B1 - 0xFFF621BF (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65E7B (sub_FFF65E6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6215A (sub_FFF6215A) [Code_Near_Jump]
; ============================================================================

sub_FFF621B1:
  ; XREF IN: 0xFFF65E7B(Code_Near_Call)
  FFF621B1  71241C            add     #1Ch, r2, r4
  FFF621B4  712314            add     #14h, r2, r3
  FFF621B7  711255            add     #55h, r1, r2 ; 'U'
  FFF621BA  71114C            add     #4Ch, r1, r1 ; 'L'
  FFF621BD  2E9D              bra.b   sub_FFF6215A  ; XREF OUT: 0xFFF6215A:sub_FFF6215A
