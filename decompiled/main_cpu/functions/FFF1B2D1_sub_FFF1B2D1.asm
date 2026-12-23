; ============================================================================
; Function: sub_FFF1B2D1
; Address:  0xFFF1B2D1 - 0xFFF1B2D9 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F3A6 (sub_FFF0F37D) [Code_Near_Call]
;   <- 0xFFF0F428 (sub_FFF0F3EF) [Code_Near_Call]
; ============================================================================

sub_FFF1B2D1:
  ; XREF IN: 0xFFF0F3A6(Code_Near_Call), 0xFFF0F428(Code_Near_Call)
  FFF1B2D1  FD8825            shlr    #8, r2, r5
  FFF1B2D4  C315              mov.b   r5, [r1]
  FFF1B2D6  801A              mov.b   r2, 1[r1]
  FFF1B2D8  02                rts
