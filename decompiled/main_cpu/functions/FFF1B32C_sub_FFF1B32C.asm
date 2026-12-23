; ============================================================================
; Function: sub_FFF1B32C
; Address:  0xFFF1B32C - 0xFFF1B34F (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57BF3 (sub_FFF57BD6) [Code_Near_Jump]
; ============================================================================

sub_FFF1B32C:
  ; XREF IN: 0xFFF57BF3(Code_Near_Jump)
  FFF1B32C  EF25              mov.l   r2, r5
  FFF1B32E  6A22              shar    #2, r2
  FFF1B330  6435              and     #3, r5
  FFF1B332  4B21              add     r2, r1
  FFF1B334  FB228BB0F9FF      mov.l   #unk_FFF9B08B, r2  ; XREF OUT: 0xFFF9B08B:unk_FFF9B08B
  FFF1B33A  EF3F              mov.l   r3, r15
  FFF1B33C  5813              movu.b  [r1], r3
  FFF1B33E  FEC524            movu.b  [r5, r2], r4
  FFF1B341  5BFF              movu.b  r15, r15
  FFF1B343  6C15              shll    #1, r5
  FFF1B345  5343              and     r4, r3
  FFF1B347  FD625F            shll    r5, r15
  FFF1B34A  57F3              or      r15, r3
  FFF1B34C  C313              mov.b   r3, [r1]
  FFF1B34E  02                rts
