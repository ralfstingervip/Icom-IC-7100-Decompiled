; ============================================================================
; Function: sub_FFF39D98
; Address:  0xFFF39D98 - 0xFFF39D9B (size=3 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF232E9 (sub_FFF232E9) [Code_Near_Call]
;   <- 0xFFF23367 (sub_FFF2332F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Jump]
; ============================================================================

sub_FFF39D98:
  ; XREF IN: 0xFFF232E9(Code_Near_Call), 0xFFF23367(Code_Near_Call), 0xFFF7F4CC(Data_Offset)
  FFF39D98  6631              mov.l   #3, r1
  FFF39D9A  0B                bra.s   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D
