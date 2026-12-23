; ============================================================================
; Function: sub_FFF40F96
; Address:  0xFFF40F96 - 0xFFF41013 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40BE6 (sub_FFF40B62) [Code_Near_Call]
; ============================================================================

sub_FFF40F96:
  ; XREF IN: 0xFFF40BE6(Code_Near_Call)
  FFF40F96  6E67              pushm   r6-r7
  FFF40F98  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF40F9E  592733            movu.b  33h[r2], r7
  FFF40FA1  CF13              mov.b   r1, r3
  FFF40FA3  FF2427            add     r2, r7, r4
  FFF40FA6  CD4522            mov.b   22h[r4], r5
  FFF40FA9  C74122            mov.b   r1, 22h[r4]
  FFF40FAC  592131            movu.b  31h[r2], r1
  FFF40FAF  592F32            movu.b  32h[r2], r15
  FFF40FB2  4353              sub     r5, r3
  FFF40FB4  FE5125            mov.w   [r1, r2], r5
  FFF40FB7  FDC1F4            shll    #1, r15, r4
  FFF40FBA  4B24              add     r2, r4
  FFF40FBC  FE1123            mov.w   r3, [r1, r2]
  FFF40FBF  4B53              add     r5, r3
  FFF40FC1  99CD              mov.w   0Eh[r4], r5
  FFF40FC3  91CB              mov.w   r3, 0Eh[r4]
  FFF40FC5  4B53              add     r5, r3
  FFF40FC7  9ACD              mov.w   16h[r4], r5
  FFF40FC9  92CB              mov.w   r3, 16h[r4]
  FFF40FCB  4B53              add     r5, r3
  FFF40FCD  EFF5              mov.l   r15, r5
  FFF40FCF  6415              and     #1, r5
  FFF40FD1  FDC154            shll    #1, r5, r4
  FFF40FD4  711501            add     #1, r1, r5
  FFF40FD7  4B24              add     r2, r4
  FFF40FD9  C72531            mov.b   r5, 31h[r2]
  FFF40FDC  5B55              movu.b  r5, r5
  FFF40FDE  9BCE              mov.w   1Eh[r4], r6
  FFF40FE0  93CB              mov.w   r3, 1Eh[r4]
  FFF40FE2  6175              cmp     #7, r5
  FFF40FE4  2906              blt.b   loc_FFF40FEA  ; XREF OUT: 0xFFF40FEA:loc_FFF40FEA
  FFF40FE6  F9243100          mov.b   #0, 31h[r2]
loc_FFF40FEA:
  ; XREF IN: 0xFFF40FE4(Code_Near_Jump)
  FFF40FEA  71F501            add     #1, r15, r5
  FFF40FED  C72532            mov.b   r5, 32h[r2]
  FFF40FF0  5B55              movu.b  r5, r5
  FFF40FF2  6145              cmp     #4, r5
  FFF40FF4  2906              blt.b   loc_FFF40FFA  ; XREF OUT: 0xFFF40FFA:loc_FFF40FFA
  FFF40FF6  F9243200          mov.b   #0, 32h[r2]
loc_FFF40FFA:
  ; XREF IN: 0xFFF40FF4(Code_Near_Jump)
  FFF40FFA  717501            add     #1, r7, r5
  FFF40FFD  C72533            mov.b   r5, 33h[r2]
  FFF41000  5B55              movu.b  r5, r5
  FFF41002  61C5              cmp     #0Ch, r5
  FFF41004  2906              blt.b   loc_FFF4100A  ; XREF OUT: 0xFFF4100A:loc_FFF4100A
  FFF41006  F9243300          mov.b   #0, 33h[r2]
loc_FFF4100A:
  ; XREF IN: 0xFFF41004(Code_Near_Jump)
  FFF4100A  DF33              mov.w   r3, r3
  FFF4100C  4B36              add     r3, r6
  FFF4100E  DF61              mov.w   r6, r1
  FFF41010  3F6702            rtsd    #8, r6-r7
