; ============================================================================
; Function: sub_FFF46128
; Address:  0xFFF46128 - 0xFFF4612F (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC61 (sub_FFF4DC4D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF46306 (sub_FFF46306) [Code_Near_Call]
;   -> 0xFFF466A9 (sub_FFF466A9) [Code_Near_Jump]
; ============================================================================

sub_FFF46128:
  ; XREF IN: 0xFFF4DC61(Code_Near_Call)
  FFF46128  39DE01            bsr.w   sub_FFF46306  ; XREF OUT: 0xFFF46306:sub_FFF46306
  FFF4612B  047E0500          bra.a   sub_FFF466A9  ; XREF OUT: 0xFFF466A9:sub_FFF466A9
