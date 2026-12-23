; ============================================================================
; Function: sub_FFF56332
; Address:  0xFFF56332 - 0xFFF5637B (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF32141 (sub_FFF32128) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF56332:
  ; XREF IN: 0xFFF32141(Code_Near_Call)
  FFF56332  7EA6              push.l  r6
  FFF56334  6040              sub     #4, sp
  FFF56336  EF25              mov.l   r2, r5
  FFF56338  5822              movu.b  [r2], r2
  FFF5633A  EF16              mov.l   r1, r6
  FFF5633C  6C82              shll    #8, r2
  FFF5633E  495201            add     1[r5], r2
  FFF56341  5F22              movu.w  r2, r2
  FFF56343  EF01              mov.l   sp, r1
  FFF56345  6633              mov.l   #3, r3
  FFF56347  05C346FC          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF5634B  5804              movu.b  4+var_4[sp], r4
  FFF5634D  754330            mov.l   #30h, r3 ; '0'
  FFF56350  64F4              and     #0Fh, r4
  FFF56352  4B34              add     r3, r4
  FFF56354  C364              mov.b   r4, [r6]
  FFF56356  B00D              movu.b  4+var_3[sp], r5
  FFF56358  6A45              shar    #4, r5
  FFF5635A  4B35              add     r3, r5
  FFF5635C  806D              mov.b   r5, 1[r6]
  FFF5635E  B00D              movu.b  4+var_3[sp], r5
  FFF56360  64F5              and     #0Fh, r5
  FFF56362  4B35              add     r3, r5
  FFF56364  80E5              mov.b   r5, 2[r6]
  FFF56366  B085              movu.b  4+var_2[sp], r5
  FFF56368  6A45              shar    #4, r5
  FFF5636A  4B35              add     r3, r5
  FFF5636C  80ED              mov.b   r5, 3[r6]
  FFF5636E  B085              movu.b  4+var_2[sp], r5
  FFF56370  64F5              and     #0Fh, r5
  FFF56372  4B35              add     r3, r5
  FFF56374  8165              mov.b   r5, 4[r6]
  FFF56376  816B              mov.b   r3, 5[r6]
  FFF56378  3F6602            rtsd    #8, r6-r6
