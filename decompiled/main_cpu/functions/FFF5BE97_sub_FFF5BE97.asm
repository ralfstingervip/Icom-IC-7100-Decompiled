; ============================================================================
; Function: sub_FFF5BE97
; Address:  0xFFF5BE97 - 0xFFF5BFA4 (size=269 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2FB06 (sub_FFF2FAB3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5B899 (sub_FFF5B899) [Code_Near_Call]
;   -> 0xFFF5B846 (sub_FFF5B846) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CDEA: '89599999N'
;   0xFFF9CDF4: '179599999E'
; ============================================================================

sub_FFF5BE97:
  ; XREF IN: 0xFFF2FB06(Code_Near_Call)
  FFF5BE97  6E6B              pushm   r6-r11
  FFF5BE99  6080              sub     #8, sp
  FFF5BE9B  5825              movu.b  [r2], r5
  FFF5BE9D  EF38              mov.l   r3, r8
  FFF5BE9F  EF17              mov.l   r1, r7
  FFF5BEA1  592908            movu.b  8[r2], r9
  FFF5BEA4  593B09            movu.b  9[r3], r11
  FFF5BEA7  755539            cmp     #39h, r5 ; '9'
  FFF5BEAA  210C              bne.b   loc_FFF5BEB6  ; XREF OUT: 0xFFF5BEB6:loc_FFF5BEB6
  FFF5BEAC  75594E            cmp     #4Eh, r9 ; 'N'
  FFF5BEAF  1F                bne.s   loc_FFF5BEB6  ; XREF OUT: 0xFFF5BEB6:loc_FFF5BEB6
  FFF5BEB0  FB22EACDF9FF      mov.l   #a89599999n, r2; "89599999N"  ; XREF OUT: 0xFFF9CDEA:a89599999n
loc_FFF5BEB6:
  ; XREF IN: 0xFFF5BEAA(Code_Near_Jump), 0xFFF5BEAF(Code_Near_Jump)
  FFF5BEB6  EF01              mov.l   sp, r1
  FFF5BEB8  39E1F9            bsr.w   sub_FFF5B899  ; XREF OUT: 0xFFF5B899:sub_FFF5B899
  FFF5BEBB  B00C              movu.b  8+var_7[sp], r4
  FFF5BEBD  5806              movu.b  8+var_8[sp], r6
  FFF5BEBF  6C84              shll    #8, r4
  FFF5BEC1  490402            add     8+var_6[sp], r4
  FFF5BEC4  5F44              movu.w  r4, r4
  FFF5BEC6  EF4A              mov.l   r4, r10
  FFF5BEC8  75594E            cmp     #4Eh, r9 ; 'N'
  FFF5BECB  1E                bne.s   loc_FFF5BED1  ; XREF OUT: 0xFFF5BED1:loc_FFF5BED1
  FFF5BECC  71665A            add     #5Ah, r6, r6 ; 'Z'
  FFF5BECF  2E1C              bra.b   loc_FFF5BEEB  ; XREF OUT: 0xFFF5BEEB:loc_FFF5BEEB
loc_FFF5BED1:
  ; XREF IN: 0xFFF5BECB(Code_Near_Jump)
  FFF5BED1  610A              cmp     #0, r10
  FFF5BED3  19                bne.s   loc_FFF5BEDC  ; XREF OUT: 0xFFF5BEDC:loc_FFF5BEDC
  FFF5BED4  75455A            mov.l   #5Ah, r5 ; 'Z'
  FFF5BED7  FF0665            sub     r6, r5, r6
  FFF5BEDA  2E11              bra.b   loc_FFF5BEEB  ; XREF OUT: 0xFFF5BEEB:loc_FFF5BEEB
loc_FFF5BEDC:
  ; XREF IN: 0xFFF5BED3(Code_Near_Jump)
  FFF5BEDC  FB2E60EA00        mov.l   #byte_EA60, r2  ; XREF OUT: 0x0000EA60:byte_EA60
  FFF5BEE1  754559            mov.l   #59h, r5 ; 'Y'
  FFF5BEE4  4342              sub     r4, r2
  FFF5BEE6  FF0665            sub     r6, r5, r6
  FFF5BEE9  5F2A              movu.w  r2, r10
loc_FFF5BEEB:
  ; XREF IN: 0xFFF5BECF(Code_Near_Jump), 0xFFF5BEDA(Code_Near_Jump)
  FFF5BEEB  5885              movu.b  [r8], r5
  FFF5BEED  755531            cmp     #31h, r5 ; '1'
  FFF5BEF0  2114              bne.b   loc_FFF5BF04  ; XREF OUT: 0xFFF5BF04:loc_FFF5BF04
  FFF5BEF2  598501            movu.b  1[r8], r5
  FFF5BEF5  755538            cmp     #38h, r5 ; '8'
  FFF5BEF8  210C              bne.b   loc_FFF5BF04  ; XREF OUT: 0xFFF5BF04:loc_FFF5BF04
  FFF5BEFA  755B45            cmp     #45h, r11 ; 'E'
  FFF5BEFD  1F                bne.s   loc_FFF5BF04  ; XREF OUT: 0xFFF5BF04:loc_FFF5BF04
  FFF5BEFE  FB82F4CDF9FF      mov.l   #a179599999e, r8; "179599999E"  ; XREF OUT: 0xFFF9CDF4:a179599999e
loc_FFF5BF04:
  ; XREF IN: 0xFFF5BEF0(Code_Near_Jump), 0xFFF5BEF8(Code_Near_Jump), 0xFFF5BEFD(Code_Near_Jump)
  FFF5BF04  710104            add     #8+var_4, sp, r1
  FFF5BF07  EF82              mov.l   r8, r2
  FFF5BF09  393DF9            bsr.w   sub_FFF5B846  ; XREF OUT: 0xFFF5B846:sub_FFF5B846
  FFF5BF0C  B10D              movu.b  8+var_3[sp], r5
  FFF5BF0E  B103              movu.b  8+var_4[sp], r3
  FFF5BF10  6C85              shll    #8, r5
  FFF5BF12  490506            add     8+var_2[sp], r5
  FFF5BF15  5F55              movu.w  r5, r5
  FFF5BF17  EF54              mov.l   r5, r4
  FFF5BF19  755B45            cmp     #45h, r11 ; 'E'
  FFF5BF1C  1F                bne.s   loc_FFF5BF23  ; XREF OUT: 0xFFF5BF23:loc_FFF5BF23
  FFF5BF1D  7233B400          add     #0B4h, r3, r3
  FFF5BF21  2E1C              bra.b   loc_FFF5BF3D  ; XREF OUT: 0xFFF5BF3D:loc_FFF5BF3D
loc_FFF5BF23:
  ; XREF IN: 0xFFF5BF1C(Code_Near_Jump)
  FFF5BF23  6104              cmp     #0, r4
  FFF5BF25  19                bne.s   loc_FFF5BF2E  ; XREF OUT: 0xFFF5BF2E:loc_FFF5BF2E
  FFF5BF26  7545B4            mov.l   #-4Ch, r5
  FFF5BF29  FF0335            sub     r3, r5, r3
  FFF5BF2C  2E11              bra.b   loc_FFF5BF3D  ; XREF OUT: 0xFFF5BF3D:loc_FFF5BF3D
loc_FFF5BF2E:
  ; XREF IN: 0xFFF5BF25(Code_Near_Jump)
  FFF5BF2E  FB2E60EA00        mov.l   #byte_EA60, r2  ; XREF OUT: 0x0000EA60:byte_EA60
  FFF5BF33  7544B3            mov.l   #-4Dh, r4
  FFF5BF36  4352              sub     r5, r2
  FFF5BF38  FF0334            sub     r3, r4, r3
  FFF5BF3B  5F24              movu.w  r2, r4
loc_FFF5BF3D:
  ; XREF IN: 0xFFF5BF21(Code_Near_Jump), 0xFFF5BF2C(Code_Near_Jump)
  FFF5BF3D  5F32              movu.w  r3, r2
  FFF5BF3F  EF25              mov.l   r2, r5
  FFF5BF41  FD748514          div     #14h, r5
  FFF5BF45  715541            add     #41h, r5, r5 ; 'A'
  FFF5BF48  5B66              movu.b  r6, r6
  FFF5BF4A  FD2075            mov.b   r5, [r7+]
  FFF5BF4D  66A1              mov.l   #0Ah, r1
  FFF5BF4F  EF65              mov.l   r6, r5
  FFF5BF51  FC2315            div     r1, r5
  FFF5BF54  715541            add     #41h, r5, r5 ; 'A'
  FFF5BF57  FD2075            mov.b   r5, [r7+]
  FFF5BF5A  EF25              mov.l   r2, r5
  FFF5BF5C  FD748564          div     #64h, r5 ; 'd'
  FFF5BF60  751564            mul     #64h, r5 ; 'd'
  FFF5BF63  FF0352            sub     r5, r2, r3
  FFF5BF66  5B35              movu.b  r3, r5
  FFF5BF68  6A15              shar    #1, r5
  FFF5BF6A  EF53              mov.l   r5, r3
  FFF5BF6C  FC2313            div     r1, r3
  FFF5BF6F  4F13              mul     r1, r3
  FFF5BF71  4335              sub     r3, r5
  FFF5BF73  715530            add     #30h, r5, r5 ; '0'
  FFF5BF76  FD2075            mov.b   r5, [r7+]
  FFF5BF79  EF65              mov.l   r6, r5
  FFF5BF7B  FC2315            div     r1, r5
  FFF5BF7E  4F15              mul     r1, r5
  FFF5BF80  4356              sub     r5, r6
  FFF5BF82  716530            add     #30h, r6, r5 ; '0'
  FFF5BF85  FD2075            mov.b   r5, [r7+]
  FFF5BF88  FD78848813        div     #1388h, r4
  FFF5BF8D  7C02              btst    #0, r2
  FFF5BF8F  13                beq.s   loc_FFF5BF92  ; XREF OUT: 0xFFF5BF92:loc_FFF5BF92
  FFF5BF90  62C4              add     #0Ch, r4
loc_FFF5BF92:
  ; XREF IN: 0xFFF5BF8F(Code_Near_Jump)
  FFF5BF92  FD788AC409        div     #9C4h, r10
  FFF5BF97  714541            add     #41h, r4, r5 ; 'A'
  FFF5BF9A  C375              mov.b   r5, [r7]
  FFF5BF9C  71A541            add     #41h, r10, r5 ; 'A'
  FFF5BF9F  807D              mov.b   r5, 1[r7]
  FFF5BFA1  3F6B08            rtsd    #20h, r6-r11
