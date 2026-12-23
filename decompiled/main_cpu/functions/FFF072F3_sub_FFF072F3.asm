; ============================================================================
; Function: sub_FFF072F3
; Address:  0xFFF072F3 - 0xFFF0730B (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF085DC (sub_FFF0855F) [Code_Near_Call]
;   <- 0xFFF085F9 (sub_FFF0855F) [Code_Near_Call]
; ============================================================================

sub_FFF072F3:
  ; XREF IN: 0xFFF085DC(Code_Near_Call), 0xFFF085F9(Code_Near_Call)
  FFF072F3  5B33              movu.b  r3, r3
  FFF072F5  5B22              movu.b  r2, r2
  FFF072F7  713501            add     #1, r3, r5
  FFF072FA  4325              sub     r2, r5
  FFF072FC  5B11              movu.b  r1, r1
  FFF072FE  4F51              mul     r5, r1
  FFF07300  6815              shlr    #1, r5
  FFF07302  4B51              add     r5, r1
  FFF07304  6881              shlr    #8, r1
  FFF07306  4B21              add     r2, r1
  FFF07308  5B11              movu.b  r1, r1
  FFF0730A  02                rts
