; ============================================================================
; Function: sub_FFF5A4AD
; Address:  0xFFF5A4AD - 0xFFF5A5C4 (size=279 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57DA9 (sub_FFF57D52) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF35CF3 (sub_FFF35CF3) [Code_Near_Call]
;   -> 0xFFF5A5C4 (sub_FFF5A5C4) [Code_Near_Call]
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Call]
;   -> 0xFFF59EE6 (sub_FFF59EE6) [Code_Near_Call]
;   -> 0xFFF59E9F (sub_FFF59E9F) [Code_Near_Call]
;   -> 0xFFF59EF6 (sub_FFF59EF6) [Code_Near_Call]
;   -> 0xFFF5A103 (sub_FFF5A103) [Code_Near_Call]
;   -> 0xFFF5A1A2 (sub_FFF5A1A2) [Code_Near_Call]
;   -> 0xFFF5A131 (sub_FFF5A131) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD7E: '                    '
; ============================================================================

sub_FFF5A4AD:
  ; XREF IN: 0xFFF57DA9(Code_Near_Call)
  FFF5A4AD  6E6B              pushm   r6-r11
  FFF5A4AF  7100C4            add     #-3Ch, sp, sp
  FFF5A4B2  EF28              mov.l   r2, r8
  FFF5A4B4  EF19              mov.l   r1, r9
  FFF5A4B6  754BFF            mov.l   #-1, r11
  FFF5A4B9  660A              mov.l   #0, r10
  FFF5A4BB  0D                bra.s   loc_FFF5A4C0  ; XREF OUT: 0xFFF5A4C0:loc_FFF5A4C0
loc_FFF5A4BC:
  ; XREF IN: 0xFFF5A4C5(Code_Near_Jump)
  FFF5A4BC  0537B8FD          bsr.a   sub_FFF35CF3  ; XREF OUT: 0xFFF35CF3:sub_FFF35CF3
loc_FFF5A4C0:
  ; XREF IN: 0xFFF5A4BB(Code_Near_Jump)
  FFF5A4C0  390401            bsr.w   sub_FFF5A5C4  ; XREF OUT: 0xFFF5A5C4:sub_FFF5A5C4
  FFF5A4C3  6101              cmp     #0, r1
  FFF5A4C5  21F7              bne.b   loc_FFF5A4BC  ; XREF OUT: 0xFFF5A4BC:loc_FFF5A4BC
  FFF5A4C7  6601              mov.l   #0, r1
  FFF5A4C9  39C2F8            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF5A4CC  EF17              mov.l   r1, r7
  FFF5A4CE  EF16              mov.l   r1, r6
  FFF5A4D0  755132            cmp     #32h, r1 ; '2'
  FFF5A4D3  224A              bgeu.b  loc_FFF5A51D  ; XREF OUT: 0xFFF5A51D:loc_FFF5A51D
  FFF5A4D5  717201            add     #1, r7, r2
  FFF5A4D8  EF01              mov.l   sp, r1
  FFF5A4DA  6674              mov.l   #7, r4
  FFF5A4DC  7543FF            mov.l   #-1, r3
  FFF5A4DF  5B22              movu.b  r2, r2
  FFF5A4E1  3968FC            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF5A4E4  EF02              mov.l   sp, r2
  FFF5A4E6  EF91              mov.l   r9, r1
  FFF5A4E8  39FEF9            bsr.w   sub_FFF59EE6  ; XREF OUT: 0xFFF59EE6:sub_FFF59EE6
  FFF5A4EB  EF7B              mov.l   r7, r11
  FFF5A4ED  6101              cmp     #0, r1
  FFF5A4EF  212E              bne.b   loc_FFF5A51D  ; XREF OUT: 0xFFF5A51D:loc_FFF5A51D
  FFF5A4F1  710130            add     #3Ch+var_C, sp, r1
  FFF5A4F4  66C3              mov.l   #0Ch, r3
  FFF5A4F6  754220            mov.l   #20h, r2 ; ' '
  FFF5A4F9  7547FF            mov.l   #-1, r7
  FFF5A4FC  7F88              sstr.b
  FFF5A4FE  710530            add     #3Ch+var_C, sp, r5
  FFF5A501  7EA5              push.l  r5
  FFF5A503  710434            add     #40h+var_C, sp, r4
  FFF5A506  710334            add     #40h+var_C, sp, r3
  FFF5A509  710234            add     #40h+var_C, sp, r2
  FFF5A50C  710104            add     #40h+var_3C, sp, r1
  FFF5A50F  3990F9            bsr.w   sub_FFF59E9F  ; XREF OUT: 0xFFF59E9F:sub_FFF59E9F
  FFF5A512  6240              add     #4, sp
  FFF5A514  6101              cmp     #0, r1
  FFF5A516  200C              beq.b   loc_FFF5A522  ; XREF OUT: 0xFFF5A522:loc_FFF5A522
  FFF5A518  661A              mov.l   #1, r10
  FFF5A51A  7546FF            mov.l   #-1, r6
loc_FFF5A51D:
  ; XREF IN: 0xFFF5A4D3(Code_Near_Jump), 0xFFF5A4EF(Code_Near_Jump)
  FFF5A51D  755632            cmp     #32h, r6 ; '2'
  FFF5A520  233F              bltu.b  loc_FFF5A55F  ; XREF OUT: 0xFFF5A55F:loc_FFF5A55F
loc_FFF5A522:
  ; XREF IN: 0xFFF5A516(Code_Near_Jump)
  FFF5A522  6607              mov.l   #0, r7
  FFF5A524  5BBB              movu.b  r11, r11
loc_FFF5A526:
  ; XREF IN: 0xFFF5A55D(Code_Near_Jump)
  FFF5A526  47B7              cmp     r11, r7
  FFF5A528  202C              beq.b   loc_FFF5A554  ; XREF OUT: 0xFFF5A554:loc_FFF5A554
  FFF5A52A  FB420CD00000      mov.l   #byte_D00C, r4  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF5A530  FEC745            movu.b  [r7, r4], r5
  FFF5A533  7555FF            cmp     #-1, r5
  FFF5A536  201E              beq.b   loc_FFF5A554  ; XREF OUT: 0xFFF5A554:loc_FFF5A554
  FFF5A538  717201            add     #1, r7, r2
  FFF5A53B  6674              mov.l   #7, r4
  FFF5A53D  7543FF            mov.l   #-1, r3
  FFF5A540  EF01              mov.l   sp, r1
  FFF5A542  5B22              movu.b  r2, r2
  FFF5A544  3905FC            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF5A547  EF91              mov.l   r9, r1
  FFF5A549  EF02              mov.l   sp, r2
  FFF5A54B  399BF9            bsr.w   sub_FFF59EE6  ; XREF OUT: 0xFFF59EE6:sub_FFF59EE6
  FFF5A54E  EF76              mov.l   r7, r6
  FFF5A550  6101              cmp     #0, r1
  FFF5A552  210D              bne.b   loc_FFF5A55F  ; XREF OUT: 0xFFF5A55F:loc_FFF5A55F
loc_FFF5A554:
  ; XREF IN: 0xFFF5A528(Code_Near_Jump), 0xFFF5A536(Code_Near_Jump)
  FFF5A554  6217              add     #1, r7
  FFF5A556  5B77              movu.b  r7, r7
  FFF5A558  EF76              mov.l   r7, r6
  FFF5A55A  755732            cmp     #32h, r7 ; '2'
  FFF5A55D  23C9              bltu.b  loc_FFF5A526  ; XREF OUT: 0xFFF5A526:loc_FFF5A526
loc_FFF5A55F:
  ; XREF IN: 0xFFF5A520(Code_Near_Jump), 0xFFF5A552(Code_Near_Jump)
  FFF5A55F  6217              add     #1, r7
  FFF5A561  755632            cmp     #32h, r6 ; '2'
  FFF5A564  2354              bltu.b  loc_FFF5A5B8  ; XREF OUT: 0xFFF5A5B8:loc_FFF5A5B8
  FFF5A566  71B701            add     #1, r11, r7
  FFF5A569  610A              cmp     #0, r10
  FFF5A56B  214D              bne.b   loc_FFF5A5B8  ; XREF OUT: 0xFFF5A5B8:loc_FFF5A5B8
  FFF5A56D  EF91              mov.l   r9, r1
  FFF5A56F  66C3              mov.l   #0Ch, r3
  FFF5A571  754220            mov.l   #20h, r2 ; ' '
  FFF5A574  7F88              sstr.b
  FFF5A576  71911C            add     #1Ch, r9, r1
  FFF5A579  6683              mov.l   #8, r3
  FFF5A57B  754220            mov.l   #20h, r2 ; ' '
  FFF5A57E  7F88              sstr.b
  FFF5A580  71910C            add     #0Ch, r9, r1
  FFF5A583  6683              mov.l   #8, r3
  FFF5A585  754220            mov.l   #20h, r2 ; ' '
  FFF5A588  7F88              sstr.b
  FFF5A58A  719114            add     #14h, r9, r1
  FFF5A58D  6683              mov.l   #8, r3
  FFF5A58F  754220            mov.l   #20h, r2 ; ' '
  FFF5A592  7F88              sstr.b
  FFF5A594  6602              mov.l   #0, r2
  FFF5A596  EF91              mov.l   r9, r1
  FFF5A598  395EF9            bsr.w   sub_FFF59EF6  ; XREF OUT: 0xFFF59EF6:sub_FFF59EF6
  FFF5A59B  EF17              mov.l   r1, r7
  FFF5A59D  FB127ECDF9FF      mov.l   #unk_FFF9CD7E, r1  ; XREF OUT: 0xFFF9CD7E:unk_FFF9CD7E
  FFF5A5A3  6673              mov.l   #7, r3
  FFF5A5A5  EF72              mov.l   r7, r2
  FFF5A5A7  395CFB            bsr.w   sub_FFF5A103  ; XREF OUT: 0xFFF5A103:sub_FFF5A103
  FFF5A5AA  EF71              mov.l   r7, r1
  FFF5A5AC  39F6FB            bsr.w   sub_FFF5A1A2  ; XREF OUT: 0xFFF5A1A2:sub_FFF5A1A2
  FFF5A5AF  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF5A5B5  F84401            mov.b   #1, [r4]
loc_FFF5A5B8:
  ; XREF IN: 0xFFF5A564(Code_Near_Jump), 0xFFF5A56B(Code_Near_Jump)
  FFF5A5B8  6673              mov.l   #7, r3
  FFF5A5BA  EF81              mov.l   r8, r1
  FFF5A5BC  5B72              movu.b  r7, r2
  FFF5A5BE  3973FB            bsr.w   sub_FFF5A131  ; XREF OUT: 0xFFF5A131:sub_FFF5A131
  FFF5A5C1  3F6B15            rtsd    #54h, r6-r11
