; ============================================================================
; Function: sub_FFF749EB
; Address:  0xFFF749EB - 0xFFF74A9C (size=177 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF74ADC (sub_FFF74A9C) [Code_Near_Call]
;   <- 0xFFF74B06 (sub_FFF74A9C) [Code_Near_Call]
;   <- 0xFFF74C42 (sub_FFF74BA4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF73D6D (sub_FFF73D6D) [Code_Near_Call]
;   -> 0xFFF71FD9 (sub_FFF71FD9) [Code_Near_Call]
; ============================================================================

sub_FFF749EB:
  ; XREF IN: 0xFFF74ADC(Code_Near_Call), 0xFFF74B06(Code_Near_Call), 0xFFF74C42(Code_Near_Call)
  FFF749EB  6E68              pushm   r6-r8
  FFF749ED  EF48              mov.l   r4, r8
  FFF749EF  FD8835            shlr    #8, r3, r5
  FFF749F2  A98C              mov.l   arg_C[sp], r4
  FFF749F4  8693              mov.b   r3, 1Ah[r1]
  FFF749F6  869D              mov.b   r5, 1Bh[r1]
  FFF749F8  FD9035            shlr    #10h, r3, r5
  FFF749FB  8515              mov.b   r5, 14h[r1]
  FFF749FD  6983              shlr    #18h, r3
  FFF749FF  FDA845            shar    #8, r4, r5
  FFF74A02  851B              mov.b   r3, 15h[r1]
  FFF74A04  8714              mov.b   r4, 1Ch[r1]
  FFF74A06  871D              mov.b   r5, 1Dh[r1]
  FFF74A08  FDB045            shar    #10h, r4, r5
  FFF74A0B  6B84              shar    #18h, r4
  FFF74A0D  EF27              mov.l   r2, r7
  FFF74A0F  8795              mov.b   r5, 1Eh[r1]
  FFF74A11  879C              mov.b   r4, 1Fh[r1]
  FFF74A13  66B3              mov.l   #0Bh, r3
  FFF74A15  754220            mov.l   #20h, r2 ; ' '
  FFF74A18  EF16              mov.l   r1, r6
  FFF74A1A  7F88              sstr.b
  FFF74A1C  5875              movu.b  [r7], r5
  FFF74A1E  75552E            cmp     #2Eh, r5 ; '.'
  FFF74A21  211A              bne.b   loc_FFF74A3B  ; XREF OUT: 0xFFF74A3B:loc_FFF74A3B
  FFF74A23  EF71              mov.l   r7, r1
  FFF74A25  6602              mov.l   #0, r2
  FFF74A27  FB36FF            mov.l   #-1, r3
  FFF74A2A  7F80              suntil.b
  FFF74A2C  EF72              mov.l   r7, r2
  FFF74A2E  EF35              mov.l   r3, r5
  FFF74A30  FB36FE            mov.l   #-2, r3
  FFF74A33  4353              sub     r5, r3
  FFF74A35  EF61              mov.l   r6, r1
  FFF74A37  7F8F              smovf
  FFF74A39  2E23              bra.b   loc_FFF74A5C  ; XREF OUT: 0xFFF74A5C:loc_FFF74A5C
loc_FFF74A3B:
  ; XREF IN: 0xFFF74A21(Code_Near_Jump)
  FFF74A3B  75442E            mov.l   #2Eh, r4 ; '.'
  FFF74A3E  6683              mov.l   #8, r3
  FFF74A40  EF72              mov.l   r7, r2
  FFF74A42  EF61              mov.l   r6, r1
  FFF74A44  3929F3            bsr.w   sub_FFF73D6D  ; XREF OUT: 0xFFF73D6D:sub_FFF73D6D
  FFF74A47  FF2271            add     r7, r1, r2
  FFF74A4A  FD3825            movu.b  [r2+], r5
  FFF74A4D  75552E            cmp     #2Eh, r5 ; '.'
  FFF74A50  210C              bne.b   loc_FFF74A5C  ; XREF OUT: 0xFFF74A5C:loc_FFF74A5C
  FFF74A52  716108            add     #8, r6, r1
  FFF74A55  6604              mov.l   #0, r4
  FFF74A57  6633              mov.l   #3, r3
  FFF74A59  3914F3            bsr.w   sub_FFF73D6D  ; XREF OUT: 0xFFF73D6D:sub_FFF73D6D
loc_FFF74A5C:
  ; XREF IN: 0xFFF74A39(Code_Near_Jump), 0xFFF74A50(Code_Near_Jump)
  FFF74A5C  AA05              mov.l   arg_10[sp], r5
  FFF74A5E  7EA5              push.l  r5
  FFF74A60  A90C              mov.l   4+arg_0[sp], r4
  FFF74A62  71630D            add     #0Dh, r6, r3
  FFF74A65  71620E            add     #0Eh, r6, r2
  FFF74A68  716110            add     #10h, r6, r1
  FFF74A6B  396ED5            bsr.w   sub_FFF71FD9  ; XREF OUT: 0xFFF71FD9:sub_FFF71FD9
  FFF74A6E  6240              add     #4, sp
  FFF74A70  6603              mov.l   #0, r3
  FFF74A72  7EA3              push.l  r3
  FFF74A74  A984              mov.l   4+arg_4[sp], r4
  FFF74A76  716216            add     #16h, r6, r2
  FFF74A79  716118            add     #18h, r6, r1
  FFF74A7C  395DD5            bsr.w   sub_FFF71FD9  ; XREF OUT: 0xFFF71FD9:sub_FFF71FD9
  FFF74A7F  6240              add     #4, sp
  FFF74A81  AA05              mov.l   arg_10[sp], r5
  FFF74A83  7EA5              push.l  r5
  FFF74A85  A98C              mov.l   4+arg_8[sp], r4
  FFF74A87  6603              mov.l   #0, r3
  FFF74A89  716112            add     #12h, r6, r1
  FFF74A8C  EF32              mov.l   r3, r2
  FFF74A8E  394BD5            bsr.w   sub_FFF71FD9  ; XREF OUT: 0xFFF71FD9:sub_FFF71FD9
  FFF74A91  6240              add     #4, sp
  FFF74A93  C7680B            mov.b   r8, 0Bh[r6]
  FFF74A96  3C6C00            mov.b   #0, 0Ch[r6]
  FFF74A99  3F6803            rtsd    #0Ch, r6-r8
