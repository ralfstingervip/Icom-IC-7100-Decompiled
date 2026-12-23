; ============================================================================
; Function: sub_FFF2DE2F
; Address:  0xFFF2DE2F - 0xFFF2DEE2 (size=179 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2DF36 (sub_FFF2DF2D) [Code_Near_Call]
;   <- 0xFFF2DF9C (sub_FFF37AED) [Code_Near_Call]
;   <- 0xFFF2E512 (sub_FFF38DB3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BE25 (sub_FFF3BE25) [Code_Near_Call]
; ============================================================================

sub_FFF2DE2F:
  ; XREF IN: 0xFFF2DF36(Code_Near_Call), 0xFFF2DF9C(Code_Near_Call), 0xFFF2E512(Code_Near_Call)
  FFF2DE2F  6E6C              pushm   r6-r12
  FFF2DE31  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2DE37  EF1A              mov.l   r1, r10
  FFF2DE39  5DF105            movu.w  0Ah[r15], r1
  FFF2DE3C  EF3C              mov.l   r3, r12
  FFF2DE3E  EF2B              mov.l   r2, r11
  FFF2DE40  05E5DF00          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF2DE44  6608              mov.l   #0, r8
  FFF2DE46  FB6A0401          mov.l   #104h, r6
  FFF2DE4A  7547AD            mov.l   #-53h, r7
  FFF2DE4D  754942            mov.l   #42h, r9 ; 'B'
  FFF2DE50  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2DE56  6121              cmp     #2, r1
  FFF2DE58  1E                bne.s   loc_FFF2DE5E  ; XREF OUT: 0xFFF2DE5E:loc_FFF2DE5E
  FFF2DE59  5C35              movu.w  [r3], r5
  FFF2DE5B  6435              and     #3, r5
  FFF2DE5D  0B                bra.s   loc_FFF2DE60  ; XREF OUT: 0xFFF2DE60:loc_FFF2DE60
loc_FFF2DE5E:
  ; XREF IN: 0xFFF2DE58(Code_Near_Jump)
  FFF2DE5E  5C35              movu.w  [r3], r5
loc_FFF2DE60:
  ; XREF IN: 0xFFF2DE5D(Code_Near_Jump)
  FFF2DE60  EF53              mov.l   r5, r3
  FFF2DE62  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2DE68  5DF205            movu.w  0Ah[r15], r2
  FFF2DE6B  75526D            cmp     #6Dh, r2 ; 'm'
  FFF2DE6E  1E                bne.s   loc_FFF2DE74  ; XREF OUT: 0xFFF2DE74:loc_FFF2DE74
  FFF2DE6F  7546A7            mov.l   #-59h, r6
  FFF2DE72  2E5C              bra.b   loc_FFF2DECE  ; XREF OUT: 0xFFF2DECE:loc_FFF2DECE
loc_FFF2DE74:
  ; XREF IN: 0xFFF2DE6E(Code_Near_Jump)
  FFF2DE74  7552AA            cmp     #-56h, r2
  FFF2DE77  2055              beq.b   loc_FFF2DECC  ; XREF OUT: 0xFFF2DECC:loc_FFF2DECC
  FFF2DE79  75525B            cmp     #5Bh, r2 ; '['
  FFF2DE7C  2050              beq.b   loc_FFF2DECC  ; XREF OUT: 0xFFF2DECC:loc_FFF2DECC
  FFF2DE7E  FB12A8360000      mov.l   #byte_36A8, r1  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2DE84  B11D              movu.b  5[r1], r5
  FFF2DE86  7555FF            cmp     #-1, r5
  FFF2DE89  2033              beq.b   loc_FFF2DEBC  ; XREF OUT: 0xFFF2DEBC:loc_FFF2DEBC
  FFF2DE8B  5F35              movu.w  r3, r5
  FFF2DE8D  FB828AAF0000      mov.l   #byte_AF8A, r8  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2DE93  6335              mul     #3, r5
  FFF2DE95  4B58              add     r5, r8
  FFF2DE97  5885              movu.b  [r8], r5
  FFF2DE99  6125              cmp     #2, r5
  FFF2DE9B  200C              beq.b   loc_FFF2DEA7  ; XREF OUT: 0xFFF2DEA7:loc_FFF2DEA7
  FFF2DE9D  6115              cmp     #1, r5
  FFF2DE9F  200F              beq.b   loc_FFF2DEAE  ; XREF OUT: 0xFFF2DEAE:loc_FFF2DEAE
  FFF2DEA1  6135              cmp     #3, r5
  FFF2DEA3  2012              beq.b   loc_FFF2DEB5  ; XREF OUT: 0xFFF2DEB5:loc_FFF2DEB5
  FFF2DEA5  2E26              bra.b   loc_FFF2DECB  ; XREF OUT: 0xFFF2DECB:loc_FFF2DECB
loc_FFF2DEA7:
  ; XREF IN: 0xFFF2DE9B(Code_Near_Jump)
  FFF2DEA7  718501            add     #1, r8, r5
  FFF2DEAA  5C56              movu.w  [r5], r6
  FFF2DEAC  2E1F              bra.b   loc_FFF2DECB  ; XREF OUT: 0xFFF2DECB:loc_FFF2DECB
loc_FFF2DEAE:
  ; XREF IN: 0xFFF2DE9F(Code_Near_Jump)
  FFF2DEAE  718501            add     #1, r8, r5
  FFF2DEB1  5C57              movu.w  [r5], r7
  FFF2DEB3  2E18              bra.b   loc_FFF2DECB  ; XREF OUT: 0xFFF2DECB:loc_FFF2DECB
loc_FFF2DEB5:
  ; XREF IN: 0xFFF2DEA3(Code_Near_Jump)
  FFF2DEB5  718501            add     #1, r8, r5
  FFF2DEB8  5C59              movu.w  [r5], r9
  FFF2DEBA  2E11              bra.b   loc_FFF2DECB  ; XREF OUT: 0xFFF2DECB:loc_FFF2DECB
loc_FFF2DEBC:
  ; XREF IN: 0xFFF2DE89(Code_Near_Jump)
  FFF2DEBC  755226            cmp     #26h, r2 ; '&'
  FFF2DEBF  1A                bne.s   loc_FFF2DEC9  ; XREF OUT: 0xFFF2DEC9:loc_FFF2DEC9
  FFF2DEC0  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF2DEC6  5C56              movu.w  [r5], r6
  FFF2DEC8  0B                bra.s   loc_FFF2DECB  ; XREF OUT: 0xFFF2DECB:loc_FFF2DECB
loc_FFF2DEC9:
  ; XREF IN: 0xFFF2DEBF(Code_Near_Jump)
  FFF2DEC9  EF27              mov.l   r2, r7
loc_FFF2DECB:
  ; XREF IN: 0xFFF2DEA5(Code_Near_Jump), 0xFFF2DEAC(Code_Near_Jump), 0xFFF2DEB3(Code_Near_Jump), 0xFFF2DEBA(Code_Near_Jump), 0xFFF2DEC8(Code_Near_Jump)
  FFF2DECB  0B                bra.s   loc_FFF2DECE  ; XREF OUT: 0xFFF2DECE:loc_FFF2DECE
loc_FFF2DECC:
  ; XREF IN: 0xFFF2DE77(Code_Near_Jump), 0xFFF2DE7C(Code_Near_Jump)
  FFF2DECC  EF27              mov.l   r2, r7
loc_FFF2DECE:
  ; XREF IN: 0xFFF2DE72(Code_Near_Jump), 0xFFF2DECB(Code_Near_Jump)
  FFF2DECE  610A              cmp     #0, r10
  FFF2DED0  13                beq.s   loc_FFF2DED3  ; XREF OUT: 0xFFF2DED3:loc_FFF2DED3
  FFF2DED1  D3A6              mov.w   r6, [r10]
loc_FFF2DED3:
  ; XREF IN: 0xFFF2DED0(Code_Near_Jump)
  FFF2DED3  610B              cmp     #0, r11
  FFF2DED5  13                beq.s   loc_FFF2DED8  ; XREF OUT: 0xFFF2DED8:loc_FFF2DED8
  FFF2DED6  D3B7              mov.w   r7, [r11]
loc_FFF2DED8:
  ; XREF IN: 0xFFF2DED5(Code_Near_Jump)
  FFF2DED8  610C              cmp     #0, r12
  FFF2DEDA  13                beq.s   loc_FFF2DEDD  ; XREF OUT: 0xFFF2DEDD:loc_FFF2DEDD
  FFF2DEDB  D3C9              mov.w   r9, [r12]
loc_FFF2DEDD:
  ; XREF IN: 0xFFF2DEDA(Code_Near_Jump)
  FFF2DEDD  EF81              mov.l   r8, r1
  FFF2DEDF  3F6C07            rtsd    #1Ch, r6-r12
