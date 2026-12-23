; ============================================================================
; Function: sub_FFF5A396
; Address:  0xFFF5A396 - 0xFFF5A4AD (size=279 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57D98 (sub_FFF57D52) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF35CF3 (sub_FFF35CF3) [Code_Near_Call]
;   -> 0xFFF5A5C4 (sub_FFF5A5C4) [Code_Near_Call]
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Call]
;   -> 0xFFF59EE6 (sub_FFF59EE6) [Code_Near_Call]
;   -> 0xFFF59E9F (sub_FFF59E9F) [Code_Near_Call]
;   -> 0xFFF59EF6 (sub_FFF59EF6) [Code_Near_Call]
;   -> 0xFFF5A131 (sub_FFF5A131) [Code_Near_Call]
;   -> 0xFFF5A1A2 (sub_FFF5A1A2) [Code_Near_Call]
;   -> 0xFFF5A103 (sub_FFF5A103) [Code_Near_Call]
; ============================================================================

sub_FFF5A396:
  ; XREF IN: 0xFFF57D98(Code_Near_Call)
  FFF5A396  6E6B              pushm   r6-r11
  FFF5A398  7100C4            add     #-3Ch, sp, sp
  FFF5A39B  EF28              mov.l   r2, r8
  FFF5A39D  EF19              mov.l   r1, r9
  FFF5A39F  754BFF            mov.l   #-1, r11
  FFF5A3A2  660A              mov.l   #0, r10
  FFF5A3A4  0D                bra.s   loc_FFF5A3A9  ; XREF OUT: 0xFFF5A3A9:loc_FFF5A3A9
loc_FFF5A3A5:
  ; XREF IN: 0xFFF5A3AE(Code_Near_Jump)
  FFF5A3A5  054EB9FD          bsr.a   sub_FFF35CF3  ; XREF OUT: 0xFFF35CF3:sub_FFF35CF3
loc_FFF5A3A9:
  ; XREF IN: 0xFFF5A3A4(Code_Near_Jump)
  FFF5A3A9  391B02            bsr.w   sub_FFF5A5C4  ; XREF OUT: 0xFFF5A5C4:sub_FFF5A5C4
  FFF5A3AC  6101              cmp     #0, r1
  FFF5A3AE  21F7              bne.b   loc_FFF5A3A5  ; XREF OUT: 0xFFF5A3A5:loc_FFF5A3A5
  FFF5A3B0  6601              mov.l   #0, r1
  FFF5A3B2  39D9F9            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF5A3B5  EF17              mov.l   r1, r7
  FFF5A3B7  EF16              mov.l   r1, r6
  FFF5A3B9  755132            cmp     #32h, r1 ; '2'
  FFF5A3BC  224A              bgeu.b  loc_FFF5A406  ; XREF OUT: 0xFFF5A406:loc_FFF5A406
  FFF5A3BE  717201            add     #1, r7, r2
  FFF5A3C1  EF01              mov.l   sp, r1
  FFF5A3C3  6674              mov.l   #7, r4
  FFF5A3C5  7543FF            mov.l   #-1, r3
  FFF5A3C8  5B22              movu.b  r2, r2
  FFF5A3CA  397FFD            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF5A3CD  EF02              mov.l   sp, r2
  FFF5A3CF  EF91              mov.l   r9, r1
  FFF5A3D1  3915FB            bsr.w   sub_FFF59EE6  ; XREF OUT: 0xFFF59EE6:sub_FFF59EE6
  FFF5A3D4  EF7B              mov.l   r7, r11
  FFF5A3D6  6101              cmp     #0, r1
  FFF5A3D8  212E              bne.b   loc_FFF5A406  ; XREF OUT: 0xFFF5A406:loc_FFF5A406
  FFF5A3DA  710130            add     #3Ch+var_C, sp, r1
  FFF5A3DD  66C3              mov.l   #0Ch, r3
  FFF5A3DF  754220            mov.l   #20h, r2 ; ' '
  FFF5A3E2  7547FF            mov.l   #-1, r7
  FFF5A3E5  7F88              sstr.b
  FFF5A3E7  710530            add     #3Ch+var_C, sp, r5
  FFF5A3EA  7EA5              push.l  r5
  FFF5A3EC  710434            add     #40h+var_C, sp, r4
  FFF5A3EF  710334            add     #40h+var_C, sp, r3
  FFF5A3F2  710234            add     #40h+var_C, sp, r2
  FFF5A3F5  710104            add     #40h+var_3C, sp, r1
  FFF5A3F8  39A7FA            bsr.w   sub_FFF59E9F  ; XREF OUT: 0xFFF59E9F:sub_FFF59E9F
  FFF5A3FB  6240              add     #4, sp
  FFF5A3FD  6101              cmp     #0, r1
  FFF5A3FF  200C              beq.b   loc_FFF5A40B  ; XREF OUT: 0xFFF5A40B:loc_FFF5A40B
  FFF5A401  661A              mov.l   #1, r10
  FFF5A403  7546FF            mov.l   #-1, r6
loc_FFF5A406:
  ; XREF IN: 0xFFF5A3BC(Code_Near_Jump), 0xFFF5A3D8(Code_Near_Jump)
  FFF5A406  755632            cmp     #32h, r6 ; '2'
  FFF5A409  233F              bltu.b  loc_FFF5A448  ; XREF OUT: 0xFFF5A448:loc_FFF5A448
loc_FFF5A40B:
  ; XREF IN: 0xFFF5A3FF(Code_Near_Jump)
  FFF5A40B  6607              mov.l   #0, r7
  FFF5A40D  5BBB              movu.b  r11, r11
loc_FFF5A40F:
  ; XREF IN: 0xFFF5A446(Code_Near_Jump)
  FFF5A40F  47B7              cmp     r11, r7
  FFF5A411  202C              beq.b   loc_FFF5A43D  ; XREF OUT: 0xFFF5A43D:loc_FFF5A43D
  FFF5A413  FB420CD00000      mov.l   #byte_D00C, r4  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF5A419  FEC745            movu.b  [r7, r4], r5
  FFF5A41C  7555FF            cmp     #-1, r5
  FFF5A41F  201E              beq.b   loc_FFF5A43D  ; XREF OUT: 0xFFF5A43D:loc_FFF5A43D
  FFF5A421  717201            add     #1, r7, r2
  FFF5A424  6674              mov.l   #7, r4
  FFF5A426  7543FF            mov.l   #-1, r3
  FFF5A429  EF01              mov.l   sp, r1
  FFF5A42B  5B22              movu.b  r2, r2
  FFF5A42D  391CFD            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF5A430  EF91              mov.l   r9, r1
  FFF5A432  EF02              mov.l   sp, r2
  FFF5A434  39B2FA            bsr.w   sub_FFF59EE6  ; XREF OUT: 0xFFF59EE6:sub_FFF59EE6
  FFF5A437  EF76              mov.l   r7, r6
  FFF5A439  6101              cmp     #0, r1
  FFF5A43B  210D              bne.b   loc_FFF5A448  ; XREF OUT: 0xFFF5A448:loc_FFF5A448
loc_FFF5A43D:
  ; XREF IN: 0xFFF5A411(Code_Near_Jump), 0xFFF5A41F(Code_Near_Jump)
  FFF5A43D  6217              add     #1, r7
  FFF5A43F  5B77              movu.b  r7, r7
  FFF5A441  EF76              mov.l   r7, r6
  FFF5A443  755732            cmp     #32h, r7 ; '2'
  FFF5A446  23C9              bltu.b  loc_FFF5A40F  ; XREF OUT: 0xFFF5A40F:loc_FFF5A40F
loc_FFF5A448:
  ; XREF IN: 0xFFF5A409(Code_Near_Jump), 0xFFF5A43B(Code_Near_Jump)
  FFF5A448  6217              add     #1, r7
  FFF5A44A  755632            cmp     #32h, r6 ; '2'
  FFF5A44D  2354              bltu.b  loc_FFF5A4A1  ; XREF OUT: 0xFFF5A4A1:loc_FFF5A4A1
  FFF5A44F  71B701            add     #1, r11, r7
  FFF5A452  610A              cmp     #0, r10
  FFF5A454  214D              bne.b   loc_FFF5A4A1  ; XREF OUT: 0xFFF5A4A1:loc_FFF5A4A1
  FFF5A456  EF91              mov.l   r9, r1
  FFF5A458  66C3              mov.l   #0Ch, r3
  FFF5A45A  754220            mov.l   #20h, r2 ; ' '
  FFF5A45D  7F88              sstr.b
  FFF5A45F  71911C            add     #1Ch, r9, r1
  FFF5A462  6683              mov.l   #8, r3
  FFF5A464  754220            mov.l   #20h, r2 ; ' '
  FFF5A467  7F88              sstr.b
  FFF5A469  71910C            add     #0Ch, r9, r1
  FFF5A46C  6683              mov.l   #8, r3
  FFF5A46E  754220            mov.l   #20h, r2 ; ' '
  FFF5A471  7F88              sstr.b
  FFF5A473  719114            add     #14h, r9, r1
  FFF5A476  6683              mov.l   #8, r3
  FFF5A478  754220            mov.l   #20h, r2 ; ' '
  FFF5A47B  7F88              sstr.b
  FFF5A47D  6602              mov.l   #0, r2
  FFF5A47F  EF91              mov.l   r9, r1
  FFF5A481  3975FA            bsr.w   sub_FFF59EF6  ; XREF OUT: 0xFFF59EF6:sub_FFF59EF6
  FFF5A484  EF17              mov.l   r1, r7
  FFF5A486  FB1292CDF9FF      mov.l   #off_FFF9CD92, r1  ; XREF OUT: 0xFFF9CD92:off_FFF9CD92
  FFF5A48C  6673              mov.l   #7, r3
  FFF5A48E  EF72              mov.l   r7, r2
  FFF5A490  39A1FC            bsr.w   sub_FFF5A131  ; XREF OUT: 0xFFF5A131:sub_FFF5A131
  FFF5A493  EF71              mov.l   r7, r1
  FFF5A495  390DFD            bsr.w   sub_FFF5A1A2  ; XREF OUT: 0xFFF5A1A2:sub_FFF5A1A2
  FFF5A498  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF5A49E  F84401            mov.b   #1, [r4]
loc_FFF5A4A1:
  ; XREF IN: 0xFFF5A44D(Code_Near_Jump), 0xFFF5A454(Code_Near_Jump)
  FFF5A4A1  6673              mov.l   #7, r3
  FFF5A4A3  EF81              mov.l   r8, r1
  FFF5A4A5  5B72              movu.b  r7, r2
  FFF5A4A7  395CFC            bsr.w   sub_FFF5A103  ; XREF OUT: 0xFFF5A103:sub_FFF5A103
  FFF5A4AA  3F6B15            rtsd    #54h, r6-r11
