; ============================================================================
; Function: sub_FFF71FD9
; Address:  0xFFF71FD9 - 0xFFF72066 (size=141 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF74648 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74660 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74671 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74A6B (sub_FFF749EB) [Code_Near_Call]
;   <- 0xFFF74A7C (sub_FFF749EB) [Code_Near_Call]
;   <- 0xFFF74A8E (sub_FFF749EB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7AB17 (sub_FFF7AB17) [Code_Near_Call]
; ============================================================================

sub_FFF71FD9:
  ; XREF IN: 0xFFF74648(Code_Near_Call), 0xFFF74660(Code_Near_Call), 0xFFF74671(Code_Near_Call), 0xFFF74A6B(Code_Near_Call), 0xFFF74A7C(Code_Near_Call), 0xFFF74A8E(Code_Near_Call)
  FFF71FD9  6E68              pushm   r6-r8
  FFF71FDB  6080              sub     #8, sp
  FFF71FDD  EF38              mov.l   r3, r8
  FFF71FDF  A983              mov.l   8+arg_0[sp], r3
  FFF71FE1  EF27              mov.l   r2, r7
  FFF71FE3  EF16              mov.l   r1, r6
  FFF71FE5  6103              cmp     #0, r3
  FFF71FE7  201C              beq.b   loc_FFF72003  ; XREF OUT: 0xFFF72003:loc_FFF72003
  FFF71FE9  B8B5              movu.w  4[r3], r5
  FFF71FEB  7CC5              btst    #0Ch, r5
  FFF71FED  2016              beq.b   loc_FFF72003  ; XREF OUT: 0xFFF72003:loc_FFF72003
  FFF71FEF  F86500            mov.w   #0, [r6]
  FFF71FF2  6107              cmp     #0, r7
  FFF71FF4  206F              beq.b   loc_FFF72063  ; XREF OUT: 0xFFF72063:loc_FFF72063
  FFF71FF6  F87500            mov.w   #0, [r7]
  FFF71FF9  6108              cmp     #0, r8
  FFF71FFB  2068              beq.b   loc_FFF72063  ; XREF OUT: 0xFFF72063:loc_FFF72063
  FFF71FFD  F88400            mov.b   #0, [r8]
  FFF72000  3F6805            rtsd    #14h, r6-r8
loc_FFF72003:
  ; XREF IN: 0xFFF71FE7(Code_Near_Jump), 0xFFF71FED(Code_Near_Jump)
  FFF72003  EF02              mov.l   sp, r2
  FFF72005  EF41              mov.l   r4, r1
  FFF72007  05108B00          bsr.a   sub_FFF7AB17  ; XREF OUT: 0xFFF7AB17:sub_FFF7AB17
  FFF7200B  988D              mov.w   8+var_2[sp], r5
  FFF7200D  B08B              movu.b  8+var_5[sp], r3
  FFF7200F  725444F8          add     #-7BCh, r5, r4
  FFF72013  B105              movu.b  8+var_4[sp], r5
  FFF72015  6C94              shll    #9, r4
  FFF72017  6C55              shll    #5, r5
  FFF72019  772400FE00        and     #0FE00h, r4
  FFF7201E  7625E001          and     #1E0h, r5
  FFF72022  5745              or      r4, r5
  FFF72024  75231F            and     #1Fh, r3
  FFF72027  5735              or      r3, r5
  FFF72029  C365              mov.b   r5, [r6]
  FFF7202B  6A85              shar    #8, r5
  FFF7202D  806D              mov.b   r5, 1[r6]
  FFF7202F  6107              cmp     #0, r7
  FFF72031  2032              beq.b   loc_FFF72063  ; XREF OUT: 0xFFF72063:loc_FFF72063
  FFF72033  B084              movu.b  8+var_6[sp], r4
  FFF72035  B00D              movu.b  8+var_7[sp], r5
  FFF72037  6CB4              shll    #0Bh, r4
  FFF72039  6C55              shll    #5, r5
  FFF7203B  772400F800        and     #0F800h, r4
  FFF72040  7625E007          and     #7E0h, r5
  FFF72044  FF5345            or      r4, r5, r3
  FFF72047  5805              movu.b  8+var_8[sp], r5
  FFF72049  6A15              shar    #1, r5
  FFF7204B  75251F            and     #1Fh, r5
  FFF7204E  5753              or      r5, r3
  FFF72050  FDA835            shar    #8, r3, r5
  FFF72053  C373              mov.b   r3, [r7]
  FFF72055  807D              mov.b   r5, 1[r7]
  FFF72057  6108              cmp     #0, r8
  FFF72059  12                beq.s   loc_FFF72063  ; XREF OUT: 0xFFF72063:loc_FFF72063
  FFF7205A  6413              and     #1, r3
  FFF7205C  EF35              mov.l   r3, r5
  FFF7205E  751564            mul     #64h, r5 ; 'd'
  FFF72061  C385              mov.b   r5, [r8]
loc_FFF72063:
  ; XREF IN: 0xFFF71FF4(Code_Near_Jump), 0xFFF71FFB(Code_Near_Jump), 0xFFF72031(Code_Near_Jump), 0xFFF72059(Code_Near_Jump)
  FFF72063  3F6805            rtsd    #14h, r6-r8
