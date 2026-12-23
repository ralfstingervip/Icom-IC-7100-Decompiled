; ============================================================================
; Function: sub_FFF7A655
; Address:  0xFFF7A655 - 0xFFF7A65F (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A6B8 (sub_FFF7A680) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A63D (sub_FFF7A63D) [Code_Near_Call]
; ============================================================================

sub_FFF7A655:
  ; XREF IN: 0xFFF7A6B8(Code_Near_Call)
  FFF7A655  7100F0            add     #-10h, sp, sp
  FFF7A658  EF02              mov.l   sp, r2
  FFF7A65A  39E3FF            bsr.w   sub_FFF7A63D  ; XREF OUT: 0xFFF7A63D:sub_FFF7A63D
  FFF7A65D  6704              rtsd    #4
