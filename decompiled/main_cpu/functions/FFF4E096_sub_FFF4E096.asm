; ============================================================================
; Function: sub_FFF4E096
; Address:  0xFFF4E096 - 0xFFF4E09D (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4E329 (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF4E4BF (sub_FFF4E4AB) [Code_Near_Call]
;   <- 0xFFF56D9E (sub_FFF56CE8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Jump]
; ============================================================================

sub_FFF4E096:
  ; XREF IN: 0xFFF4E329(Code_Near_Call), 0xFFF4E4BF(Code_Near_Call), 0xFFF56D9E(Code_Near_Call)
  FFF4E096  711116            add     #16h, r1, r1
  FFF4E099  04719A00          bra.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
