; ============================================================================
; Function: sub_FFF5B3F8
; Address:  0xFFF5B3F8 - 0xFFF5B41C (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5B1B0 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B24A (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C805 (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5B3F8:
  ; XREF IN: 0xFFF5B1B0(Code_Near_Call), 0xFFF5B24A(Code_Near_Call), 0xFFF5C805(Code_Near_Call)
  FFF5B3F8  5814              movu.b  [r1], r4
  FFF5B3FA  FBF6D0            mov.l   #-30h, r15
  FFF5B3FD  B01D              movu.b  1[r1], r5
  FFF5B3FF  4BF4              add     r15, r4
  FFF5B401  63A4              mul     #0Ah, r4
  FFF5B403  FF235F            add     r5, r15, r3
  FFF5B406  4B43              add     r4, r3
  FFF5B408  B094              movu.b  2[r1], r4
  FFF5B40A  B099              movu.b  3[r1], r1
  FFF5B40C  4BF4              add     r15, r4
  FFF5B40E  75133C            mul     #3Ch, r3 ; '<'
  FFF5B411  63A4              mul     #0Ah, r4
  FFF5B413  4B43              add     r4, r3
  FFF5B415  4BF1              add     r15, r1
  FFF5B417  4B31              add     r3, r1
  FFF5B419  5F11              movu.w  r1, r1
  FFF5B41B  02                rts
