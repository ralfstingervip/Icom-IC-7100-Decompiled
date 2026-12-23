; ============================================================================
; Function: sub_FFF5934D
; Address:  0xFFF5934D - 0xFFF5945E (size=273 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF58C1B (sub_FFF58AF2) [Code_Near_Call]
;   <- 0xFFF59851 (sub_FFF59803) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF50928 (sub_FFF50928) [Code_Near_Call]
;   -> 0xFFF5C73E (sub_FFF5C73E) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD75: '        '
; ============================================================================

sub_FFF5934D:
  ; XREF IN: 0xFFF58C1B(Code_Near_Call), 0xFFF59851(Code_Near_Call)
  FFF5934D  6E6C              pushm   r6-r12
  FFF5934F  6080              sub     #8, sp
  FFF59351  711C22            add     #22h, r1, r12 ; '"'
  FFF59354  EF2B              mov.l   r2, r11
  FFF59356  EF18              mov.l   r1, r8
  FFF59358  5F3A              movu.w  r3, r10
  FFF5935A  FB2275CDF9FF      mov.l   #asc_FFF9CD75, r2; "        "  ; XREF OUT: 0xFFF9CD75:asc_FFF9CD75
  FFF59360  EFC1              mov.l   r12, r1
  FFF59362  6683              mov.l   #8, r3
  FFF59364  6606              mov.l   #0, r6
  FFF59366  05952202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5936A  EF67              mov.l   r6, r7
  FFF5936C  EF69              mov.l   r6, r9
  FFF5936E  6101              cmp     #0, r1
  FFF59370  1B                bne.s   loc_FFF59373  ; XREF OUT: 0xFFF59373:loc_FFF59373
  FFF59371  6619              mov.l   #1, r9
loc_FFF59373:
  ; XREF IN: 0xFFF59370(Code_Near_Jump)
  FFF59373  FB1212630000      mov.l   #byte_6312, r1  ; XREF OUT: 0x00006312:byte_6312
  FFF59379  6603              mov.l   #0, r3
  FFF5937B  EFA2              mov.l   r10, r2
  FFF5937D  052317FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF59381  EC81              mov.l   [r8], r1
  FFF59383  05A575FF          bsr.a   sub_FFF50928  ; XREF OUT: 0xFFF50928:sub_FFF50928
  FFF59387  6101              cmp     #0, r1
  FFF59389  211B              bne.b   loc_FFF593A4  ; XREF OUT: 0xFFF593A4:loc_FFF593A4
  FFF5938B  598508            movu.b  8[r8], r5
  FFF5938E  6865              shlr    #6, r5
  FFF59390  5B55              movu.b  r5, r5
  FFF59392  6105              cmp     #0, r5
  FFF59394  1C                bne.s   loc_FFF59398  ; XREF OUT: 0xFFF59398:loc_FFF59398
  FFF59395  6109              cmp     #0, r9
  FFF59397  11                beq.s   loc_FFF593A0  ; XREF OUT: 0xFFF593A0:loc_FFF593A0
loc_FFF59398:
  ; XREF IN: 0xFFF59394(Code_Near_Jump)
  FFF59398  6617              mov.l   #1, r7
  FFF5939A  6109              cmp     #0, r9
  FFF5939C  1C                bne.s   loc_FFF593A0  ; XREF OUT: 0xFFF593A0:loc_FFF593A0
  FFF5939D  6615              mov.l   #1, r5
  FFF5939F  0B                bra.s   loc_FFF593A2  ; XREF OUT: 0xFFF593A2:loc_FFF593A2
loc_FFF593A0:
  ; XREF IN: 0xFFF59397(Code_Near_Jump), 0xFFF5939C(Code_Near_Jump)
  FFF593A0  6605              mov.l   #0, r5
loc_FFF593A2:
  ; XREF IN: 0xFFF5939F(Code_Near_Jump)
  FFF593A2  EF56              mov.l   r5, r6
loc_FFF593A4:
  ; XREF IN: 0xFFF59389(Code_Near_Jump)
  FFF593A4  EF82              mov.l   r8, r2
  FFF593A6  EFA1              mov.l   r10, r1
  FFF593A8  5B63              movu.b  r6, r3
  FFF593AA  05943300          bsr.a   sub_FFF5C73E  ; XREF OUT: 0xFFF5C73E:sub_FFF5C73E
  FFF593AE  EF73              mov.l   r7, r3
  FFF593B0  FB1283630000      mov.l   #byte_6383, r1  ; XREF OUT: 0x00006383:byte_6383
  FFF593B6  EFA2              mov.l   r10, r2
  FFF593B8  05E816FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF593BC  71853D            add     #3Dh, r8, r5 ; '='
  FFF593BF  5C54              movu.w  [r5], r4
  FFF593C1  6607              mov.l   #0, r7
  FFF593C3  76048403          cmp     #384h, r4
  FFF593C7  2233              bgeu.b  loc_FFF593FA  ; XREF OUT: 0xFFF593FA:loc_FFF593FA
  FFF593C9  59B507            movu.b  7[r11], r5
  FFF593CC  755547            cmp     #47h, r5 ; 'G'
  FFF593CF  1E                bne.s   loc_FFF593D5  ; XREF OUT: 0xFFF593D5:loc_FFF593D5
  FFF593D0  6109              cmp     #0, r9
  FFF593D2  1B                bne.s   loc_FFF593D5  ; XREF OUT: 0xFFF593D5:loc_FFF593D5
  FFF593D3  6617              mov.l   #1, r7
loc_FFF593D5:
  ; XREF IN: 0xFFF593CF(Code_Near_Jump), 0xFFF593D2(Code_Near_Jump)
  FFF593D5  EF01              mov.l   sp, r1
  FFF593D7  EFB2              mov.l   r11, r2
  FFF593D9  0531E7FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF593DD  6673              mov.l   #7, r3
  FFF593DF  EF04              mov.l   sp, r4
  FFF593E1  6606              mov.l   #0, r6
loc_FFF593E3:
  ; XREF IN: 0xFFF593EA(Code_Near_Jump)
  FFF593E3  FD3845            movu.b  [r4+], r5
  FFF593E6  4B56              add     r5, r6
  FFF593E8  6013              sub     #1, r3
  FFF593EA  21F9              bne.b   loc_FFF593E3  ; XREF OUT: 0xFFF593E3:loc_FFF593E3
  FFF593EC  71853D            add     #3Dh, r8, r5 ; '='
  FFF593EF  5C54              movu.w  [r5], r4
  FFF593F1  FB3247650000      mov.l   #byte_6547, r3  ; XREF OUT: 0x00006547:byte_6547
  FFF593F7  FE0436            mov.b   r6, [r4, r3]
loc_FFF593FA:
  ; XREF IN: 0xFFF593C7(Code_Near_Jump)
  FFF593FA  FB12F4630000      mov.l   #byte_63F4, r1  ; XREF OUT: 0x000063F4:byte_63F4
  FFF59400  EFA2              mov.l   r10, r2
  FFF59402  EF73              mov.l   r7, r3
  FFF59404  EF76              mov.l   r7, r6
  FFF59406  059A16FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5940A  6107              cmp     #0, r7
  FFF5940C  2011              beq.b   loc_FFF5941D  ; XREF OUT: 0xFFF5941D:loc_FFF5941D
  FFF5940E  EFC1              mov.l   r12, r1
  FFF59410  6673              mov.l   #7, r3
  FFF59412  EFB2              mov.l   r11, r2
  FFF59414  05E72102          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59418  6101              cmp     #0, r1
  FFF5941A  13                beq.s   loc_FFF5941D  ; XREF OUT: 0xFFF5941D:loc_FFF5941D
  FFF5941B  6606              mov.l   #0, r6
loc_FFF5941D:
  ; XREF IN: 0xFFF5940C(Code_Near_Jump), 0xFFF5941A(Code_Near_Jump)
  FFF5941D  FB1265640000      mov.l   #byte_6465, r1  ; XREF OUT: 0x00006465:byte_6465
  FFF59423  EFA2              mov.l   r10, r2
  FFF59425  EF63              mov.l   r6, r3
  FFF59427  057916FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5942B  71853D            add     #3Dh, r8, r5 ; '='
  FFF5942E  5C54              movu.w  [r5], r4
  FFF59430  FB526E430000      mov.l   #byte_436E, r5  ; XREF OUT: 0x0000436E:byte_436E
  FFF59436  FE1A54            mov.w   r4, [r10, r5]
  FFF59439  EFA5              mov.l   r10, r5
  FFF5943B  FB62764A0000      mov.l   #byte_4A76, r6  ; XREF OUT: 0x00004A76:byte_4A76
  FFF59441  6375              mul     #7, r5
  FFF59443  4B56              add     r5, r6
  FFF59445  EFC2              mov.l   r12, r2
  FFF59447  EF61              mov.l   r6, r1
  FFF59449  05C1E6FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF5944D  6109              cmp     #0, r9
  FFF5944F  200C              beq.b   loc_FFF5945B  ; XREF OUT: 0xFFF5945B:loc_FFF5945B
  FFF59451  F8642A            mov.b   #2Ah, [r6] ; '*'
  FFF59454  6216              add     #1, r6
  FFF59456  E086              mov.l   [r8], [r6]
  FFF59458  3F6C09            rtsd    #24h, r6-r12 ; '$'
loc_FFF5945B:
  ; XREF IN: 0xFFF5944F(Code_Near_Jump)
  FFF5945B  3F6C09            rtsd    #24h, r6-r12
