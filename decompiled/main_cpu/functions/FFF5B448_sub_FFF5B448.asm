; ============================================================================
; Function: sub_FFF5B448
; Address:  0xFFF5B448 - 0xFFF5B46D (size=37 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5B1BE (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B20B (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B258 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2A5 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C814 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C86A (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5B448:
  ; XREF IN: 0xFFF5B1BE(Code_Near_Call), 0xFFF5B20B(Code_Near_Call), 0xFFF5B258(Code_Near_Call), 0xFFF5B2A5(Code_Near_Call), 0xFFF5C814(Code_Near_Call), 0xFFF5C86A(Code_Near_Call)
  FFF5B448  5813              movu.b  [r1], r3
  FFF5B44A  B01C              movu.b  1[r1], r4
  FFF5B44C  FBF6D0            mov.l   #-30h, r15
  FFF5B44F  4BF3              add     r15, r3
  FFF5B451  4BF4              add     r15, r4
  FFF5B453  7613E803          mul     #3E8h, r3
  FFF5B457  751464            mul     #64h, r4 ; 'd'
  FFF5B45A  4B43              add     r4, r3
  FFF5B45C  B094              movu.b  2[r1], r4
  FFF5B45E  B099              movu.b  3[r1], r1
  FFF5B460  4BF4              add     r15, r4
  FFF5B462  63A4              mul     #0Ah, r4
  FFF5B464  4B43              add     r4, r3
  FFF5B466  4BF1              add     r15, r1
  FFF5B468  4B31              add     r3, r1
  FFF5B46A  5F11              movu.w  r1, r1
  FFF5B46C  02                rts
