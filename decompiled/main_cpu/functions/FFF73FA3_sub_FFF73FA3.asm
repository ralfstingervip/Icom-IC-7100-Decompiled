; ============================================================================
; Function: sub_FFF73FA3
; Address:  0xFFF73FA3 - 0xFFF74196 (size=499 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF74386 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74405 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF75302 (sub_FFF752B1) [Code_Near_Call]
;   <- 0xFFF75761 (sub_FFF7572D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF73E8F (sub_FFF73E8F) [Code_Near_Call]
;   -> 0xFFF73EED (sub_FFF73EED) [Code_Near_Call]
;   -> 0xFFF73D6D (sub_FFF73D6D) [Code_Near_Call]
;   -> 0xFFF71F74 (sub_FFF71F74) [Code_Near_Call]
;   -> 0xFFF73E6E (sub_FFF73E6E) [Code_Near_Call]
; ============================================================================

sub_FFF73FA3:
  ; XREF IN: 0xFFF74386(Code_Near_Call), 0xFFF74405(Code_Near_Call), 0xFFF75302(Code_Near_Call), 0xFFF75761(Code_Near_Call)
  FFF73FA3  6E6B              pushm   r6-r11
  FFF73FA5  6080              sub     #8, sp
  FFF73FA7  AB1D              mov.l   34h[r1], r5
  FFF73FA9  EF3B              mov.l   r3, r11
  FFF73FAB  ED591E            mov.l   78h[r5], r9
  FFF73FAE  EF27              mov.l   r2, r7
  FFF73FB0  EF1A              mov.l   r1, r10
  FFF73FB2  AABE              mov.l   2Ch[r3], r6
loc_FFF73FB4:
  ; XREF IN: 0xFFF73FDA(Code_Near_Jump)
  FFF73FB4  EFA1              mov.l   r10, r1
  FFF73FB6  EF73              mov.l   r7, r3
  FFF73FB8  EF62              mov.l   r6, r2
  FFF73FBA  39D5FE            bsr.w   sub_FFF73E8F  ; XREF OUT: 0xFFF73E8F:sub_FFF73E8F
  FFF73FBD  755120            cmp     #20h, r1 ; ' '
  FFF73FC0  2805              bge.b   loc_FFF73FC5  ; XREF OUT: 0xFFF73FC5:loc_FFF73FC5
  FFF73FC2  38B801            bra.w   loc_FFF7417A  ; XREF OUT: 0xFFF7417A:loc_FFF7417A
loc_FFF73FC5:
  ; XREF IN: 0xFFF73FC0(Code_Near_Jump)
  FFF73FC5  ED9522            mov.l   88h[r9], r5
  FFF73FC8  ED7801            mov.l   4[r7], r8
  FFF73FCB  6015              sub     #1, r5
  FFF73FCD  5365              and     r6, r5
  FFF73FCF  4B58              add     r5, r8
  FFF73FD1  5885              movu.b  [r8], r5
  FFF73FD3  7555E5            cmp     #-1Bh, r5
  FFF73FD6  1E                bne.s   loc_FFF73FDC  ; XREF OUT: 0xFFF73FDC:loc_FFF73FDC
  FFF73FD7  716620            add     #20h, r6, r6 ; ' '
  FFF73FDA  2EDA              bra.b   loc_FFF73FB4  ; XREF OUT: 0xFFF73FB4:loc_FFF73FB4
loc_FFF73FDC:
  ; XREF IN: 0xFFF73FD6(Code_Near_Jump)
  FFF73FDC  6105              cmp     #0, r5
  FFF73FDE  3A9C01            beq.w   loc_FFF7417A  ; XREF OUT: 0xFFF7417A:loc_FFF7417A
  FFF73FE1  59840B            movu.b  0Bh[r8], r4
  FFF73FE4  EF45              mov.l   r4, r5
  FFF73FE6  75253F            and     #3Fh, r5 ; '?'
  FFF73FE9  61F5              cmp     #0Fh, r5
  FFF73FEB  2113              bne.b   loc_FFF73FFE  ; XREF OUT: 0xFFF73FFE:loc_FFF73FFE
  FFF73FED  E7B60B            mov.l   r6, 2Ch[r11]
  FFF73FF0  EFA1              mov.l   r10, r1
  FFF73FF2  EF73              mov.l   r7, r3
  FFF73FF4  EFB4              mov.l   r11, r4
  FFF73FF6  EF82              mov.l   r8, r2
  FFF73FF8  39F5FE            bsr.w   sub_FFF73EED  ; XREF OUT: 0xFFF73EED:sub_FFF73EED
  FFF73FFB  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF73FFE:
  ; XREF IN: 0xFFF73FEB(Code_Near_Jump)
  FFF73FFE  7C44              btst    #4, r4
  FFF74000  16                beq.s   loc_FFF74006  ; XREF OUT: 0xFFF74006:loc_FFF74006
  FFF74001  7C34              btst    #3, r4
  FFF74003  3B8701            bne.w   loc_FFF7418A  ; XREF OUT: 0xFFF7418A:loc_FFF7418A
loc_FFF74006:
  ; XREF IN: 0xFFF74000(Code_Near_Jump)
  FFF74006  E1AB03            mov.l   0Ch[r10], [r11]
  FFF74009  598515            movu.b  15h[r8], r5
  FFF7400C  598414            movu.b  14h[r8], r4
  FFF7400F  6D85              shll    #18h, r5
  FFF74011  6D04              shll    #10h, r4
  FFF74013  FF2354            add     r5, r4, r3
  FFF74016  59841B            movu.b  1Bh[r8], r4
  FFF74019  6C84              shll    #8, r4
  FFF7401B  4B43              add     r4, r3
  FFF7401D  49831A            add     1Ah[r8], r3
  FFF74020  E7B301            mov.l   r3, 4[r11]
  FFF74023  7DF3              btst    #1Fh, r3
  FFF74025  3B6501            bne.w   loc_FFF7418A  ; XREF OUT: 0xFFF7418A:loc_FFF7418A
  FFF74028  59850B            movu.b  0Bh[r8], r5
  FFF7402B  E7B509            mov.l   r5, 24h[r11]
  FFF7402E  F5830B            btst    #3, 0Bh[r8].b
  FFF74031  2010              beq.b   loc_FFF74041  ; XREF OUT: 0xFFF74041:loc_FFF74041
  FFF74033  F9B40E04          mov.b   #4, 0Eh[r11]
  FFF74037  F9B60400          mov.l   #0, 10h[r11]
  FFF7403B  718908            add     #8, r8, r9
  FFF7403E  389100            bra.w   loc_FFF740CF  ; XREF OUT: 0xFFF740CF:loc_FFF740CF
loc_FFF74041:
  ; XREF IN: 0xFFF74031(Code_Near_Jump)
  FFF74041  F9BA042401        mov.l   #124h, 10h[r11]
  FFF74046  59840B            movu.b  0Bh[r8], r4
  FFF74049  7C04              btst    #0, r4
  FFF7404B  19                bne.s   loc_FFF74054  ; XREF OUT: 0xFFF74054:loc_FFF74054
  FFF7404C  F9BA04B601        mov.l   #1B6h, 10h[r11]
  FFF74051  59840B            movu.b  0Bh[r8], r4
loc_FFF74054:
  ; XREF IN: 0xFFF7404B(Code_Near_Jump)
  FFF74054  7C44              btst    #4, r4
  FFF74056  12                beq.s   loc_FFF74060  ; XREF OUT: 0xFFF74060:loc_FFF74060
  FFF74057  F9B40E02          mov.b   #2, 0Eh[r11]
  FFF7405B  718908            add     #8, r8, r9
  FFF7405E  2E5B              bra.b   loc_FFF740B9  ; XREF OUT: 0xFFF740B9:loc_FFF740B9
loc_FFF74060:
  ; XREF IN: 0xFFF74056(Code_Near_Jump)
  FFF74060  F9B40E01          mov.b   #1, 0Eh[r11]
  FFF74064  718908            add     #8, r8, r9
  FFF74067  5894              movu.b  [r9], r4
  FFF74069  755445            cmp     #45h, r4 ; 'E'
  FFF7406C  2111              bne.b   loc_FFF7407D  ; XREF OUT: 0xFFF7407D:loc_FFF7407D
  FFF7406E  599501            movu.b  1[r9], r5
  FFF74071  755558            cmp     #58h, r5 ; 'X'
  FFF74074  19                bne.s   loc_FFF7407D  ; XREF OUT: 0xFFF7407D:loc_FFF7407D
  FFF74075  599502            movu.b  2[r9], r5
  FFF74078  755545            cmp     #45h, r5 ; 'E'
  FFF7407B  203E              beq.b   loc_FFF740B9  ; XREF OUT: 0xFFF740B9:loc_FFF740B9
loc_FFF7407D:
  ; XREF IN: 0xFFF7406C(Code_Near_Jump), 0xFFF74074(Code_Near_Jump)
  FFF7407D  755443            cmp     #43h, r4 ; 'C'
  FFF74080  2111              bne.b   loc_FFF74091  ; XREF OUT: 0xFFF74091:loc_FFF74091
  FFF74082  599501            movu.b  1[r9], r5
  FFF74085  75554F            cmp     #4Fh, r5 ; 'O'
  FFF74088  19                bne.s   loc_FFF74091  ; XREF OUT: 0xFFF74091:loc_FFF74091
  FFF74089  599502            movu.b  2[r9], r5
  FFF7408C  75554D            cmp     #4Dh, r5 ; 'M'
  FFF7408F  202A              beq.b   loc_FFF740B9  ; XREF OUT: 0xFFF740B9:loc_FFF740B9
loc_FFF74091:
  ; XREF IN: 0xFFF74080(Code_Near_Jump), 0xFFF74088(Code_Near_Jump)
  FFF74091  755444            cmp     #44h, r4 ; 'D'
  FFF74094  2111              bne.b   loc_FFF740A5  ; XREF OUT: 0xFFF740A5:loc_FFF740A5
  FFF74096  599501            movu.b  1[r9], r5
  FFF74099  75554C            cmp     #4Ch, r5 ; 'L'
  FFF7409C  19                bne.s   loc_FFF740A5  ; XREF OUT: 0xFFF740A5:loc_FFF740A5
  FFF7409D  599502            movu.b  2[r9], r5
  FFF740A0  75554C            cmp     #4Ch, r5 ; 'L'
  FFF740A3  2016              beq.b   loc_FFF740B9  ; XREF OUT: 0xFFF740B9:loc_FFF740B9
loc_FFF740A5:
  ; XREF IN: 0xFFF74094(Code_Near_Jump), 0xFFF7409C(Code_Near_Jump)
  FFF740A5  755442            cmp     #42h, r4 ; 'B'
  FFF740A8  211A              bne.b   loc_FFF740C2  ; XREF OUT: 0xFFF740C2:loc_FFF740C2
  FFF740AA  599501            movu.b  1[r9], r5
  FFF740AD  755541            cmp     #41h, r5 ; 'A'
  FFF740B0  2112              bne.b   loc_FFF740C2  ; XREF OUT: 0xFFF740C2:loc_FFF740C2
  FFF740B2  599502            movu.b  2[r9], r5
  FFF740B5  755554            cmp     #54h, r5 ; 'T'
  FFF740B8  1A                bne.s   loc_FFF740C2  ; XREF OUT: 0xFFF740C2:loc_FFF740C2
loc_FFF740B9:
  ; XREF IN: 0xFFF7405E(Code_Near_Jump), 0xFFF7407B(Code_Near_Jump), 0xFFF7408F(Code_Near_Jump), 0xFFF740A3(Code_Near_Jump)
  FFF740B9  EDB504            mov.l   10h[r11], r5
  FFF740BC  753549            or      #49h, r5 ; 'I'
  FFF740BF  E7B504            mov.l   r5, 10h[r11]
loc_FFF740C2:
  ; XREF IN: 0xFFF740A8(Code_Near_Jump), 0xFFF740B0(Code_Near_Jump), 0xFFF740B8(Code_Near_Jump)
  FFF740C2  F5810B            btst    #1, 0Bh[r8].b
  FFF740C5  12                beq.s   loc_FFF740CF  ; XREF OUT: 0xFFF740CF:loc_FFF740CF
  FFF740C6  EDB504            mov.l   10h[r11], r5
  FFF740C9  7525C0            and     #-40h, r5
  FFF740CC  E7B504            mov.l   r5, 10h[r11]
loc_FFF740CF:
  ; XREF IN: 0xFFF7403E(Code_Near_Jump), 0xFFF740C5(Code_Near_Jump)
  FFF740CF  59841D            movu.b  1Dh[r8], r4
  FFF740D2  59851E            movu.b  1Eh[r8], r5
  FFF740D5  6C84              shll    #8, r4
  FFF740D7  49841C            add     1Ch[r8], r4
  FFF740DA  6D05              shll    #10h, r5
  FFF740DC  4B54              add     r5, r4
  FFF740DE  59851F            movu.b  1Fh[r8], r5
  FFF740E1  EF82              mov.l   r8, r2
  FFF740E3  6D85              shll    #18h, r5
  FFF740E5  4B54              add     r5, r4
  FFF740E7  E7B405            mov.l   r4, 14h[r11]
  FFF740EA  5885              movu.b  [r8], r5
  FFF740EC  6155              cmp     #5, r5
  FFF740EE  210D              bne.b   loc_FFF740FB  ; XREF OUT: 0xFFF740FB:loc_FFF740FB
  FFF740F0  EF01              mov.l   sp, r1
  FFF740F2  6683              mov.l   #8, r3
  FFF740F4  7F8F              smovf
  FFF740F6  F804E5            mov.b   #-1Bh, 8+var_8[sp]
  FFF740F9  EF02              mov.l   sp, r2
loc_FFF740FB:
  ; XREF IN: 0xFFF740EE(Code_Near_Jump)
  FFF740FB  EDB702            mov.l   8[r11], r7
  FFF740FE  754420            mov.l   #20h, r4 ; ' '
  FFF74101  6683              mov.l   #8, r3
  FFF74103  EF71              mov.l   r7, r1
  FFF74105  3968FC            bsr.w   sub_FFF73D6D  ; XREF OUT: 0xFFF73D6D:sub_FFF73D6D
  FFF74108  75452E            mov.l   #2Eh, r5 ; '.'
  FFF7410B  FE0175            mov.b   r5, [r1, r7]
  FFF7410E  6211              add     #1, r1
  FFF74110  4B17              add     r1, r7
  FFF74112  EF92              mov.l   r9, r2
  FFF74114  754420            mov.l   #20h, r4 ; ' '
  FFF74117  6633              mov.l   #3, r3
  FFF74119  EF71              mov.l   r7, r1
  FFF7411B  3952FC            bsr.w   sub_FFF73D6D  ; XREF OUT: 0xFFF73D6D:sub_FFF73D6D
  FFF7411E  6101              cmp     #0, r1
  FFF74120  1C                bne.s   loc_FFF74124  ; XREF OUT: 0xFFF74124:loc_FFF74124
  FFF74121  FB16FF            mov.l   #-1, r1
loc_FFF74124:
  ; XREF IN: 0xFFF74120(Code_Near_Jump)
  FFF74124  EDB402            mov.l   8[r11], r4
  FFF74127  71830E            add     #0Eh, r8, r3
  FFF7412A  FF0547            sub     r4, r7, r5
  FFF7412D  4B15              add     r1, r5
  FFF7412F  D7B506            mov.w   r5, 0Ch[r11]
  FFF74132  6605              mov.l   #0, r5
  FFF74134  FE0175            mov.b   r5, [r1, r7]
  FFF74137  59840D            movu.b  0Dh[r8], r4
  FFF7413A  718210            add     #10h, r8, r2
  FFF7413D  FD7884C800        div     #0C8h, r4
  FFF74142  71B118            add     #18h, r11, r1
  FFF74145  392FDE            bsr.w   sub_FFF71F74  ; XREF OUT: 0xFFF71F74:sub_FFF71F74
  FFF74148  718316            add     #16h, r8, r3
  FFF7414B  718218            add     #18h, r8, r2
  FFF7414E  71B11C            add     #1Ch, r11, r1
  FFF74151  6604              mov.l   #0, r4
  FFF74153  3921DE            bsr.w   sub_FFF71F74  ; XREF OUT: 0xFFF71F74:sub_FFF71F74
  FFF74156  6603              mov.l   #0, r3
  FFF74158  718212            add     #12h, r8, r2
  FFF7415B  71B120            add     #20h, r11, r1 ; ' '
  FFF7415E  EF34              mov.l   r3, r4
  FFF74160  3914DE            bsr.w   sub_FFF71F74  ; XREF OUT: 0xFFF71F74:sub_FFF71F74
  FFF74163  EF81              mov.l   r8, r1
  FFF74165  3909FD            bsr.w   sub_FFF73E6E  ; XREF OUT: 0xFFF73E6E:sub_FFF73E6E
  FFF74168  716520            add     #20h, r6, r5 ; ' '
  FFF7416B  E7B10A            mov.l   r1, 28h[r11]
  FFF7416E  E7B60B            mov.l   r6, 2Ch[r11]
  FFF74171  E7B50C            mov.l   r5, 30h[r11]
  FFF74174  754120            mov.l   #20h, r1 ; ' '
  FFF74177  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF7417A:
  ; XREF IN: 0xFFF73FC2(Code_Near_Jump), 0xFFF73FDE(Code_Near_Jump)
  FFF7417A  E7B60C            mov.l   r6, 30h[r11]
  FFF7417D  6101              cmp     #0, r1
  FFF7417F  2914              blt.b   loc_FFF74193  ; XREF OUT: 0xFFF74193:loc_FFF74193
  FFF74181  6101              cmp     #0, r1
  FFF74183  200E              beq.b   loc_FFF74191  ; XREF OUT: 0xFFF74191:loc_FFF74191
  FFF74185  755120            cmp     #20h, r1 ; ' '
  FFF74188  2209              bgeu.b  loc_FFF74191  ; XREF OUT: 0xFFF74191:loc_FFF74191
loc_FFF7418A:
  ; XREF IN: 0xFFF74003(Code_Near_Jump), 0xFFF74025(Code_Near_Jump)
  FFF7418A  FB1AFDB9          mov.l   #-4603h, r1
  FFF7418E  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF74191:
  ; XREF IN: 0xFFF74183(Code_Near_Jump), 0xFFF74188(Code_Near_Jump)
  FFF74191  6601              mov.l   #0, r1
loc_FFF74193:
  ; XREF IN: 0xFFF7417F(Code_Near_Jump)
  FFF74193  3F6B08            rtsd    #20h, r6-r11
