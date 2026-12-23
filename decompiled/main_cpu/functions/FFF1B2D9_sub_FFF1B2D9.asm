; ============================================================================
; Function: sub_FFF1B2D9
; Address:  0xFFF1B2D9 - 0xFFF1B2E5 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F396 (sub_FFF0F37D) [Code_Near_Call]
;   <- 0xFFF0F410 (sub_FFF0F3EF) [Code_Near_Call]
;   <- 0xFFF0F41A (sub_FFF0F3EF) [Code_Near_Call]
; ============================================================================

sub_FFF1B2D9:
  ; XREF IN: 0xFFF0F396(Code_Near_Call), 0xFFF0F410(Code_Near_Call), 0xFFF0F41A(Code_Near_Call)
  FFF1B2D9  EF15              mov.l   r1, r5
  FFF1B2DB  5811              movu.b  [r1], r1
  FFF1B2DD  6C81              shll    #8, r1
  FFF1B2DF  495101            add     1[r5], r1
  FFF1B2E2  5F11              movu.w  r1, r1
  FFF1B2E4  02                rts
