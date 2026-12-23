; ============================================================================
; Function: sub_FFF0F811
; Address:  0xFFF0F811 - 0xFFF0F81C (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F58B (sub_FFF0F487) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Jump]
; ============================================================================

sub_FFF0F811:
  ; XREF IN: 0xFFF0F58B(Code_Near_Call)
  FFF0F811  6671              mov.l   #7, r1
  FFF0F813  39A315            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0F816  39A315            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0F819  38D515            bra.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
