; ============================================================================
; Function: sub_FFF40F69
; Address:  0xFFF40F69 - 0xFFF40F96 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40BDE (sub_FFF40B62) [Code_Near_Call]
; ============================================================================

sub_FFF40F69:
  ; XREF IN: 0xFFF40BDE(Code_Near_Call)
  FFF40F69  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF40F6F  592532            movu.b  32h[r2], r5
  FFF40F72  CF11              mov.b   r1, r1
  FFF40F74  6415              and     #1, r5
  FFF40F76  FF2325            add     r2, r5, r3
  FFF40F79  CD342E            mov.b   2Eh[r3], r4
  FFF40F7C  CD2530            mov.b   30h[r2], r5
  FFF40F7F  DF44              mov.w   r4, r4
  FFF40F81  4314              sub     r1, r4
  FFF40F83  6A14              shar    #1, r4
  FFF40F85  C7312E            mov.b   r1, 2Eh[r3]
  FFF40F88  C72430            mov.b   r4, 30h[r2]
  FFF40F8B  DF44              mov.w   r4, r4
  FFF40F8D  DF51              mov.w   r5, r1
  FFF40F8F  4341              sub     r4, r1
  FFF40F91  6A11              shar    #1, r1
  FFF40F93  CF11              mov.b   r1, r1
  FFF40F95  02                rts
