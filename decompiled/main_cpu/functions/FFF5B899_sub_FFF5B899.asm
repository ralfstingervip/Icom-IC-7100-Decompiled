; ============================================================================
; Function: sub_FFF5B899
; Address:  0xFFF5B899 - 0xFFF5B8E1 (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3344E (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF5BEB8 (sub_FFF5BE97) [Code_Near_Call]
; ============================================================================

sub_FFF5B899:
  ; XREF IN: 0xFFF3344E(Code_Near_Call), 0xFFF5BEB8(Code_Near_Call)
  FFF5B899  5824              movu.b  [r2], r4
  FFF5B89B  FBF6D0            mov.l   #-30h, r15
  FFF5B89E  4BF4              add     r15, r4
  FFF5B8A0  63A4              mul     #0Ah, r4
  FFF5B8A2  C314              mov.b   r4, [r1]
  FFF5B8A4  B02D              movu.b  1[r2], r5
  FFF5B8A6  4BF5              add     r15, r5
  FFF5B8A8  4B54              add     r5, r4
  FFF5B8AA  C314              mov.b   r4, [r1]
  FFF5B8AC  B0A3              movu.b  2[r2], r3
  FFF5B8AE  B0AD              movu.b  3[r2], r5
  FFF5B8B0  B124              movu.b  4[r2], r4
  FFF5B8B2  4BF3              add     r15, r3
  FFF5B8B4  4BF5              add     r15, r5
  FFF5B8B6  76131027          mul     #2710h, r3
  FFF5B8BA  7615E803          mul     #3E8h, r5
  FFF5B8BE  4BF4              add     r15, r4
  FFF5B8C0  4B53              add     r5, r3
  FFF5B8C2  751464            mul     #64h, r4 ; 'd'
  FFF5B8C5  4B43              add     r4, r3
  FFF5B8C7  B12C              movu.b  5[r2], r4
  FFF5B8C9  B1A5              movu.b  6[r2], r5
  FFF5B8CB  4BF4              add     r15, r4
  FFF5B8CD  63A4              mul     #0Ah, r4
  FFF5B8CF  4B43              add     r4, r3
  FFF5B8D1  4BF5              add     r15, r5
  FFF5B8D3  4B53              add     r5, r3
  FFF5B8D5  FDA835            shar    #8, r3, r5
  FFF5B8D8  801D              mov.b   r5, 1[r1]
  FFF5B8DA  8093              mov.b   r3, 2[r1]
  FFF5B8DC  C5210803          mov.b   8[r2], 3[r1]
  FFF5B8E0  02                rts
