; ============================================================================
; Function: sub_FFF762B6
; Address:  0xFFF762B6 - 0xFFF763C8 (size=274 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF76446 (sub_FFF763C8) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF75E4E (sub_FFF75E4E) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF7AB17 (sub_FFF7AB17) [Code_Near_Call]
;   -> 0xFFF76129 (sub_FFF76129) [Code_Near_Call]
;   -> 0xFFF75F63 (sub_FFF75F63) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F82F: 'NO NAME    '
; ============================================================================

sub_FFF762B6:
  ; XREF IN: 0xFFF76446(Code_Near_Call)
  FFF762B6  6E6B              pushm   r6-r11
  FFF762B8  7100F0            add     #-10h, sp, sp
  FFF762BB  EF4B              mov.l   r4, r11
  FFF762BD  EF38              mov.l   r3, r8
  FFF762BF  EF04              mov.l   sp, r4
  FFF762C1  6613              mov.l   #1, r3
  FFF762C3  EF29              mov.l   r2, r9
  FFF762C5  EF1A              mov.l   r1, r10
  FFF762C7  3987FB            bsr.w   sub_FFF75E4E  ; XREF OUT: 0xFFF75E4E:sub_FFF75E4E
  FFF762CA  6101              cmp     #0, r1
  FFF762CC  2805              bge.b   loc_FFF762D1  ; XREF OUT: 0xFFF762D1:loc_FFF762D1
  FFF762CE  38F700            bra.w   loc_FFF763C5  ; XREF OUT: 0xFFF763C5:loc_FFF763C5
loc_FFF762D1:
  ; XREF IN: 0xFFF762CC(Code_Near_Jump)
  FFF762D1  718701            add     #1, r8, r7
  FFF762D4  FB222FF8F9FF      mov.l   #aNoName_0, r2; "NO NAME    "  ; XREF OUT: 0xFFF9F82F:aNoName_0
  FFF762DA  EF71              mov.l   r7, r1
  FFF762DC  66B3              mov.l   #0Bh, r3
  FFF762DE  051D5300          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF762E2  6101              cmp     #0, r1
  FFF762E4  3A9000            beq.w   loc_FFF76374  ; XREF OUT: 0xFFF76374:loc_FFF76374
  FFF762E7  EC01              mov.l   10h+var_10[sp], r1
  FFF762E9  EF72              mov.l   r7, r2
  FFF762EB  66B3              mov.l   #0Bh, r3
  FFF762ED  EF16              mov.l   r1, r6
  FFF762EF  7F8F              smovf
  FFF762F1  3C6B08            mov.b   #8, 0Bh[r6]
  FFF762F4  710104            add     #10h+var_C, sp, r1
  FFF762F7  05BA4200          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF762FB  A809              mov.l   10h+var_C[sp], r1
  FFF762FD  710208            add     #10h+var_8, sp, r2
  FFF76300  05174800          bsr.a   sub_FFF7AB17  ; XREF OUT: 0xFFF7AB17:sub_FFF7AB17
  FFF76304  998D              mov.w   10h+var_2[sp], r5
  FFF76306  B28B              movu.b  10h+var_5[sp], r3
  FFF76308  725444F8          add     #-7BCh, r5, r4
  FFF7630C  B305              movu.b  10h+var_4[sp], r5
  FFF7630E  6C94              shll    #9, r4
  FFF76310  6C55              shll    #5, r5
  FFF76312  772400FE00        and     #0FE00h, r4
  FFF76317  7625E001          and     #1E0h, r5
  FFF7631B  5745              or      r4, r5
  FFF7631D  75231F            and     #1Fh, r3
  FFF76320  5735              or      r3, r5
  FFF76322  8665              mov.b   r5, 18h[r6]
  FFF76324  6A85              shar    #8, r5
  FFF76326  866D              mov.b   r5, 19h[r6]
  FFF76328  B284              movu.b  10h+var_6[sp], r4
  FFF7632A  B20D              movu.b  10h+var_7[sp], r5
  FFF7632C  6CB4              shll    #0Bh, r4
  FFF7632E  6C55              shll    #5, r5
  FFF76330  772400F800        and     #0F800h, r4
  FFF76335  7625E007          and     #7E0h, r5
  FFF76339  FF5345            or      r4, r5, r3
  FFF7633C  B205              movu.b  10h+var_8[sp], r5
  FFF7633E  6A15              shar    #1, r5
  FFF76340  75251F            and     #1Fh, r5
  FFF76343  5753              or      r5, r3
  FFF76345  FDA835            shar    #8, r3, r5
  FFF76348  85E3              mov.b   r3, 16h[r6]
  FFF7634A  85ED              mov.b   r5, 17h[r6]
  FFF7634C  ED8507            mov.l   1Ch[r8], r5
  FFF7634F  7C05              btst    #0, r5
  FFF76351  2123              bne.b   loc_FFF76374  ; XREF OUT: 0xFFF76374:loc_FFF76374
  FFF76353  C5661810          mov.b   18h[r6], 10h[r6]
  FFF76357  C5661911          mov.b   19h[r6], 11h[r6]
  FFF7635B  C566160E          mov.b   16h[r6], 0Eh[r6]
  FFF7635F  6413              and     #1, r3
  FFF76361  C566170F          mov.b   17h[r6], 0Fh[r6]
  FFF76365  EF35              mov.l   r3, r5
  FFF76367  751564            mul     #64h, r5 ; 'd'
  FFF7636A  836D              mov.b   r5, 0Dh[r6]
  FFF7636C  C5661812          mov.b   18h[r6], 12h[r6]
  FFF76370  C5661913          mov.b   19h[r6], 13h[r6]
loc_FFF76374:
  ; XREF IN: 0xFFF762E4(Code_Near_Jump), 0xFFF76351(Code_Near_Jump)
  FFF76374  5885              movu.b  [r8], r5
  FFF76376  EDB703            mov.l   0Ch[r11], r7
  FFF76379  6135              cmp     #3, r5
  FFF7637B  2113              bne.b   loc_FFF7638E  ; XREF OUT: 0xFFF7638E:loc_FFF7638E
  FFF7637D  EF81              mov.l   r8, r1
  FFF7637F  EF72              mov.l   r7, r2
  FFF76381  39A8FD            bsr.w   sub_FFF76129  ; XREF OUT: 0xFFF76129:sub_FFF76129
  FFF76384  EF14              mov.l   r1, r4
  FFF76386  068D8403          mul     0Ch[r8].l, r4
  FFF7638A  EF46              mov.l   r4, r6
  FFF7638C  2E14              bra.b   loc_FFF763A0  ; XREF OUT: 0xFFF763A0:loc_FFF763A0
loc_FFF7638E:
  ; XREF IN: 0xFFF7637B(Code_Near_Jump)
  FFF7638E  ED8504            mov.l   10h[r8], r5
  FFF76391  6613              mov.l   #1, r3
  FFF76393  6C55              shll    #5, r5
  FFF76395  FD6273            shll    r7, r3
  FFF76398  FF2653            add     r5, r3, r6
  FFF7639B  6016              sub     #1, r6
  FFF7639D  FD6076            shlr    r7, r6
loc_FFF763A0:
  ; XREF IN: 0xFFF7638C(Code_Near_Jump), 0xFFF763B5(Code_Near_Jump)
  FFF763A0  6016              sub     #1, r6
  FFF763A2  2015              beq.b   loc_FFF763B7  ; XREF OUT: 0xFFF763B7:loc_FFF763B7
  FFF763A4  6219              add     #1, r9
  FFF763A6  6613              mov.l   #1, r3
  FFF763A8  EFA1              mov.l   r10, r1
  FFF763AA  EF92              mov.l   r9, r2
  FFF763AC  EF04              mov.l   sp, r4
  FFF763AE  39A0FA            bsr.w   sub_FFF75E4E  ; XREF OUT: 0xFFF75E4E:sub_FFF75E4E
  FFF763B1  6101              cmp     #0, r1
  FFF763B3  2912              blt.b   loc_FFF763C5  ; XREF OUT: 0xFFF763C5:loc_FFF763C5
  FFF763B5  2EEB              bra.b   loc_FFF763A0  ; XREF OUT: 0xFFF763A0:loc_FFF763A0
loc_FFF763B7:
  ; XREF IN: 0xFFF763A2(Code_Near_Jump)
  FFF763B7  6613              mov.l   #1, r3
  FFF763B9  EC02              mov.l   10h+var_10[sp], r2
  FFF763BB  FD6273            shll    r7, r3
  FFF763BE  4B32              add     r3, r2
  FFF763C0  EFA1              mov.l   r10, r1
  FFF763C2  39A1FB            bsr.w   sub_FFF75F63  ; XREF OUT: 0xFFF75F63:sub_FFF75F63
loc_FFF763C5:
  ; XREF IN: 0xFFF762CE(Code_Near_Jump), 0xFFF763B3(Code_Near_Jump)
  FFF763C5  3F6B0A            rtsd    #28h, r6-r11
