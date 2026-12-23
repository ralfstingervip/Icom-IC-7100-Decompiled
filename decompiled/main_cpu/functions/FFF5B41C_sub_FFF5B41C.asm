; ============================================================================
; Function: sub_FFF5B41C
; Address:  0xFFF5B41C - 0xFFF5B448 (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5B1FD (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B297 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C85B (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5B41C:
  ; XREF IN: 0xFFF5B1FD(Code_Near_Call), 0xFFF5B297(Code_Near_Call), 0xFFF5C85B(Code_Near_Call)
  FFF5B41C  5813              movu.b  [r1], r3
  FFF5B41E  B01D              movu.b  1[r1], r5
  FFF5B420  FBF6D0            mov.l   #-30h, r15
  FFF5B423  4BF3              add     r15, r3
  FFF5B425  4BF5              add     r15, r5
  FFF5B427  751364            mul     #64h, r3 ; 'd'
  FFF5B42A  63A5              mul     #0Ah, r5
  FFF5B42C  4B53              add     r5, r3
  FFF5B42E  B095              movu.b  2[r1], r5
  FFF5B430  B09C              movu.b  3[r1], r4
  FFF5B432  4BF5              add     r15, r5
  FFF5B434  4B53              add     r5, r3
  FFF5B436  4BF4              add     r15, r4
  FFF5B438  B111              movu.b  4[r1], r1
  FFF5B43A  75133C            mul     #3Ch, r3 ; '<'
  FFF5B43D  63A4              mul     #0Ah, r4
  FFF5B43F  4B43              add     r4, r3
  FFF5B441  4BF1              add     r15, r1
  FFF5B443  4B31              add     r3, r1
  FFF5B445  5F11              movu.w  r1, r1
  FFF5B447  02                rts
