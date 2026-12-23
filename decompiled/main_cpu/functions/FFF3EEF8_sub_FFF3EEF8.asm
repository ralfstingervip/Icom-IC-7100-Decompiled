; ============================================================================
; Function: sub_FFF3EEF8
; Address:  0xFFF3EEF8 - 0xFFF3EEFF (size=7 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF082D4 (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF0885A (sub_FFF087F7) [Code_Near_Call]
;   <- 0xFFF09BB2 (sub_FFF09B4C) [Code_Near_Call]
;   <- 0xFFF09D71 (sub_FFF09D0F) [Code_Near_Call]
;   <- 0xFFF09DE8 (sub_FFF09D8E) [Code_Near_Call]
;   <- 0xFFF09E5E (sub_FFF09E05) [Code_Near_Call]
;   <- 0xFFF10165 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF101C6 (sub_FFF1017A) [Code_Near_Jump]
;   <- 0xFFF1F41F (sub_FFF1F3DE) [Code_Near_Call]
;   <- 0xFFF1F68F (sub_FFF1F67E) [Code_Near_Call]
;   <- 0xFFF20E36 (sub_FFF20DFF) [Code_Near_Call]
;   <- 0xFFF21A56 (sub_FFF219FD) [Code_Near_Call]
;   <- 0xFFF21C4A (sub_FFF21BD0) [Code_Near_Call]
;   <- 0xFFF236EE (sub_FFF236AF) [Code_Near_Call]
;   <- 0xFFF23757 (sub_FFF23720) [Code_Near_Call]
;   <- 0xFFF3CABA (sub_FFF3CABA) [Code_Near_Call]
;   <- 0xFFF42591 (sub_FFF42566) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Jump]
; ============================================================================

sub_FFF3EEF8:
  ; XREF IN: 0xFFF082D4(Code_Near_Call), 0xFFF0885A(Code_Near_Call), 0xFFF09BB2(Code_Near_Call), 0xFFF09D71(Code_Near_Call), 0xFFF09DE8(Code_Near_Call), 0xFFF09E5E(Code_Near_Call), 0xFFF10165(Code_Near_Call), 0xFFF101C6(Code_Near_Jump), ... (+9)
  FFF3EEF8  3939FB            bsr.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
  FFF3EEFB  6601              mov.l   #0, r1
  FFF3EEFD  2E3E              bra.b   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
