; ============================================================================
; Function: sub_FFF4B9FF
; Address:  0xFFF4B9FF - 0xFFF4BB9C (size=413 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF381F3 (sub_FFF381E9) [Code_Near_Jump]
;   <- 0xFFF3820D (sub_FFF381F7) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF4F9C0 (sub_FFF4F9C0) [Code_Near_Call]
;   -> 0xFFF4F9C9 (sub_FFF4F9C9) [Code_Near_Call]
;   -> 0xFFF4F9D2 (sub_FFF4F9D2) [Code_Near_Call]
;   -> 0xFFF4F9B7 (sub_FFF4F9B7) [Code_Near_Call]
;   -> 0xFFF522D2 (sub_FFF522D2) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF57AB7 (sub_FFF57AB7) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF51217 (sub_FFF51217) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF4B9FF:
  ; XREF IN: 0xFFF381F3(Code_Near_Jump), 0xFFF3820D(Code_Near_Call)
  FFF4B9FF  6E68              pushm   r6-r8
  FFF4BA01  7100E8            add     #-18h, sp, sp
  FFF4BA04  5B15              movu.b  r1, r5
  FFF4BA06  5B26              movu.b  r2, r6
  FFF4BA08  6618              mov.l   #1, r8
  FFF4BA0A  EF57              mov.l   r5, r7
  FFF4BA0C  6115              cmp     #1, r5
  FFF4BA0E  200C              beq.b   loc_FFF4BA1A  ; XREF OUT: 0xFFF4BA1A:loc_FFF4BA1A
  FFF4BA10  6125              cmp     #2, r5
  FFF4BA12  200E              beq.b   loc_FFF4BA20  ; XREF OUT: 0xFFF4BA20:loc_FFF4BA20
  FFF4BA14  6135              cmp     #3, r5
  FFF4BA16  200F              beq.b   loc_FFF4BA25  ; XREF OUT: 0xFFF4BA25:loc_FFF4BA25
  FFF4BA18  2E12              bra.b   loc_FFF4BA2A  ; XREF OUT: 0xFFF4BA2A:loc_FFF4BA2A
loc_FFF4BA1A:
  ; XREF IN: 0xFFF4BA0E(Code_Near_Jump)
  FFF4BA1A  05A63F00          bsr.a   sub_FFF4F9C0  ; XREF OUT: 0xFFF4F9C0:sub_FFF4F9C0
  FFF4BA1E  2E10              bra.b   loc_FFF4BA2E  ; XREF OUT: 0xFFF4BA2E:loc_FFF4BA2E
loc_FFF4BA20:
  ; XREF IN: 0xFFF4BA12(Code_Near_Jump)
  FFF4BA20  05A93F00          bsr.a   sub_FFF4F9C9  ; XREF OUT: 0xFFF4F9C9:sub_FFF4F9C9
  FFF4BA24  0A                bra.s   loc_FFF4BA2E  ; XREF OUT: 0xFFF4BA2E:loc_FFF4BA2E
loc_FFF4BA25:
  ; XREF IN: 0xFFF4BA16(Code_Near_Jump)
  FFF4BA25  05AD3F00          bsr.a   sub_FFF4F9D2  ; XREF OUT: 0xFFF4F9D2:sub_FFF4F9D2
  FFF4BA29  0D                bra.s   loc_FFF4BA2E  ; XREF OUT: 0xFFF4BA2E:loc_FFF4BA2E
loc_FFF4BA2A:
  ; XREF IN: 0xFFF4BA18(Code_Near_Jump)
  FFF4BA2A  058D3F00          bsr.a   sub_FFF4F9B7  ; XREF OUT: 0xFFF4F9B7:sub_FFF4F9B7
loc_FFF4BA2E:
  ; XREF IN: 0xFFF4BA1E(Code_Near_Jump), 0xFFF4BA24(Code_Near_Jump), 0xFFF4BA29(Code_Near_Jump)
  FFF4BA2E  E301              mov.l   r1, 18h+var_18[sp]
  FFF4BA30  05A26800          bsr.a   sub_FFF522D2  ; XREF OUT: 0xFFF522D2:sub_FFF522D2
  FFF4BA34  6101              cmp     #0, r1
  FFF4BA36  210E              bne.b   loc_FFF4BA44  ; XREF OUT: 0xFFF4BA44:loc_FFF4BA44
  FFF4BA38  6106              cmp     #0, r6
  FFF4BA3A  201E              beq.b   loc_FFF4BA58  ; XREF OUT: 0xFFF4BA58:loc_FFF4BA58
  FFF4BA3C  6603              mov.l   #0, r3
  FFF4BA3E  6612              mov.l   #1, r2
  FFF4BA40  6631              mov.l   #3, r1
  FFF4BA42  2E12              bra.b   loc_FFF4BA54  ; XREF OUT: 0xFFF4BA54:loc_FFF4BA54
loc_FFF4BA44:
  ; XREF IN: 0xFFF4BA36(Code_Near_Jump)
  FFF4BA44  5805              movu.b  18h+var_18[sp], r5
  FFF4BA46  6125              cmp     #2, r5
  FFF4BA48  2115              bne.b   loc_FFF4BA5D  ; XREF OUT: 0xFFF4BA5D:loc_FFF4BA5D
  FFF4BA4A  6106              cmp     #0, r6
  FFF4BA4C  200C              beq.b   loc_FFF4BA58  ; XREF OUT: 0xFFF4BA58:loc_FFF4BA58
  FFF4BA4E  6603              mov.l   #0, r3
  FFF4BA50  6612              mov.l   #1, r2
  FFF4BA52  6621              mov.l   #2, r1
loc_FFF4BA54:
  ; XREF IN: 0xFFF4BA42(Code_Near_Jump)
  FFF4BA54  055A55FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF4BA58:
  ; XREF IN: 0xFFF4BA3A(Code_Near_Jump), 0xFFF4BA4C(Code_Near_Jump)
  FFF4BA58  6628              mov.l   #2, r8
  FFF4BA5A  383D01            bra.w   loc_FFF4BB97  ; XREF OUT: 0xFFF4BB97:loc_FFF4BB97
loc_FFF4BA5D:
  ; XREF IN: 0xFFF4BA48(Code_Near_Jump)
  FFF4BA5D  6106              cmp     #0, r6
  FFF4BA5F  3A3801            beq.w   loc_FFF4BB97  ; XREF OUT: 0xFFF4BB97:loc_FFF4BB97
  FFF4BA62  FB42A2340000      mov.l   #byte_34A2, r4  ; XREF OUT: 0x000034A2:byte_34A2
  FFF4BA68  C44014            mov.b   [r4], 18h+var_4[sp]
  FFF4BA6B  6117              cmp     #1, r7
  FFF4BA6D  2010              beq.b   loc_FFF4BA7D  ; XREF OUT: 0xFFF4BA7D:loc_FFF4BA7D
  FFF4BA6F  6127              cmp     #2, r7
  FFF4BA71  2026              beq.b   loc_FFF4BA97  ; XREF OUT: 0xFFF4BA97:loc_FFF4BA97
  FFF4BA73  710104            add     #18h+var_14, sp, r1
  FFF4BA76  6137              cmp     #3, r7
  FFF4BA78  2055              beq.b   loc_FFF4BACD  ; XREF OUT: 0xFFF4BACD:loc_FFF4BACD
  FFF4BA7A  389000            bra.w   loc_FFF4BB0A  ; XREF OUT: 0xFFF4BB0A:loc_FFF4BB0A
loc_FFF4BA7D:
  ; XREF IN: 0xFFF4BA6D(Code_Near_Jump)
  FFF4BA7D  FB22C2340000      mov.l   #byte_34C2, r2  ; XREF OUT: 0x000034C2:byte_34C2
  FFF4BA83  710104            add     #18h+var_14, sp, r1
  FFF4BA86  0531C000          bsr.a   sub_FFF57AB7  ; XREF OUT: 0xFFF57AB7:sub_FFF57AB7
  FFF4BA8A  71010C            add     #18h+var_C, sp, r1
  FFF4BA8D  710204            add     #18h+var_14, sp, r2
  FFF4BA90  6683              mov.l   #8, r3
  FFF4BA92  7F8F              smovf
  FFF4BA94  38C500            bra.w   loc_FFF4BB59  ; XREF OUT: 0xFFF4BB59:loc_FFF4BB59
loc_FFF4BA97:
  ; XREF IN: 0xFFF4BA71(Code_Near_Jump)
  FFF4BA97  710104            add     #18h+var_14, sp, r1
  FFF4BA9A  FB22B2340000      mov.l   #byte_34B2, r2  ; XREF OUT: 0x000034B2:byte_34B2
  FFF4BAA0  6683              mov.l   #8, r3
  FFF4BAA2  7F8F              smovf
  FFF4BAA4  F50614            btst    #6, 18h+var_4[sp].b
  FFF4BAA7  2019              beq.b   loc_FFF4BAC0  ; XREF OUT: 0xFFF4BAC0:loc_FFF4BAC0
  FFF4BAA9  FB22BA340000      mov.l   #byte_34BA, r2  ; XREF OUT: 0x000034BA:byte_34BA
  FFF4BAAF  B1AD              movu.b  7[r2], r5
  FFF4BAB1  755547            cmp     #47h, r5 ; 'G'
  FFF4BAB4  210C              bne.b   loc_FFF4BAC0  ; XREF OUT: 0xFFF4BAC0:loc_FFF4BAC0
  FFF4BAB6  71010C            add     #18h+var_C, sp, r1
  FFF4BAB9  6683              mov.l   #8, r3
  FFF4BABB  7F8F              smovf
  FFF4BABD  389F00            bra.w   loc_FFF4BB5C  ; XREF OUT: 0xFFF4BB5C:loc_FFF4BB5C
loc_FFF4BAC0:
  ; XREF IN: 0xFFF4BAA7(Code_Near_Jump), 0xFFF4BAB4(Code_Near_Jump)
  FFF4BAC0  71010C            add     #18h+var_C, sp, r1
  FFF4BAC3  710204            add     #18h+var_14, sp, r2
  FFF4BAC6  6683              mov.l   #8, r3
  FFF4BAC8  7F8F              smovf
  FFF4BACA  388F00            bra.w   loc_FFF4BB59  ; XREF OUT: 0xFFF4BB59:loc_FFF4BB59
loc_FFF4BACD:
  ; XREF IN: 0xFFF4BA78(Code_Near_Jump)
  FFF4BACD  FB22BA340000      mov.l   #byte_34BA, r2  ; XREF OUT: 0x000034BA:byte_34BA
  FFF4BAD3  6683              mov.l   #8, r3
  FFF4BAD5  7F8F              smovf
  FFF4BAD7  F50614            btst    #6, 18h+var_4[sp].b
  FFF4BADA  FCDB52            scgeu.l r5
  FFF4BADD  715600            add     #0, r5, r6
  FFF4BAE0  2117              bne.b   loc_FFF4BAF7  ; XREF OUT: 0xFFF4BAF7:loc_FFF4BAF7
  FFF4BAE2  FB22B2340000      mov.l   #byte_34B2, r2  ; XREF OUT: 0x000034B2:byte_34B2
  FFF4BAE8  B1AD              movu.b  7[r2], r5
  FFF4BAEA  755547            cmp     #47h, r5 ; 'G'
  FFF4BAED  1A                bne.s   loc_FFF4BAF7  ; XREF OUT: 0xFFF4BAF7:loc_FFF4BAF7
  FFF4BAEE  71010C            add     #18h+var_C, sp, r1
  FFF4BAF1  6683              mov.l   #8, r3
  FFF4BAF3  7F8F              smovf
  FFF4BAF5  2E0F              bra.b   loc_FFF4BB04  ; XREF OUT: 0xFFF4BB04:loc_FFF4BB04
loc_FFF4BAF7:
  ; XREF IN: 0xFFF4BAE0(Code_Near_Jump), 0xFFF4BAED(Code_Near_Jump)
  FFF4BAF7  71010C            add     #18h+var_C, sp, r1
  FFF4BAFA  710204            add     #18h+var_14, sp, r2
  FFF4BAFD  6683              mov.l   #8, r3
  FFF4BAFF  7F8F              smovf
  FFF4BB01  3C8347            mov.b   #47h, 18h+var_5[sp] ; 'G'
loc_FFF4BB04:
  ; XREF IN: 0xFFF4BAF5(Code_Near_Jump)
  FFF4BB04  6106              cmp     #0, r6
  FFF4BB06  2079              beq.b   loc_FFF4BB7F  ; XREF OUT: 0xFFF4BB7F:loc_FFF4BB7F
  FFF4BB08  2E54              bra.b   loc_FFF4BB5C  ; XREF OUT: 0xFFF4BB5C:loc_FFF4BB5C
loc_FFF4BB0A:
  ; XREF IN: 0xFFF4BA7A(Code_Near_Jump)
  FFF4BB0A  FB62A6340000      mov.l   #byte_34A6, r6  ; XREF OUT: 0x000034A6:byte_34A6
  FFF4BB10  EF62              mov.l   r6, r2
  FFF4BB12  6683              mov.l   #8, r3
  FFF4BB14  7F8F              smovf
  FFF4BB16  FB72BA340000      mov.l   #byte_34BA, r7  ; XREF OUT: 0x000034BA:byte_34BA
  FFF4BB1C  EF72              mov.l   r7, r2
  FFF4BB1E  EF61              mov.l   r6, r1
  FFF4BB20  6683              mov.l   #8, r3
  FFF4BB22  05D9FA02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4BB26  6101              cmp     #0, r1
  FFF4BB28  2038              beq.b   loc_FFF4BB60  ; XREF OUT: 0xFFF4BB60:loc_FFF4BB60
  FFF4BB2A  EF72              mov.l   r7, r2
  FFF4BB2C  EF61              mov.l   r6, r1
  FFF4BB2E  6673              mov.l   #7, r3
  FFF4BB30  05CBFA02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4BB34  6101              cmp     #0, r1
  FFF4BB36  2119              bne.b   loc_FFF4BB4F  ; XREF OUT: 0xFFF4BB4F:loc_FFF4BB4F
  FFF4BB38  B1ED              movu.b  7[r6], r5
  FFF4BB3A  755541            cmp     #41h, r5 ; 'A'
  FFF4BB3D  16                beq.s   loc_FFF4BB43  ; XREF OUT: 0xFFF4BB43:loc_FFF4BB43
  FFF4BB3E  755520            cmp     #20h, r5 ; ' '
  FFF4BB41  210E              bne.b   loc_FFF4BB4F  ; XREF OUT: 0xFFF4BB4F:loc_FFF4BB4F
loc_FFF4BB43:
  ; XREF IN: 0xFFF4BB3D(Code_Near_Jump)
  FFF4BB43  B1FD              movu.b  7[r7], r5
  FFF4BB45  755541            cmp     #41h, r5 ; 'A'
  FFF4BB48  2018              beq.b   loc_FFF4BB60  ; XREF OUT: 0xFFF4BB60:loc_FFF4BB60
  FFF4BB4A  755520            cmp     #20h, r5 ; ' '
  FFF4BB4D  2013              beq.b   loc_FFF4BB60  ; XREF OUT: 0xFFF4BB60:loc_FFF4BB60
loc_FFF4BB4F:
  ; XREF IN: 0xFFF4BB36(Code_Near_Jump), 0xFFF4BB41(Code_Near_Jump)
  FFF4BB4F  71010C            add     #18h+var_C, sp, r1
  FFF4BB52  710204            add     #18h+var_14, sp, r2
  FFF4BB55  6683              mov.l   #8, r3
  FFF4BB57  7F8F              smovf
loc_FFF4BB59:
  ; XREF IN: 0xFFF4BA94(Code_Near_Jump), 0xFFF4BACA(Code_Near_Jump)
  FFF4BB59  3C8347            mov.b   #47h, 18h+var_5[sp] ; 'G'
loc_FFF4BB5C:
  ; XREF IN: 0xFFF4BABD(Code_Near_Jump), 0xFFF4BB08(Code_Near_Jump)
  FFF4BB5C  6603              mov.l   #0, r3
  FFF4BB5E  2E29              bra.b   loc_FFF4BB87  ; XREF OUT: 0xFFF4BB87:loc_FFF4BB87
loc_FFF4BB60:
  ; XREF IN: 0xFFF4BB28(Code_Near_Jump), 0xFFF4BB48(Code_Near_Jump), 0xFFF4BB4D(Code_Near_Jump)
  FFF4BB60  FB22B2340000      mov.l   #byte_34B2, r2  ; XREF OUT: 0x000034B2:byte_34B2
  FFF4BB66  B1AD              movu.b  7[r2], r5
  FFF4BB68  71010C            add     #18h+var_C, sp, r1
  FFF4BB6B  755547            cmp     #47h, r5 ; 'G'
  FFF4BB6E  1F                bne.s   loc_FFF4BB75  ; XREF OUT: 0xFFF4BB75:loc_FFF4BB75
  FFF4BB6F  6683              mov.l   #8, r3
  FFF4BB71  7F8F              smovf
  FFF4BB73  2E0C              bra.b   loc_FFF4BB7F  ; XREF OUT: 0xFFF4BB7F:loc_FFF4BB7F
loc_FFF4BB75:
  ; XREF IN: 0xFFF4BB6E(Code_Near_Jump)
  FFF4BB75  710204            add     #18h+var_14, sp, r2
  FFF4BB78  6683              mov.l   #8, r3
  FFF4BB7A  7F8F              smovf
  FFF4BB7C  3C8347            mov.b   #47h, 18h+var_5[sp] ; 'G'
loc_FFF4BB7F:
  ; XREF IN: 0xFFF4BB06(Code_Near_Jump), 0xFFF4BB73(Code_Near_Jump)
  FFF4BB7F  FB42A2340000      mov.l   #byte_34A2, r4  ; XREF OUT: 0x000034A2:byte_34A2
  FFF4BB85  AAC3              mov.l   28h[r4], r3
loc_FFF4BB87:
  ; XREF IN: 0xFFF4BB5E(Code_Near_Jump)
  FFF4BB87  71020C            add     #18h+var_C, sp, r2
  FFF4BB8A  710104            add     #18h+var_14, sp, r1
  FFF4BB8D  6674              mov.l   #7, r4
  FFF4BB8F  05885600          bsr.a   sub_FFF51217  ; XREF OUT: 0xFFF51217:sub_FFF51217
  FFF4BB93  054BB8FE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF4BB97:
  ; XREF IN: 0xFFF4BA5A(Code_Near_Jump), 0xFFF4BA5F(Code_Near_Jump)
  FFF4BB97  EF81              mov.l   r8, r1
  FFF4BB99  3F6809            rtsd    #24h, r6-r8
