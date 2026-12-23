; ============================================================================
; Function: sub_FFF48264
; Address:  0xFFF48264 - 0xFFF483D9 (size=373 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF47E65 (sub_FFF47E18) [Code_Near_Call]
;   <- 0xFFF47EF6 (sub_FFF47EA3) [Code_Near_Call]
;   <- 0xFFF47F77 (sub_FFF47F2A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF4864B (sub_FFF4864B) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF48264:
  ; XREF IN: 0xFFF47E65(Code_Near_Call), 0xFFF47EF6(Code_Near_Call), 0xFFF47F77(Code_Near_Call)
  FFF48264  6E6A              pushm   r6-r10
  FFF48266  5B22              movu.b  r2, r2
  FFF48268  EF17              mov.l   r1, r7
  FFF4826A  39BD03            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4826D  6619              mov.l   #1, r9
  FFF4826F  7551FF            cmp     #-1, r1
  FFF48272  3A6201            beq.w   loc_FFF483D4  ; XREF OUT: 0xFFF483D4:loc_FFF483D4
  FFF48275  6211              add     #1, r1
  FFF48277  4B17              add     r1, r7
  FFF48279  75432C            mov.l   #2Ch, r3 ; ','
  FFF4827C  75422E            mov.l   #2Eh, r2 ; '.'
  FFF4827F  EF71              mov.l   r7, r1
  FFF48281  39CA03            bsr.w   sub_FFF4864B  ; XREF OUT: 0xFFF4864B:sub_FFF4864B
  FFF48284  EF16              mov.l   r1, r6
  FFF48286  6603              mov.l   #0, r3
  FFF48288  EF71              mov.l   r7, r1
  FFF4828A  EF62              mov.l   r6, r2
  FFF4828C  394D01            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4828F  711900            add     #0, r1, r9
  FFF48292  2161              bne.b   loc_FFF482F3  ; XREF OUT: 0xFFF482F3:loc_FFF482F3
  FFF48294  6136              cmp     #3, r6
  FFF48296  200C              beq.b   loc_FFF482A2  ; XREF OUT: 0xFFF482A2:loc_FFF482A2
  FFF48298  6146              cmp     #4, r6
  FFF4829A  2021              beq.b   loc_FFF482BB  ; XREF OUT: 0xFFF482BB:loc_FFF482BB
  FFF4829C  6156              cmp     #5, r6
  FFF4829E  2037              beq.b   loc_FFF482D5  ; XREF OUT: 0xFFF482D5:loc_FFF482D5
  FFF482A0  2E4F              bra.b   loc_FFF482EF  ; XREF OUT: 0xFFF482EF:loc_FFF482EF
loc_FFF482A2:
  ; XREF IN: 0xFFF48296(Code_Near_Jump)
  FFF482A2  FB52A2E20000      mov.l   #byte_E2A2, r5  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF482A8  3C5930            mov.b   #30h, 9[r5] ; '0'
  FFF482AB  3C5A30            mov.b   #30h, 0Ah[r5] ; '0'
  FFF482AE  C4750B            mov.b   [r7], 0Bh[r5]
  FFF482B1  C575010C          mov.b   1[r7], 0Ch[r5]
  FFF482B5  C575020D          mov.b   2[r7], 0Dh[r5]
  FFF482B9  2E3A              bra.b   loc_FFF482F3  ; XREF OUT: 0xFFF482F3:loc_FFF482F3
loc_FFF482BB:
  ; XREF IN: 0xFFF4829A(Code_Near_Jump)
  FFF482BB  FB52A2E20000      mov.l   #byte_E2A2, r5  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF482C1  3C5930            mov.b   #30h, 9[r5] ; '0'
  FFF482C4  C4750A            mov.b   [r7], 0Ah[r5]
  FFF482C7  C575010B          mov.b   1[r7], 0Bh[r5]
  FFF482CB  C575020C          mov.b   2[r7], 0Ch[r5]
  FFF482CF  C575030D          mov.b   3[r7], 0Dh[r5]
  FFF482D3  2E20              bra.b   loc_FFF482F3  ; XREF OUT: 0xFFF482F3:loc_FFF482F3
loc_FFF482D5:
  ; XREF IN: 0xFFF4829E(Code_Near_Jump)
  FFF482D5  FB52A2E20000      mov.l   #byte_E2A2, r5  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF482DB  C47509            mov.b   [r7], 9[r5]
  FFF482DE  C575010A          mov.b   1[r7], 0Ah[r5]
  FFF482E2  C575020B          mov.b   2[r7], 0Bh[r5]
  FFF482E6  C575030C          mov.b   3[r7], 0Ch[r5]
  FFF482EA  C575040D          mov.b   4[r7], 0Dh[r5]
  FFF482EE  0D                bra.s   loc_FFF482F3  ; XREF OUT: 0xFFF482F3:loc_FFF482F3
loc_FFF482EF:
  ; XREF IN: 0xFFF482A0(Code_Near_Jump)
  FFF482EF  6619              mov.l   #1, r9
  FFF482F1  EF91              mov.l   r9, r1
loc_FFF482F3:
  ; XREF IN: 0xFFF48292(Code_Near_Jump), 0xFFF482B9(Code_Near_Jump), 0xFFF482D3(Code_Near_Jump), 0xFFF482EE(Code_Near_Jump)
  FFF482F3  6101              cmp     #0, r1
  FFF482F5  3BDF00            bne.w   loc_FFF483D4  ; XREF OUT: 0xFFF483D4:loc_FFF483D4
  FFF482F8  FB82A2E20000      mov.l   #byte_E2A2, r8  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF482FE  F9840E2E          mov.b   #2Eh, 0Eh[r8] ; '.'
  FFF48302  598509            movu.b  9[r8], r5
  FFF48305  755530            cmp     #30h, r5 ; '0'
  FFF48308  2111              bne.b   loc_FFF48319  ; XREF OUT: 0xFFF48319:loc_FFF48319
  FFF4830A  F9840920          mov.b   #20h, 9[r8] ; ' '
  FFF4830E  59850A            movu.b  0Ah[r8], r5
  FFF48311  755530            cmp     #30h, r5 ; '0'
  FFF48314  1D                bne.s   loc_FFF48319  ; XREF OUT: 0xFFF48319:loc_FFF48319
  FFF48315  F9840A20          mov.b   #20h, 0Ah[r8] ; ' '
loc_FFF48319:
  ; XREF IN: 0xFFF48308(Code_Near_Jump), 0xFFF48314(Code_Near_Jump)
  FFF48319  4B67              add     r6, r7
  FFF4831B  66D3              mov.l   #0Dh, r3
  FFF4831D  75422C            mov.l   #2Ch, r2 ; ','
  FFF48320  EF71              mov.l   r7, r1
  FFF48322  392903            bsr.w   sub_FFF4864B  ; XREF OUT: 0xFFF4864B:sub_FFF4864B
  FFF48325  EF1A              mov.l   r1, r10
  FFF48327  6111              cmp     #1, r1
  FFF48329  2A0D              bgt.b   loc_FFF48336  ; XREF OUT: 0xFFF48336:loc_FFF48336
  FFF4832B  F9840F30          mov.b   #30h, 0Fh[r8] ; '0'
  FFF4832F  F989083030        mov.w   #3030h, 10h[r8]
  FFF48334  2E3D              bra.b   loc_FFF48371  ; XREF OUT: 0xFFF48371:loc_FFF48371
loc_FFF48336:
  ; XREF IN: 0xFFF48329(Code_Near_Jump)
  FFF48336  71A6FF            add     #-1, r10, r6
  FFF48339  717101            add     #1, r7, r1
  FFF4833C  6603              mov.l   #0, r3
  FFF4833E  5B62              movu.b  r6, r2
  FFF48340  399900            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF48343  711900            add     #0, r1, r9
  FFF48346  212B              bne.b   loc_FFF48371  ; XREF OUT: 0xFFF48371:loc_FFF48371
  FFF48348  6126              cmp     #2, r6
  FFF4834A  10                beq.s   loc_FFF48352  ; XREF OUT: 0xFFF48352:loc_FFF48352
  FFF4834B  6116              cmp     #1, r6
  FFF4834D  11                beq.s   loc_FFF48356  ; XREF OUT: 0xFFF48356:loc_FFF48356
  FFF4834E  C5780311          mov.b   3[r7], 11h[r8]
loc_FFF48352:
  ; XREF IN: 0xFFF4834A(Code_Near_Jump)
  FFF48352  C5780210          mov.b   2[r7], 10h[r8]
loc_FFF48356:
  ; XREF IN: 0xFFF4834D(Code_Near_Jump)
  FFF48356  C578010F          mov.b   1[r7], 0Fh[r8]
  FFF4835A  598511            movu.b  11h[r8], r5
  FFF4835D  755520            cmp     #20h, r5 ; ' '
  FFF48360  2111              bne.b   loc_FFF48371  ; XREF OUT: 0xFFF48371:loc_FFF48371
  FFF48362  F9841130          mov.b   #30h, 11h[r8] ; '0'
  FFF48366  598510            movu.b  10h[r8], r5
  FFF48369  755520            cmp     #20h, r5 ; ' '
  FFF4836C  1D                bne.s   loc_FFF48371  ; XREF OUT: 0xFFF48371:loc_FFF48371
  FFF4836D  F9841030          mov.b   #30h, 10h[r8] ; '0'
loc_FFF48371:
  ; XREF IN: 0xFFF48334(Code_Near_Jump), 0xFFF48346(Code_Near_Jump), 0xFFF48360(Code_Near_Jump), 0xFFF4836C(Code_Near_Jump)
  FFF48371  59850C            movu.b  0Ch[r8], r5
  FFF48374  755535            cmp     #35h, r5 ; '5'
  FFF48377  2A47              bgt.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF48379  598409            movu.b  9[r8], r4
  FFF4837C  755431            cmp     #31h, r4 ; '1'
  FFF4837F  2A3F              bgt.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF48381  755431            cmp     #31h, r4 ; '1'
  FFF48384  213C              bne.b   loc_FFF483C0  ; XREF OUT: 0xFFF483C0:loc_FFF483C0
  FFF48386  59840A            movu.b  0Ah[r8], r4
  FFF48389  755438            cmp     #38h, r4 ; '8'
  FFF4838C  2A32              bgt.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF4838E  755438            cmp     #38h, r4 ; '8'
  FFF48391  212F              bne.b   loc_FFF483C0  ; XREF OUT: 0xFFF483C0:loc_FFF483C0
  FFF48393  59840B            movu.b  0Bh[r8], r4
  FFF48396  755430            cmp     #30h, r4 ; '0'
  FFF48399  2125              bne.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF4839B  755530            cmp     #30h, r5 ; '0'
  FFF4839E  2120              bne.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF483A0  59850D            movu.b  0Dh[r8], r5
  FFF483A3  755530            cmp     #30h, r5 ; '0'
  FFF483A6  2118              bne.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF483A8  59850F            movu.b  0Fh[r8], r5
  FFF483AB  755530            cmp     #30h, r5 ; '0'
  FFF483AE  2110              bne.b   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF483B0  598510            movu.b  10h[r8], r5
  FFF483B3  755530            cmp     #30h, r5 ; '0'
  FFF483B6  18                bne.s   loc_FFF483BE  ; XREF OUT: 0xFFF483BE:loc_FFF483BE
  FFF483B7  598511            movu.b  11h[r8], r5
  FFF483BA  755530            cmp     #30h, r5 ; '0'
  FFF483BD  13                beq.s   loc_FFF483C0  ; XREF OUT: 0xFFF483C0:loc_FFF483C0
loc_FFF483BE:
  ; XREF IN: 0xFFF48377(Code_Near_Jump), 0xFFF4837F(Code_Near_Jump), 0xFFF4838C(Code_Near_Jump), 0xFFF48399(Code_Near_Jump), 0xFFF4839E(Code_Near_Jump), 0xFFF483A6(Code_Near_Jump), 0xFFF483AE(Code_Near_Jump), 0xFFF483B6(Code_Near_Jump)
  FFF483BE  6619              mov.l   #1, r9
loc_FFF483C0:
  ; XREF IN: 0xFFF48384(Code_Near_Jump), 0xFFF48391(Code_Near_Jump), 0xFFF483BD(Code_Near_Jump)
  FFF483C0  621A              add     #1, r10
  FFF483C2  4BA7              add     r10, r7
  FFF483C4  5875              movu.b  [r7], r5
  FFF483C6  755545            cmp     #45h, r5 ; 'E'
  FFF483C9  15                beq.s   loc_FFF483CE  ; XREF OUT: 0xFFF483CE:loc_FFF483CE
  FFF483CA  755557            cmp     #57h, r5 ; 'W'
  FFF483CD  1D                bne.s   loc_FFF483D2  ; XREF OUT: 0xFFF483D2:loc_FFF483D2
loc_FFF483CE:
  ; XREF IN: 0xFFF483C9(Code_Near_Jump)
  FFF483CE  C78512            mov.b   r5, 12h[r8]
  FFF483D1  0B                bra.s   loc_FFF483D4  ; XREF OUT: 0xFFF483D4:loc_FFF483D4
loc_FFF483D2:
  ; XREF IN: 0xFFF483CD(Code_Near_Jump)
  FFF483D2  6619              mov.l   #1, r9
loc_FFF483D4:
  ; XREF IN: 0xFFF48272(Code_Near_Jump), 0xFFF482F5(Code_Near_Jump), 0xFFF483D1(Code_Near_Jump)
  FFF483D4  EF91              mov.l   r9, r1
  FFF483D6  3F6A05            rtsd    #14h, r6-r10
