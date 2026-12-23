; ============================================================================
; Function: sub_FFF261D8
; Address:  0xFFF261D8 - 0xFFF2649D (size=709 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2654E (sub_FFF2652E) [Code_Near_Call]
; Callees (20):
;   -> 0xFFF4D6DB (sub_FFF4D6DB) [Code_Near_Call]
;   -> 0xFFF4D765 (sub_FFF4D765) [Code_Near_Call]
;   -> 0xFFF4D72C (sub_FFF4D72C) [Code_Near_Call]
;   -> 0xFFF26150 (sub_FFF26150) [Code_Near_Call]
;   -> 0xFFF2616C (sub_FFF2616C) [Code_Near_Call]
;   -> 0xFFF4D7FE (sub_FFF4D7FE) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF26196 (sub_FFF26196) [Code_Near_Call]
;   -> 0xFFF4D804 (sub_FFF4D804) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF4D7BF (sub_FFF4D7BF) [Code_Near_Call]
;   -> 0xFFF4D7DF (sub_FFF4D7DF) [Code_Near_Call]
;   -> 0xFFF4D7AF (sub_FFF4D7AF) [Code_Near_Call]
;   -> 0xFFF4D822 (sub_FFF4D822) [Code_Near_Call]
;   -> 0xFFF4D826 (sub_FFF4D826) [Code_Near_Call]
;   -> 0xFFF4D812 (sub_FFF4D812) [Code_Near_Call]
;   -> 0xFFF4D68D (sub_FFF4D68D) [Code_Near_Call]
;   -> 0xFFF4D69D (sub_FFF4D69D) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E839: 'GROUP   '
; ============================================================================

sub_FFF261D8:
  ; XREF IN: 0xFFF2654E(Code_Near_Call)
  FFF261D8  6E6B              pushm   r6-r11
  FFF261DA  05017502          bsr.a   sub_FFF4D6DB  ; XREF OUT: 0xFFF4D6DB:sub_FFF4D6DB
  FFF261DE  6606              mov.l   #0, r6
  FFF261E0  6131              cmp     #3, r1
  FFF261E2  210D              bne.b   loc_FFF261EF  ; XREF OUT: 0xFFF261EF:loc_FFF261EF
  FFF261E4  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF261EA  F457              btst    #7, [r5].b
  FFF261EC  13                beq.s   loc_FFF261EF  ; XREF OUT: 0xFFF261EF:loc_FFF261EF
  FFF261ED  6641              mov.l   #4, r1
loc_FFF261EF:
  ; XREF IN: 0xFFF261E2(Code_Near_Jump), 0xFFF261EC(Code_Near_Jump)
  FFF261EF  FBB227B20000      mov.l   #byte_B227, r11  ; XREF OUT: 0x0000B227:byte_B227
  FFF261F5  C3B1              mov.b   r1, [r11]
  FFF261F7  FB1229B20000      mov.l   #byte_B229, r1  ; XREF OUT: 0x0000B229:byte_B229
  FFF261FD  754210            mov.l   #10h, r2
  FFF26200  05657502          bsr.a   sub_FFF4D765  ; XREF OUT: 0xFFF4D765:sub_FFF4D765
  FFF26204  FB1239B20000      mov.l   #byte_B239, r1  ; XREF OUT: 0x0000B239:byte_B239
  FFF2620A  6682              mov.l   #8, r2
  FFF2620C  05207502          bsr.a   sub_FFF4D72C  ; XREF OUT: 0xFFF4D72C:sub_FFF4D72C
  FFF26210  FB1229B20000      mov.l   #byte_B229, r1  ; XREF OUT: 0x0000B229:byte_B229
  FFF26216  754210            mov.l   #10h, r2
  FFF26219  3937FF            bsr.w   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF2621C  6101              cmp     #0, r1
  FFF2621E  13                beq.s   loc_FFF26221  ; XREF OUT: 0xFFF26221:loc_FFF26221
  FFF2621F  6616              mov.l   #1, r6
loc_FFF26221:
  ; XREF IN: 0xFFF2621E(Code_Near_Jump)
  FFF26221  C7B601            mov.b   r6, 1[r11]
  FFF26224  3948FF            bsr.w   sub_FFF2616C  ; XREF OUT: 0xFFF2616C:sub_FFF2616C
  FFF26227  EF17              mov.l   r1, r7
  FFF26229  FB1253B20000      mov.l   #byte_B253, r1  ; XREF OUT: 0x0000B253:byte_B253
  FFF2622F  6682              mov.l   #8, r2
  FFF26231  6606              mov.l   #0, r6
  FFF26233  05CB7502          bsr.a   sub_FFF4D7FE  ; XREF OUT: 0xFFF4D7FE:sub_FFF4D7FE
  FFF26237  6040              sub     #4, sp
  FFF26239  FB524C080000      mov.l   #byte_84C, r5  ; XREF OUT: 0x0000084C:byte_84C
  FFF2623F  FBA25BB20000      mov.l   #byte_B25B, r10  ; XREF OUT: 0x0000B25B:byte_B25B
  FFF26245  EC52              mov.l   [r5], r2
  FFF26247  F80401            mov.b   #1, 4+var_4[sp]
  FFF2624A  EFA1              mov.l   r10, r1
  FFF2624C  6614              mov.l   #1, r4
  FFF2624E  EF63              mov.l   r6, r3
  FFF26250  394EEE            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF26253  6240              add     #4, sp
  FFF26255  EFA1              mov.l   r10, r1
  FFF26257  6694              mov.l   #9, r4
  FFF26259  75432E            mov.l   #2Eh, r3 ; '.'
  FFF2625C  66A2              mov.l   #0Ah, r2
  FFF2625E  39F51D            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF26261  EFA1              mov.l   r10, r1
  FFF26263  6644              mov.l   #4, r4
  FFF26265  754320            mov.l   #20h, r3 ; ' '
  FFF26268  66A2              mov.l   #0Ah, r2
  FFF2626A  39E91D            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2626D  FB1243B20000      mov.l   #byte_B243, r1  ; XREF OUT: 0x0000B243:byte_B243
  FFF26273  6117              cmp     #1, r7
  FFF26275  2115              bne.b   loc_FFF2628A  ; XREF OUT: 0xFFF2628A:loc_FFF2628A
  FFF26277  754310            mov.l   #10h, r3
  FFF2627A  754220            mov.l   #20h, r2 ; ' '
  FFF2627D  7F88              sstr.b
  FFF2627F  FB1243B20000      mov.l   #byte_B243, r1  ; XREF OUT: 0x0000B243:byte_B243
  FFF26285  3911FF            bsr.w   sub_FFF26196  ; XREF OUT: 0xFFF26196:sub_FFF26196
  FFF26288  2E2B              bra.b   loc_FFF262B3  ; XREF OUT: 0xFFF262B3:loc_FFF262B3
loc_FFF2628A:
  ; XREF IN: 0xFFF26275(Code_Near_Jump)
  FFF2628A  754210            mov.l   #10h, r2
  FFF2628D  05777502          bsr.a   sub_FFF4D804  ; XREF OUT: 0xFFF4D804:sub_FFF4D804
  FFF26291  FB1243B20000      mov.l   #byte_B243, r1  ; XREF OUT: 0x0000B243:byte_B243
  FFF26297  754210            mov.l   #10h, r2
  FFF2629A  39B6FE            bsr.w   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF2629D  6101              cmp     #0, r1
  FFF2629F  2014              beq.b   loc_FFF262B3  ; XREF OUT: 0xFFF262B3:loc_FFF262B3
  FFF262A1  FB1253B20000      mov.l   #byte_B253, r1  ; XREF OUT: 0x0000B253:byte_B253
  FFF262A7  6682              mov.l   #8, r2
  FFF262A9  39A7FE            bsr.w   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF262AC  6616              mov.l   #1, r6
  FFF262AE  6101              cmp     #0, r1
  FFF262B0  13                beq.s   loc_FFF262B3  ; XREF OUT: 0xFFF262B3:loc_FFF262B3
  FFF262B1  6626              mov.l   #2, r6
loc_FFF262B3:
  ; XREF IN: 0xFFF26288(Code_Near_Jump), 0xFFF2629F(Code_Near_Jump), 0xFFF262B0(Code_Near_Jump)
  FFF262B3  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF262B9  5E516504          movu.w  8CAh[r5], r1
  FFF262BD  C7B61B            mov.b   r6, 1Bh[r11]
  FFF262C0  05C22903          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF262C4  6101              cmp     #0, r1
  FFF262C6  1D                bne.s   loc_FFF262CB  ; XREF OUT: 0xFFF262CB:loc_FFF262CB
  FFF262C7  F9B43E01          mov.b   #1, 3Eh[r11]
loc_FFF262CB:
  ; XREF IN: 0xFFF262C6(Code_Near_Jump)
  FFF262CB  055C6802          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF262CF  FB92F0B10000      mov.l   #byte_B1F0, r9  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF262D5  6111              cmp     #1, r1
  FFF262D7  2118              bne.b   loc_FFF262EF  ; XREF OUT: 0xFFF262EF:loc_FFF262EF
  FFF262D9  F19F36            bclr    #7, 36h[r9].b
  FFF262DC  05E37402          bsr.a   sub_FFF4D7BF  ; XREF OUT: 0xFFF4D7BF:sub_FFF4D7BF
  FFF262E0  711701            add     #1, r1, r7
  FFF262E3  05FC7402          bsr.a   sub_FFF4D7DF  ; XREF OUT: 0xFFF4D7DF:sub_FFF4D7DF
  FFF262E7  EF18              mov.l   r1, r8
  FFF262E9  05C67402          bsr.a   sub_FFF4D7AF  ; XREF OUT: 0xFFF4D7AF:sub_FFF4D7AF
  FFF262ED  2E16              bra.b   loc_FFF26303  ; XREF OUT: 0xFFF26303:loc_FFF26303
loc_FFF262EF:
  ; XREF IN: 0xFFF262D7(Code_Near_Jump)
  FFF262EF  F19736            bset    #7, 36h[r9].b
  FFF262F2  05307502          bsr.a   sub_FFF4D822  ; XREF OUT: 0xFFF4D822:sub_FFF4D822
  FFF262F6  711701            add     #1, r1, r7
  FFF262F9  052D7502          bsr.a   sub_FFF4D826  ; XREF OUT: 0xFFF4D826:sub_FFF4D826
  FFF262FD  EF18              mov.l   r1, r8
  FFF262FF  05137502          bsr.a   sub_FFF4D812  ; XREF OUT: 0xFFF4D812:sub_FFF4D812
loc_FFF26303:
  ; XREF IN: 0xFFF262ED(Code_Near_Jump)
  FFF26303  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF26309  711601            add     #1, r1, r6
  FFF2630C  F456              btst    #6, [r5].b
  FFF2630E  200E              beq.b   loc_FFF2631C  ; XREF OUT: 0xFFF2631C:loc_FFF2631C
  FFF26310  599436            movu.b  36h[r9], r4
  FFF26313  76249F00          and     #9Fh, r4
  FFF26317  7854              bset    #5, r4
  FFF26319  C79436            mov.b   r4, 36h[r9]
loc_FFF2631C:
  ; XREF IN: 0xFFF2630E(Code_Near_Jump)
  FFF2631C  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF26322  F55732            btst    #7, 32h[r5].b
  FFF26325  2032              beq.b   loc_FFF26357  ; XREF OUT: 0xFFF26357:loc_FFF26357
  FFF26327  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF2632D  F457              btst    #7, [r5].b
  FFF2632F  2010              beq.b   loc_FFF2633F  ; XREF OUT: 0xFFF2633F:loc_FFF2633F
  FFF26331  599436            movu.b  36h[r9], r4
  FFF26334  76249F00          and     #9Fh, r4
  FFF26338  7854              bset    #5, r4
  FFF2633A  C79436            mov.b   r4, 36h[r9]
  FFF2633D  2E2E              bra.b   loc_FFF2636B  ; XREF OUT: 0xFFF2636B:loc_FFF2636B
loc_FFF2633F:
  ; XREF IN: 0xFFF2632F(Code_Near_Jump)
  FFF2633F  599536            movu.b  36h[r9], r5
  FFF26342  F9A4030A          mov.b   #0Ah, 3[r10]
  FFF26346  76259F00          and     #9Fh, r5
  FFF2634A  C79536            mov.b   r5, 36h[r9]
  FFF2634D  F9A4070A          mov.b   #0Ah, 7[r10]
  FFF26351  F9B41A01          mov.b   #1, 1Ah[r11]
  FFF26355  2E1A              bra.b   loc_FFF2636F  ; XREF OUT: 0xFFF2636F:loc_FFF2636F
loc_FFF26357:
  ; XREF IN: 0xFFF26325(Code_Near_Jump)
  FFF26357  05367302          bsr.a   sub_FFF4D68D  ; XREF OUT: 0xFFF4D68D:sub_FFF4D68D
  FFF2635B  599536            movu.b  36h[r9], r5
  FFF2635E  6431              and     #3, r1
  FFF26360  76259F00          and     #9Fh, r5
  FFF26364  6C51              shll    #5, r1
  FFF26366  5715              or      r1, r5
  FFF26368  C79536            mov.b   r5, 36h[r9]
loc_FFF2636B:
  ; XREF IN: 0xFFF2633D(Code_Near_Jump)
  FFF2636B  F9B41A01          mov.b   #1, 1Ah[r11]
loc_FFF2636F:
  ; XREF IN: 0xFFF26355(Code_Near_Jump)
  FFF2636F  052E7302          bsr.a   sub_FFF4D69D  ; XREF OUT: 0xFFF4D69D:sub_FFF4D69D
  FFF26373  EF1A              mov.l   r1, r10
  FFF26375  6111              cmp     #1, r1
  FFF26377  3BC500            bne.w   loc_FFF2643C  ; XREF OUT: 0xFFF2643C:loc_FFF2643C
  FFF2637A  5F77              movu.w  r7, r7
  FFF2637C  EF75              mov.l   r7, r5
  FFF2637E  FD7885E803        div     #3E8h, r5
  FFF26383  7615E803          mul     #3E8h, r5
  FFF26387  FF0457            sub     r5, r7, r4
  FFF2638A  FD748464          div     #64h, r4 ; 'd'
  FFF2638E  754F30            mov.l   #30h, r15 ; '0'
  FFF26391  FF224F            add     r4, r15, r2
  FFF26394  EF74              mov.l   r7, r4
  FFF26396  FD748464          div     #64h, r4 ; 'd'
  FFF2639A  751464            mul     #64h, r4 ; 'd'
  FFF2639D  FF0547            sub     r4, r7, r5
  FFF263A0  66A6              mov.l   #0Ah, r6
  FFF263A2  FC2365            div     r6, r5
  FFF263A5  FB1266B20000      mov.l   #byte_B266, r1  ; XREF OUT: 0x0000B266:byte_B266
  FFF263AB  4BF5              add     r15, r5
  FFF263AD  C312              mov.b   r2, [r1]
  FFF263AF  801D              mov.b   r5, 1[r1]
  FFF263B1  EF75              mov.l   r7, r5
  FFF263B3  FC2365            div     r6, r5
  FFF263B6  4F65              mul     r6, r5
  FFF263B8  4357              sub     r5, r7
  FFF263BA  4BF7              add     r15, r7
  FFF263BC  5B22              movu.b  r2, r2
  FFF263BE  8097              mov.b   r7, 2[r1]
  FFF263C0  47F2              cmp     r15, r2
  FFF263C2  210C              bne.b   loc_FFF263CE  ; XREF OUT: 0xFFF263CE:loc_FFF263CE
  FFF263C4  F81420            mov.b   #20h, [r1] ; ' '
  FFF263C7  451F01            cmp     1[r1], r15
  FFF263CA  1C                bne.s   loc_FFF263CE  ; XREF OUT: 0xFFF263CE:loc_FFF263CE
  FFF263CB  3C1120            mov.b   #20h, 1[r1] ; ' '
loc_FFF263CE:
  ; XREF IN: 0xFFF263C2(Code_Near_Jump), 0xFFF263CA(Code_Near_Jump)
  FFF263CE  66F4              mov.l   #0Fh, r4
  FFF263D0  754330            mov.l   #30h, r3 ; '0'
  FFF263D3  6632              mov.l   #3, r2
  FFF263D5  397E1C            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF263D8  EF85              mov.l   r8, r5
  FFF263DA  FD7885E803        div     #3E8h, r5
  FFF263DF  7615E803          mul     #3E8h, r5
  FFF263E3  FF0358            sub     r5, r8, r3
  FFF263E6  EF85              mov.l   r8, r5
  FFF263E8  FD748564          div     #64h, r5 ; 'd'
  FFF263EC  FD748364          div     #64h, r3 ; 'd'
  FFF263F0  754F30            mov.l   #30h, r15 ; '0'
  FFF263F3  751564            mul     #64h, r5 ; 'd'
  FFF263F6  FF223F            add     r3, r15, r2
  FFF263F9  FF0358            sub     r5, r8, r3
  FFF263FC  EF85              mov.l   r8, r5
  FFF263FE  FC2365            div     r6, r5
  FFF26401  FC2363            div     r6, r3
  FFF26404  4F65              mul     r6, r5
  FFF26406  FB1269B20000      mov.l   #byte_B269, r1  ; XREF OUT: 0x0000B269:byte_B269
  FFF2640C  4358              sub     r5, r8
  FFF2640E  C312              mov.b   r2, [r1]
  FFF26410  4BF3              add     r15, r3
  FFF26412  4BF8              add     r15, r8
  FFF26414  5B22              movu.b  r2, r2
  FFF26416  801B              mov.b   r3, 1[r1]
  FFF26418  C71802            mov.b   r8, 2[r1]
  FFF2641B  47F2              cmp     r15, r2
  FFF2641D  2116              bne.b   loc_FFF26433  ; XREF OUT: 0xFFF26433:loc_FFF26433
  FFF2641F  B01D              movu.b  1[r1], r5
  FFF26421  C315              mov.b   r5, [r1]
  FFF26423  C5110201          mov.b   2[r1], 1[r1]
  FFF26427  3C1220            mov.b   #20h, 2[r1] ; ' '
  FFF2642A  47F5              cmp     r15, r5
  FFF2642C  1F                bne.s   loc_FFF26433  ; XREF OUT: 0xFFF26433:loc_FFF26433
  FFF2642D  C11101            mov.b   1[r1], [r1]
  FFF26430  3C1120            mov.b   #20h, 1[r1] ; ' '
loc_FFF26433:
  ; XREF IN: 0xFFF2641D(Code_Near_Jump), 0xFFF2642C(Code_Near_Jump)
  FFF26433  66F4              mov.l   #0Fh, r4
  FFF26435  754330            mov.l   #30h, r3 ; '0'
  FFF26438  6632              mov.l   #3, r2
  FFF2643A  2E4D              bra.b   loc_FFF26487  ; XREF OUT: 0xFFF26487:loc_FFF26487
loc_FFF2643C:
  ; XREF IN: 0xFFF26377(Code_Near_Jump)
  FFF2643C  6121              cmp     #2, r1
  FFF2643E  214C              bne.b   loc_FFF2648A  ; XREF OUT: 0xFFF2648A:loc_FFF2648A
  FFF26440  FB1266B20000      mov.l   #byte_B266, r1  ; XREF OUT: 0x0000B266:byte_B266
  FFF26446  FB2239E8F9FF      mov.l   #aGroup_0, r2; "GROUP   "  ; XREF OUT: 0xFFF9E839:aGroup_0
  FFF2644C  6683              mov.l   #8, r3
  FFF2644E  7F8F              smovf
  FFF26450  5B64              movu.b  r6, r4
  FFF26452  EF43              mov.l   r4, r3
  FFF26454  EF45              mov.l   r4, r5
  FFF26456  FD748464          div     #64h, r4 ; 'd'
  FFF2645A  751464            mul     #64h, r4 ; 'd'
  FFF2645D  4345              sub     r4, r5
  FFF2645F  66A6              mov.l   #0Ah, r6
  FFF26461  FC2365            div     r6, r5
  FFF26464  FB1266B20000      mov.l   #byte_B266, r1  ; XREF OUT: 0x0000B266:byte_B266
  FFF2646A  715530            add     #30h, r5, r5 ; '0'
  FFF2646D  3C1517            mov.b   #17h, 5[r1]
  FFF26470  8195              mov.b   r5, 6[r1]
  FFF26472  EF35              mov.l   r3, r5
  FFF26474  FC2365            div     r6, r5
  FFF26477  4F65              mul     r6, r5
  FFF26479  4353              sub     r5, r3
  FFF2647B  713330            add     #30h, r3, r3 ; '0'
  FFF2647E  819B              mov.b   r3, 7[r1]
  FFF26480  66F4              mov.l   #0Fh, r4
  FFF26482  754330            mov.l   #30h, r3 ; '0'
  FFF26485  6682              mov.l   #8, r2
loc_FFF26487:
  ; XREF IN: 0xFFF2643A(Code_Near_Jump)
  FFF26487  39CC1B            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
loc_FFF2648A:
  ; XREF IN: 0xFFF2643E(Code_Near_Jump)
  FFF2648A  599436            movu.b  36h[r9], r4
  FFF2648D  643A              and     #3, r10
  FFF2648F  7624E700          and     #0E7h, r4
  FFF26493  6C3A              shll    #3, r10
  FFF26495  57A4              or      r10, r4
  FFF26497  C79436            mov.b   r4, 36h[r9]
  FFF2649A  3F6B06            rtsd    #18h, r6-r11
