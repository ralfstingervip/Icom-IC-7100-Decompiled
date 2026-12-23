; ============================================================================
; Function: sub_FFF1B2FB
; Address:  0xFFF1B2FB - 0xFFF1B31B (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B040 (sub_FFF2B021) [Code_Near_Jump]
;   <- 0xFFF3FAE7 (sub_FFF3F9EA) [Code_Near_Call]
; ============================================================================

sub_FFF1B2FB:
  ; XREF IN: 0xFFF2B040(Code_Near_Jump), 0xFFF3FAE7(Code_Near_Call)
  FFF1B2FB  5B22              movu.b  r2, r2
  FFF1B2FD  FDA124            shar    #1, r2, r4
  FFF1B300  5B44              movu.b  r4, r4
  FFF1B302  4B41              add     r4, r1
  FFF1B304  EF35              mov.l   r3, r5
  FFF1B306  5813              movu.b  [r1], r3
  FFF1B308  7C02              btst    #0, r2
  FFF1B30A  1E                bne.s   loc_FFF1B310  ; XREF OUT: 0xFFF1B310:loc_FFF1B310
  FFF1B30B  64F3              and     #0Fh, r3
  FFF1B30D  6C45              shll    #4, r5
  FFF1B30F  0F                bra.s   loc_FFF1B316  ; XREF OUT: 0xFFF1B316:loc_FFF1B316
loc_FFF1B310:
  ; XREF IN: 0xFFF1B30A(Code_Near_Jump)
  FFF1B310  7623F000          and     #0F0h, r3
  FFF1B314  64F5              and     #0Fh, r5
loc_FFF1B316:
  ; XREF IN: 0xFFF1B30F(Code_Near_Jump)
  FFF1B316  5753              or      r5, r3
  FFF1B318  C313              mov.b   r3, [r1]
  FFF1B31A  02                rts
