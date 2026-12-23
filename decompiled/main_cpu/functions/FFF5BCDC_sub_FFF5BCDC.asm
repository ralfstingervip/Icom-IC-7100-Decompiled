; ============================================================================
; Function: sub_FFF5BCDC
; Address:  0xFFF5BCDC - 0xFFF5BE97 (size=443 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBCC (sub_FFF1B9B1) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF5C062 (sub_FFF5C062) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5C02F (sub_FFF5C02F) [Code_Near_Call]
;   -> 0xFFF5C13E (sub_FFF5C13E) [Code_Near_Call]
;   -> 0xFFF5C3BF (sub_FFF5C3BF) [Code_Near_Call]
; ============================================================================

sub_FFF5BCDC:
  ; XREF IN: 0xFFF1BBCC(Code_Near_Call)
  FFF5BCDC  6E6D              pushm   r6-r13
  FFF5BCDE  7100C8            add     #-38h, sp, sp
  FFF5BCE1  7548FF            mov.l   #-1, r8
  FFF5BCE4  FB12FCD00000      mov.l   #byte_D0FC, r1  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5BCEA  6602              mov.l   #0, r2
  FFF5BCEC  FB621EFF0000      mov.l   #byte_FF1E, r6  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BCF2  397003            bsr.w   sub_FFF5C062  ; XREF OUT: 0xFFF5C062:sub_FFF5C062
  FFF5BCF5  3C6D00            mov.b   #0, 0Dh[r6]
  FFF5BCF8  FB121EFF0000      mov.l   #byte_FF1E, r1  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BCFE  66D3              mov.l   #0Dh, r3
  FFF5BD00  EF82              mov.l   r8, r2
  FFF5BD02  EF89              mov.l   r8, r9
  FFF5BD04  7F88              sstr.b
  FFF5BD06  6607              mov.l   #0, r7
  FFF5BD08  FBD21EFF0000      mov.l   #byte_FF1E, r13  ; XREF OUT: 0x0000FF1E:byte_FF1E
loc_FFF5BD0E:
  ; XREF IN: 0xFFF5BE2C(Code_Near_Jump)
  FFF5BD0E  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF5BD14  4B75              add     r7, r5
  FFF5BD16  5A5B6509          movu.b  965h[r5], r11
  FFF5BD1A  5B99              movu.b  r9, r9
  FFF5BD1C  EF96              mov.l   r9, r6
  FFF5BD1E  755B64            cmp     #64h, r11 ; 'd'
  FFF5BD21  250D              bleu.b  loc_FFF5BD2E  ; XREF OUT: 0xFFF5BD2E:loc_FFF5BD2E
  FFF5BD23  7556FF            cmp     #-1, r6
  FFF5BD26  1B                bne.s   loc_FFF5BD29  ; XREF OUT: 0xFFF5BD29:loc_FFF5BD29
  FFF5BD27  EF79              mov.l   r7, r9
loc_FFF5BD29:
  ; XREF IN: 0xFFF5BD26(Code_Near_Jump)
  FFF5BD29  EF78              mov.l   r7, r8
  FFF5BD2B  38F800            bra.w   loc_FFF5BE23  ; XREF OUT: 0xFFF5BE23:loc_FFF5BE23
loc_FFF5BD2E:
  ; XREF IN: 0xFFF5BD21(Code_Near_Jump)
  FFF5BD2E  661A              mov.l   #1, r10
  FFF5BD30  755B64            cmp     #64h, r11 ; 'd'
  FFF5BD33  240E              bgtu.b  loc_FFF5BD41  ; XREF OUT: 0xFFF5BD41:loc_FFF5BD41
  FFF5BD35  EFB2              mov.l   r11, r2
  FFF5BD37  EFD1              mov.l   r13, r1
  FFF5BD39  0550EDFB          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF5BD3D  6101              cmp     #0, r1
  FFF5BD3F  210E              bne.b   loc_FFF5BD4D  ; XREF OUT: 0xFFF5BD4D:loc_FFF5BD4D
loc_FFF5BD41:
  ; XREF IN: 0xFFF5BD33(Code_Near_Jump)
  FFF5BD41  7556FF            cmp     #-1, r6
  FFF5BD44  1D                bne.s   loc_FFF5BD49  ; XREF OUT: 0xFFF5BD49:loc_FFF5BD49
  FFF5BD45  EF79              mov.l   r7, r9
  FFF5BD47  EF76              mov.l   r7, r6
loc_FFF5BD49:
  ; XREF IN: 0xFFF5BD44(Code_Near_Jump)
  FFF5BD49  EF78              mov.l   r7, r8
  FFF5BD4B  660A              mov.l   #0, r10
loc_FFF5BD4D:
  ; XREF IN: 0xFFF5BD3F(Code_Near_Jump)
  FFF5BD4D  7556FF            cmp     #-1, r6
  FFF5BD50  3A9A00            beq.w   loc_FFF5BDEA  ; XREF OUT: 0xFFF5BDEA:loc_FFF5BDEA
  FFF5BD53  EF03              mov.l   sp, r3
  FFF5BD55  710204            add     #38h+var_34, sp, r2
  FFF5BD58  710108            add     #38h+var_30, sp, r1
  FFF5BD5B  05C8A7FF          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF5BD5F  B205              movu.b  38h+var_30[sp], r5
  FFF5BD61  6135              cmp     #3, r5
  FFF5BD63  2111              bne.b   loc_FFF5BD74  ; XREF OUT: 0xFFF5BD74:loc_FFF5BD74
  FFF5BD65  6601              mov.l   #0, r1
  FFF5BD67  8201              mov.b   r1, 38h+var_30[sp]
  FFF5BD69  EF12              mov.l   r1, r2
  FFF5BD6B  8101              mov.b   r1, 38h+var_34[sp]
  FFF5BD6D  EF13              mov.l   r1, r3
  FFF5BD6F  C301              mov.b   r1, 38h+var_38[sp]
  FFF5BD71  393302            bsr.w   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
loc_FFF5BD74:
  ; XREF IN: 0xFFF5BD63(Code_Near_Jump)
  FFF5BD74  718C01            add     #1, r8, r12
  FFF5BD77  754564            mov.l   #64h, r5 ; 'd'
  FFF5BD7A  43C5              sub     r12, r5
  FFF5BD7C  5B56              movu.b  r5, r6
  FFF5BD7E  FF079C            sub     r9, r12, r7
  FFF5BD81  6106              cmp     #0, r6
  FFF5BD83  202D              beq.b   loc_FFF5BDB0  ; XREF OUT: 0xFFF5BDB0:loc_FFF5BDB0
  FFF5BD85  FB52FCD00000      mov.l   #byte_D0FC, r5  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5BD8B  5B99              movu.b  r9, r9
  FFF5BD8D  FF2459            add     r5, r9, r4
  FFF5BD90  6215              add     #1, r5
  FFF5BD92  5B88              movu.b  r8, r8
  FFF5BD94  4B85              add     r8, r5
  FFF5BD96  EF63              mov.l   r6, r3
  FFF5BD98  4754              cmp     r5, r4
  FFF5BD9A  2A0A              bgt.b   loc_FFF5BDA4  ; XREF OUT: 0xFFF5BDA4:loc_FFF5BDA4
  FFF5BD9C  EF41              mov.l   r4, r1
  FFF5BD9E  EF52              mov.l   r5, r2
  FFF5BDA0  7F8F              smovf
  FFF5BDA2  2E0E              bra.b   loc_FFF5BDB0  ; XREF OUT: 0xFFF5BDB0:loc_FFF5BDB0
loc_FFF5BDA4:
  ; XREF IN: 0xFFF5BD9A(Code_Near_Jump)
  FFF5BDA4  FF2143            add     r4, r3, r1
  FFF5BDA7  FF2253            add     r5, r3, r2
  FFF5BDAA  6011              sub     #1, r1
  FFF5BDAC  6012              sub     #1, r2
  FFF5BDAE  7F8B              smovb
loc_FFF5BDB0:
  ; XREF IN: 0xFFF5BD83(Code_Near_Jump), 0xFFF5BDA2(Code_Near_Jump)
  FFF5BDB0  5B99              movu.b  r9, r9
  FFF5BDB2  FB12FCD00000      mov.l   #byte_D0FC, r1  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5BDB8  4B96              add     r9, r6
  FFF5BDBA  5B77              movu.b  r7, r7
  FFF5BDBC  4B61              add     r6, r1
  FFF5BDBE  EF73              mov.l   r7, r3
  FFF5BDC0  7542FF            mov.l   #-1, r2
  FFF5BDC3  7F88              sstr.b
  FFF5BDC5  75421A            mov.l   #1Ah, r2
  FFF5BDC8  FB3260D10000      mov.l   #byte_D160, r3  ; XREF OUT: 0x0000D160:byte_D160
loc_FFF5BDCE:
  ; XREF IN: 0xFFF5BDE1(Code_Near_Jump)
  FFF5BDCE  5835              movu.b  [r3], r5
  FFF5BDD0  755564            cmp     #64h, r5 ; 'd'
  FFF5BDD3  220A              bgeu.b  loc_FFF5BDDD  ; XREF OUT: 0xFFF5BDDD:loc_FFF5BDDD
  FFF5BDD5  4759              cmp     r5, r9
  FFF5BDD7  2A06              bgt.b   loc_FFF5BDDD  ; XREF OUT: 0xFFF5BDDD:loc_FFF5BDDD
  FFF5BDD9  4375              sub     r7, r5
  FFF5BDDB  C335              mov.b   r5, [r3]
loc_FFF5BDDD:
  ; XREF IN: 0xFFF5BDD3(Code_Near_Jump), 0xFFF5BDD7(Code_Near_Jump)
  FFF5BDDD  6213              add     #1, r3
  FFF5BDDF  6012              sub     #1, r2
  FFF5BDE1  21ED              bne.b   loc_FFF5BDCE  ; XREF OUT: 0xFFF5BDCE:loc_FFF5BDCE
  FFF5BDE3  7548FF            mov.l   #-1, r8
  FFF5BDE6  EF89              mov.l   r8, r9
  FFF5BDE8  EFC7              mov.l   r12, r7
loc_FFF5BDEA:
  ; XREF IN: 0xFFF5BD50(Code_Near_Jump)
  FFF5BDEA  610A              cmp     #0, r10
  FFF5BDEC  2037              beq.b   loc_FFF5BE23  ; XREF OUT: 0xFFF5BE23:loc_FFF5BE23
  FFF5BDEE  EFB2              mov.l   r11, r2
  FFF5BDF0  6603              mov.l   #0, r3
  FFF5BDF2  EFD1              mov.l   r13, r1
  FFF5BDF4  05ACECFB          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5BDF8  FB621EFF0000      mov.l   #byte_FF1E, r6  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BDFE  B36D              movu.b  0Dh[r6], r5
  FFF5BE00  71010C            add     #38h+var_2C, sp, r1
  FFF5BE03  6215              add     #1, r5
  FFF5BE05  836D              mov.b   r5, 0Dh[r6]
  FFF5BE07  6603              mov.l   #0, r3
  FFF5BE09  EFB2              mov.l   r11, r2
  FFF5BE0B  392402            bsr.w   sub_FFF5C02F  ; XREF OUT: 0xFFF5C02F:sub_FFF5C02F
  FFF5BE0E  7100E0            add     #-20h, sp, sp
  FFF5BE11  71022C            add     #58h+var_2C, sp, r2
  FFF5BE14  EF01              mov.l   sp, r1
  FFF5BE16  75431E            mov.l   #1Eh, r3
  FFF5BE19  7F8F              smovf
  FFF5BE1B  EFB1              mov.l   r11, r1
  FFF5BE1D  392103            bsr.w   sub_FFF5C13E  ; XREF OUT: 0xFFF5C13E:sub_FFF5C13E
  FFF5BE20  710020            add     #20h, sp, sp ; ' '
loc_FFF5BE23:
  ; XREF IN: 0xFFF5BD2B(Code_Near_Jump), 0xFFF5BDEC(Code_Near_Jump)
  FFF5BE23  6217              add     #1, r7
  FFF5BE25  5B77              movu.b  r7, r7
  FFF5BE27  755764            cmp     #64h, r7 ; 'd'
  FFF5BE2A  2205              bgeu.b  loc_FFF5BE2F  ; XREF OUT: 0xFFF5BE2F:loc_FFF5BE2F
  FFF5BE2C  38E2FE            bra.w   loc_FFF5BD0E  ; XREF OUT: 0xFFF5BD0E:loc_FFF5BD0E
loc_FFF5BE2F:
  ; XREF IN: 0xFFF5BE2A(Code_Near_Jump)
  FFF5BE2F  FB621EFF0000      mov.l   #byte_FF1E, r6  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BE35  B36E              movu.b  0Dh[r6], r6
  FFF5BE37  754FFF            mov.l   #-1, r15
  FFF5BE3A  6602              mov.l   #0, r2
  FFF5BE3C  75411A            mov.l   #1Ah, r1
  FFF5BE3F  FB3260D10000      mov.l   #byte_D160, r3  ; XREF OUT: 0x0000D160:byte_D160
loc_FFF5BE45:
  ; XREF IN: 0xFFF5BE72(Code_Near_Jump)
  FFF5BE45  5835              movu.b  [r3], r5
  FFF5BE47  755564            cmp     #64h, r5 ; 'd'
  FFF5BE4A  2222              bgeu.b  loc_FFF5BE6C  ; XREF OUT: 0xFFF5BE6C:loc_FFF5BE6C
  FFF5BE4C  EF54              mov.l   r5, r4
  FFF5BE4E  4765              cmp     r6, r5
  FFF5BE50  2819              bge.b   loc_FFF5BE69  ; XREF OUT: 0xFFF5BE69:loc_FFF5BE69
  FFF5BE52  5BFF              movu.b  r15, r15
  FFF5BE54  755FFF            cmp     #-1, r15
  FFF5BE57  200F              beq.b   loc_FFF5BE66  ; XREF OUT: 0xFFF5BE66:loc_FFF5BE66
  FFF5BE59  FBE260D10000      mov.l   #byte_D160, r14  ; XREF OUT: 0x0000D160:byte_D160
  FFF5BE5F  FECFE5            movu.b  [r15, r14], r5
  FFF5BE62  4745              cmp     r4, r5
  FFF5BE64  2805              bge.b   loc_FFF5BE69  ; XREF OUT: 0xFFF5BE69:loc_FFF5BE69
loc_FFF5BE66:
  ; XREF IN: 0xFFF5BE57(Code_Near_Jump)
  FFF5BE66  EF2F              mov.l   r2, r15
  FFF5BE68  0C                bra.s   loc_FFF5BE6C  ; XREF OUT: 0xFFF5BE6C:loc_FFF5BE6C
loc_FFF5BE69:
  ; XREF IN: 0xFFF5BE50(Code_Near_Jump), 0xFFF5BE64(Code_Near_Jump)
  FFF5BE69  F834FF            mov.b   #-1, [r3]
loc_FFF5BE6C:
  ; XREF IN: 0xFFF5BE4A(Code_Near_Jump), 0xFFF5BE68(Code_Near_Jump)
  FFF5BE6C  6212              add     #1, r2
  FFF5BE6E  6213              add     #1, r3
  FFF5BE70  6011              sub     #1, r1
  FFF5BE72  21D3              bne.b   loc_FFF5BE45  ; XREF OUT: 0xFFF5BE45:loc_FFF5BE45
  FFF5BE74  71032C            add     #38h+var_C, sp, r3
  FFF5BE77  710230            add     #38h+var_8, sp, r2
  FFF5BE7A  710134            add     #38h+var_4, sp, r1
  FFF5BE7D  05A6A6FF          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF5BE81  590534            movu.b  38h+var_4[sp], r5
  FFF5BE84  6135              cmp     #3, r5
  FFF5BE86  210E              bne.b   loc_FFF5BE94  ; XREF OUT: 0xFFF5BE94:loc_FFF5BE94
  FFF5BE88  59022C            movu.b  38h+var_C[sp], r2
  FFF5BE8B  590130            movu.b  38h+var_8[sp], r1
  FFF5BE8E  393105            bsr.w   sub_FFF5C3BF  ; XREF OUT: 0xFFF5C3BF:sub_FFF5C3BF
  FFF5BE91  3F6D16            rtsd    #58h, r6-r13 ; 'X'
loc_FFF5BE94:
  ; XREF IN: 0xFFF5BE86(Code_Near_Jump)
  FFF5BE94  3F6D16            rtsd    #58h, r6-r13
