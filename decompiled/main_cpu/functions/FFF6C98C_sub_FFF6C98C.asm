; ============================================================================
; Function: sub_FFF6C98C
; Address:  0xFFF6C98C - 0xFFF6C9D8 (size=76 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6CA04 (sub_FFF6C9E2) [Code_Near_Call]
;   <- 0xFFF6CA1C (sub_FFF6C9E2) [Code_Near_Call]
;   <- 0xFFF6CA74 (sub_FFF6CA56) [Code_Near_Call]
; ============================================================================

sub_FFF6C98C:
  ; XREF IN: 0xFFF6CA04(Code_Near_Call), 0xFFF6CA1C(Code_Near_Call), 0xFFF6CA74(Code_Near_Call)
  FFF6C98C  5825              movu.b  [r2], r5
  FFF6C98E  754F30            mov.l   #30h, r15 ; '0'
  FFF6C991  6A45              shar    #4, r5
  FFF6C993  4BF5              add     r15, r5
  FFF6C995  C315              mov.b   r5, [r1]
  FFF6C997  5824              movu.b  [r2], r4
  FFF6C999  754310            mov.l   #10h, r3
  FFF6C99C  EF45              mov.l   r4, r5
  FFF6C99E  FC2335            div     r3, r5
  FFF6C9A1  4F35              mul     r3, r5
  FFF6C9A3  4354              sub     r5, r4
  FFF6C9A5  4BF4              add     r15, r4
  FFF6C9A7  801C              mov.b   r4, 1[r1]
  FFF6C9A9  B02D              movu.b  1[r2], r5
  FFF6C9AB  6A45              shar    #4, r5
  FFF6C9AD  4BF5              add     r15, r5
  FFF6C9AF  809D              mov.b   r5, 3[r1]
  FFF6C9B1  B02D              movu.b  1[r2], r5
  FFF6C9B3  EF54              mov.l   r5, r4
  FFF6C9B5  FC2334            div     r3, r4
  FFF6C9B8  4F34              mul     r3, r4
  FFF6C9BA  4345              sub     r4, r5
  FFF6C9BC  4BF5              add     r15, r5
  FFF6C9BE  8115              mov.b   r5, 4[r1]
  FFF6C9C0  B0A5              movu.b  2[r2], r5
  FFF6C9C2  6A45              shar    #4, r5
  FFF6C9C4  4BF5              add     r15, r5
  FFF6C9C6  8195              mov.b   r5, 6[r1]
  FFF6C9C8  B0A4              movu.b  2[r2], r4
  FFF6C9CA  EF45              mov.l   r4, r5
  FFF6C9CC  FC2335            div     r3, r5
  FFF6C9CF  4F35              mul     r3, r5
  FFF6C9D1  4354              sub     r5, r4
  FFF6C9D3  4BF4              add     r15, r4
  FFF6C9D5  819C              mov.b   r4, 7[r1]
  FFF6C9D7  02                rts
