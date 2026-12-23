; ============================================================================
; Function: sub_FFF15E38
; Address:  0xFFF15E38 - 0xFFF15F59 (size=289 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23D34 (sub_FFF23CCC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF16635 (sub_FFF16635) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
; ============================================================================

sub_FFF15E38:
  ; XREF IN: 0xFFF23D34(Code_Near_Call)
  FFF15E38  6E6C              pushm   r6-r12
  FFF15E3A  660A              mov.l   #0, r10
  FFF15E3C  662B              mov.l   #2, r11
  FFF15E3E  EFA9              mov.l   r10, r9
  FFF15E40  EF18              mov.l   r1, r8
  FFF15E42  7C71              btst    #7, r1
  FFF15E44  200F              beq.b   loc_FFF15E53  ; XREF OUT: 0xFFF15E53:loc_FFF15E53
  FFF15E46  39EF07            bsr.w   sub_FFF16635  ; XREF OUT: 0xFFF16635:sub_FFF16635
  FFF15E49  6619              mov.l   #1, r9
  FFF15E4B  6101              cmp     #0, r1
  FFF15E4D  1C                bne.s   loc_FFF15E51  ; XREF OUT: 0xFFF15E51:loc_FFF15E51
  FFF15E4E  6608              mov.l   #0, r8
  FFF15E50  0B                bra.s   loc_FFF15E53  ; XREF OUT: 0xFFF15E53:loc_FFF15E53
loc_FFF15E51:
  ; XREF IN: 0xFFF15E4D(Code_Near_Jump)
  FFF15E51  7A78              bclr    #7, r8
loc_FFF15E53:
  ; XREF IN: 0xFFF15E44(Code_Near_Jump), 0xFFF15E50(Code_Near_Jump)
  FFF15E53  FBF240050000      mov.l   #byte_540, r15  ; XREF OUT: 0x00000540:byte_540
  FFF15E59  58F2              movu.b  [r15], r2
  FFF15E5B  5B88              movu.b  r8, r8
  FFF15E5D  755212            cmp     #12h, r2
  FFF15E60  15                beq.s   loc_FFF15E65  ; XREF OUT: 0xFFF15E65:loc_FFF15E65
  FFF15E61  6112              cmp     #1, r2
  FFF15E63  2116              bne.b   loc_FFF15E79  ; XREF OUT: 0xFFF15E79:loc_FFF15E79
loc_FFF15E65:
  ; XREF IN: 0xFFF15E60(Code_Near_Jump)
  FFF15E65  FBC2E0050000      mov.l   #byte_5E0, r12  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15E6B  59C404            movu.b  4[r12], r4
  FFF15E6E  714501            add     #1, r4, r5
  FFF15E71  4758              cmp     r5, r8
  FFF15E73  2916              blt.b   loc_FFF15E89  ; XREF OUT: 0xFFF15E89:loc_FFF15E89
  FFF15E75  EF48              mov.l   r4, r8
  FFF15E77  2E12              bra.b   loc_FFF15E89  ; XREF OUT: 0xFFF15E89:loc_FFF15E89
loc_FFF15E79:
  ; XREF IN: 0xFFF15E63(Code_Near_Jump)
  FFF15E79  FBC2E0050000      mov.l   #byte_5E0, r12  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15E7F  59C404            movu.b  4[r12], r4
  FFF15E82  4748              cmp     r4, r8
  FFF15E84  2905              blt.b   loc_FFF15E89  ; XREF OUT: 0xFFF15E89:loc_FFF15E89
  FFF15E86  7148FF            add     #-1, r4, r8
loc_FFF15E89:
  ; XREF IN: 0xFFF15E73(Code_Near_Jump), 0xFFF15E77(Code_Near_Jump), 0xFFF15E84(Code_Near_Jump)
  FFF15E89  ECC7              mov.l   [r12], r7
  FFF15E8B  EF46              mov.l   r4, r6
  FFF15E8D  755212            cmp     #12h, r2
  FFF15E90  2114              bne.b   loc_FFF15EA4  ; XREF OUT: 0xFFF15EA4:loc_FFF15EA4
  FFF15E92  5B88              movu.b  r8, r8
  FFF15E94  6686              mov.l   #8, r6
  FFF15E96  6188              cmp     #8, r8
  FFF15E98  2541              bleu.b  loc_FFF15ED9  ; XREF OUT: 0xFFF15ED9:loc_FFF15ED9
  FFF15E9A  6287              add     #8, r7
  FFF15E9C  6646              mov.l   #4, r6
  FFF15E9E  6018              sub     #1, r8
  FFF15EA0  661A              mov.l   #1, r10
  FFF15EA2  2E37              bra.b   loc_FFF15ED9  ; XREF OUT: 0xFFF15ED9:loc_FFF15ED9
loc_FFF15EA4:
  ; XREF IN: 0xFFF15E90(Code_Near_Jump)
  FFF15EA4  6172              cmp     #7, r2
  FFF15EA6  210D              bne.b   loc_FFF15EB3  ; XREF OUT: 0xFFF15EB3:loc_FFF15EB3
  FFF15EA8  5B88              movu.b  r8, r8
  FFF15EAA  6178              cmp     #7, r8
  FFF15EAC  1B                bne.s   loc_FFF15EAF  ; XREF OUT: 0xFFF15EAF:loc_FFF15EAF
  FFF15EAD  6018              sub     #1, r8
loc_FFF15EAF:
  ; XREF IN: 0xFFF15EAC(Code_Near_Jump)
  FFF15EAF  6016              sub     #1, r6
  FFF15EB1  2E28              bra.b   loc_FFF15ED9  ; XREF OUT: 0xFFF15ED9:loc_FFF15ED9
loc_FFF15EB3:
  ; XREF IN: 0xFFF15EA6(Code_Near_Jump)
  FFF15EB3  6112              cmp     #1, r2
  FFF15EB5  2124              bne.b   loc_FFF15ED9  ; XREF OUT: 0xFFF15ED9:loc_FFF15ED9
  FFF15EB7  FB22A7C30000      mov.l   #byte_C3A7, r2  ; XREF OUT: 0x0000C3A7:byte_C3A7
  FFF15EBD  5823              movu.b  [r2], r3
  FFF15EBF  75452B            mov.l   #2Bh, r5 ; '+'
  FFF15EC2  5B88              movu.b  r8, r8
  FFF15EC4  6103              cmp     #0, r3
  FFF15EC6  14                beq.s   loc_FFF15ECA  ; XREF OUT: 0xFFF15ECA:loc_FFF15ECA
  FFF15EC7  754524            mov.l   #24h, r5 ; '$'
loc_FFF15ECA:
  ; XREF IN: 0xFFF15EC6(Code_Near_Jump)
  FFF15ECA  B0A3              movu.b  2[r2], r3
  FFF15ECC  6103              cmp     #0, r3
  FFF15ECE  13                beq.s   loc_FFF15ED1  ; XREF OUT: 0xFFF15ED1:loc_FFF15ED1
  FFF15ECF  6085              sub     #8, r5
loc_FFF15ED1:
  ; XREF IN: 0xFFF15ECE(Code_Near_Jump)
  FFF15ED1  5B55              movu.b  r5, r5
  FFF15ED3  4758              cmp     r5, r8
  FFF15ED5  2904              blt.b   loc_FFF15ED9  ; XREF OUT: 0xFFF15ED9:loc_FFF15ED9
  FFF15ED7  6018              sub     #1, r8
loc_FFF15ED9:
  ; XREF IN: 0xFFF15E98(Code_Near_Jump), 0xFFF15EA2(Code_Near_Jump), 0xFFF15EB1(Code_Near_Jump), 0xFFF15EB5(Code_Near_Jump), 0xFFF15ED5(Code_Near_Jump)
  FFF15ED9  6109              cmp     #0, r9
  FFF15EDB  2128              bne.b   loc_FFF15F03  ; XREF OUT: 0xFFF15F03:loc_FFF15F03
  FFF15EDD  05445F01          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF15EE1  EF13              mov.l   r1, r3
  FFF15EE3  EF71              mov.l   r7, r1
  FFF15EE5  5B62              movu.b  r6, r2
  FFF15EE7  05A05400          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF15EEB  FBF240050000      mov.l   #byte_540, r15  ; XREF OUT: 0x00000540:byte_540
  FFF15EF1  58F5              movu.b  [r15], r5
  FFF15EF3  755512            cmp     #12h, r5
  FFF15EF6  1E                bne.s   loc_FFF15EFC  ; XREF OUT: 0xFFF15EFC:loc_FFF15EFC
  FFF15EF7  610A              cmp     #0, r10
  FFF15EF9  13                beq.s   loc_FFF15EFC  ; XREF OUT: 0xFFF15EFC:loc_FFF15EFC
  FFF15EFA  6281              add     #8, r1
loc_FFF15EFC:
  ; XREF IN: 0xFFF15EF6(Code_Near_Jump), 0xFFF15EF9(Code_Near_Jump)
  FFF15EFC  5B88              movu.b  r8, r8
  FFF15EFE  5B11              movu.b  r1, r1
  FFF15F00  FC1718            min     r1, r8
loc_FFF15F03:
  ; XREF IN: 0xFFF15EDB(Code_Near_Jump)
  FFF15F03  ECC7              mov.l   [r12], r7
  FFF15F05  5B85              movu.b  r8, r5
  FFF15F07  FF2957            add     r5, r7, r9
  FFF15F0A  6606              mov.l   #0, r6
  FFF15F0C  7555FF            cmp     #-1, r5
  FFF15F0F  201C              beq.b   loc_FFF15F2B  ; XREF OUT: 0xFFF15F2B:loc_FFF15F2B
loc_FFF15F11:
  ; XREF IN: 0xFFF15F4E(Code_Near_Jump), 0xFFF15F52(Code_Near_Jump)
  FFF15F11  EF71              mov.l   r7, r1
  FFF15F13  05CF5400          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF15F17  4797              cmp     r9, r7
  FFF15F19  252E              bleu.b  loc_FFF15F47  ; XREF OUT: 0xFFF15F47:loc_FFF15F47
  FFF15F1B  6116              cmp     #1, r6
  FFF15F1D  1C                bne.s   loc_FFF15F21  ; XREF OUT: 0xFFF15F21:loc_FFF15F21
  FFF15F1E  6027              sub     #2, r7
  FFF15F20  0B                bra.s   loc_FFF15F23  ; XREF OUT: 0xFFF15F23:loc_FFF15F23
loc_FFF15F21:
  ; XREF IN: 0xFFF15F1D(Code_Near_Jump)
  FFF15F21  6017              sub     #1, r7
loc_FFF15F23:
  ; XREF IN: 0xFFF15F20(Code_Near_Jump)
  FFF15F23  0680C7            sub     [r12].l, r7
  FFF15F26  C7C705            mov.b   r7, 5[r12]
  FFF15F29  661B              mov.l   #1, r11
loc_FFF15F2B:
  ; XREF IN: 0xFFF15F0F(Code_Near_Jump)
  FFF15F2B  59C506            movu.b  6[r12], r5
  FFF15F2E  6115              cmp     #1, r5
  FFF15F30  2124              bne.b   loc_FFF15F54  ; XREF OUT: 0xFFF15F54:loc_FFF15F54
  FFF15F32  6601              mov.l   #0, r1
  FFF15F34  3953E6            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15F37  6605              mov.l   #0, r5
  FFF15F39  C7C506            mov.b   r5, 6[r12]
  FFF15F3C  C7C508            mov.b   r5, 8[r12]
  FFF15F3F  C7C516            mov.b   r5, 16h[r12]
  FFF15F42  C7C515            mov.b   r5, 15h[r12]
  FFF15F45  2E0F              bra.b   loc_FFF15F54  ; XREF OUT: 0xFFF15F54:loc_FFF15F54
loc_FFF15F47:
  ; XREF IN: 0xFFF15F19(Code_Near_Jump)
  FFF15F47  EF16              mov.l   r1, r6
  FFF15F49  6111              cmp     #1, r1
  FFF15F4B  1D                bne.s   loc_FFF15F50  ; XREF OUT: 0xFFF15F50:loc_FFF15F50
  FFF15F4C  6227              add     #2, r7
  FFF15F4E  2EC3              bra.b   loc_FFF15F11  ; XREF OUT: 0xFFF15F11:loc_FFF15F11
loc_FFF15F50:
  ; XREF IN: 0xFFF15F4B(Code_Near_Jump)
  FFF15F50  6217              add     #1, r7
  FFF15F52  2EBF              bra.b   loc_FFF15F11  ; XREF OUT: 0xFFF15F11:loc_FFF15F11
loc_FFF15F54:
  ; XREF IN: 0xFFF15F30(Code_Near_Jump), 0xFFF15F45(Code_Near_Jump)
  FFF15F54  EFB1              mov.l   r11, r1
  FFF15F56  3F6C07            rtsd    #1Ch, r6-r12
