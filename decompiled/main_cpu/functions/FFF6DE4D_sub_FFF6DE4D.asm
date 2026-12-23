; ============================================================================
; Function: sub_FFF6DE4D
; Address:  0xFFF6DE4D - 0xFFF6DE57 (size=10 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6D5F7 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6E966 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6FAF0 (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FC89 (sub_FFF6FC00) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Jump]
; ============================================================================

sub_FFF6DE4D:
  ; XREF IN: 0xFFF6D5F7(Code_Near_Call), 0xFFF6E966(Code_Near_Call), 0xFFF6FAF0(Code_Near_Call), 0xFFF6FC89(Code_Near_Call)
  FFF6DE4D  051937FF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF6DE51  754246            mov.l   #46h, r2 ; 'F'
  FFF6DE54  38B205            bra.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
