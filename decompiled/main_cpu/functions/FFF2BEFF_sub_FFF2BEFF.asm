; ============================================================================
; Function: sub_FFF2BEFF
; Address:  0xFFF2BEFF - 0xFFF2C025 (size=294 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0FCF2 (sub_FFF0FCB8) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF2C26A (sub_FFF2C26A) [Code_Near_Call]
;   -> 0xFFF1AE0B (sub_FFF1AE0B) [Code_Near_Call]
;   -> 0xFFF1AE3C (sub_FFF1AE3C) [Code_Near_Call]
;   -> 0xFFF3BD89 (sub_FFF3BD89) [Code_Near_Call]
;   -> 0xFFF2C1F5 (sub_FFF2C1F5) [Code_Near_Call]
;   -> 0xFFF2C9FF (sub_FFF2C9FF) [Code_Near_Call]
;   -> 0xFFF2B808 (sub_FFF2B808) [Code_Near_Call]
;   -> 0xFFF2BEC1 (sub_FFF2BEC1) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF2BEFF:
  ; XREF IN: 0xFFF0FCF2(Code_Near_Call)
  FFF2BEFF  6E6D              pushm   r6-r13
  FFF2BF01  FBD222340000      mov.l   #byte_3422, r13  ; XREF OUT: 0x00003422:byte_3422
  FFF2BF07  5CD5              movu.w  [r13], r5
  FFF2BF09  FBC220340000      mov.l   #byte_3420, r12  ; XREF OUT: 0x00003420:byte_3420
  FFF2BF0F  6A25              shar    #2, r5
  FFF2BF11  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BF17  5F5A              movu.w  r5, r10
  FFF2BF19  5CCB              movu.w  [r12], r11
  FFF2BF1B  B94D              movu.w  0Ah[r4], r5
  FFF2BF1D  5B16              movu.b  r1, r6
  FFF2BF1F  EF27              mov.l   r2, r7
  FFF2BF21  FDA2B8            shar    #2, r11, r8
  FFF2BF24  755526            cmp     #26h, r5 ; '&'
  FFF2BF27  2114              bne.b   loc_FFF2BF3B  ; XREF OUT: 0xFFF2BF3B:loc_FFF2BF3B
  FFF2BF29  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BF2F  5C35              movu.w  [r3], r5
  FFF2BF31  5B51              movu.b  r5, r1
  FFF2BF33  393703            bsr.w   sub_FFF2C26A  ; XREF OUT: 0xFFF2C26A:sub_FFF2C26A
  FFF2BF36  6101              cmp     #0, r1
  FFF2BF38  3BE400            bne.w   loc_FFF2C01C  ; XREF OUT: 0xFFF2C01C:loc_FFF2C01C
loc_FFF2BF3B:
  ; XREF IN: 0xFFF2BF27(Code_Near_Jump)
  FFF2BF3B  5F85              movu.w  r8, r5
  FFF2BF3D  EFA9              mov.l   r10, r9
  FFF2BF3F  475A              cmp     r5, r10
  FFF2BF41  2161              bne.b   loc_FFF2BFA2  ; XREF OUT: 0xFFF2BFA2:loc_FFF2BFA2
  FFF2BF43  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2BF49  B15B              movu.b  5[r5], r3
  FFF2BF4B  5B77              movu.b  r7, r7
  FFF2BF4D  7553FF            cmp     #-1, r3
  FFF2BF50  2029              beq.b   loc_FFF2BF79  ; XREF OUT: 0xFFF2BF79:loc_FFF2BF79
  FFF2BF52  EF34              mov.l   r3, r4
  FFF2BF54  FB52F455F8FF      mov.l   #unk_FFF855F4, r5  ; XREF OUT: 0xFFF855F4:unk_FFF855F4
  FFF2BF5A  63C4              mul     #0Ch, r4
  FFF2BF5C  4B45              add     r4, r5
  FFF2BF5E  F55708            btst    #7, 8[r5].b
  FFF2BF61  2018              beq.b   loc_FFF2BF79  ; XREF OUT: 0xFFF2BF79:loc_FFF2BF79
  FFF2BF63  7EA6              push.l  r6
  FFF2BF65  FBF224340000      mov.l   #byte_3424, r15  ; XREF OUT: 0x00003424:byte_3424
  FFF2BF6B  5CF3              movu.w  [r15], r3
  FFF2BF6D  5CC1              movu.w  [r12], r1
  FFF2BF6F  6602              mov.l   #0, r2
  FFF2BF71  EF74              mov.l   r7, r4
  FFF2BF73  0598EEFE          bsr.a   sub_FFF1AE0B  ; XREF OUT: 0xFFF1AE0B:sub_FFF1AE0B
  FFF2BF77  2E16              bra.b   loc_FFF2BF8D  ; XREF OUT: 0xFFF2BF8D:loc_FFF2BF8D
loc_FFF2BF79:
  ; XREF IN: 0xFFF2BF50(Code_Near_Jump), 0xFFF2BF61(Code_Near_Jump)
  FFF2BF79  7EA6              push.l  r6
  FFF2BF7B  FBF224340000      mov.l   #byte_3424, r15  ; XREF OUT: 0x00003424:byte_3424
  FFF2BF81  5CC1              movu.w  [r12], r1
  FFF2BF83  5CF3              movu.w  [r15], r3
  FFF2BF85  6602              mov.l   #0, r2
  FFF2BF87  EF74              mov.l   r7, r4
  FFF2BF89  05B3EEFE          bsr.a   sub_FFF1AE3C  ; XREF OUT: 0xFFF1AE3C:sub_FFF1AE3C
loc_FFF2BF8D:
  ; XREF IN: 0xFFF2BF77(Code_Near_Jump)
  FFF2BF8D  6240              add     #4, sp
  FFF2BF8F  FDA216            shar    #2, r1, r6
  FFF2BF92  6C26              shll    #2, r6
  FFF2BF94  D3D6              mov.w   r6, [r13]
  FFF2BF96  5F66              movu.w  r6, r6
  FFF2BF98  6A26              shar    #2, r6
  FFF2BF9A  5F69              movu.w  r6, r9
  FFF2BF9C  EF14              mov.l   r1, r4
  FFF2BF9E  D3C1              mov.w   r1, [r12]
  FFF2BFA0  2E1C              bra.b   loc_FFF2BFBC  ; XREF OUT: 0xFFF2BFBC:loc_FFF2BFBC
loc_FFF2BFA2:
  ; XREF IN: 0xFFF2BF41(Code_Near_Jump)
  FFF2BFA2  6106              cmp     #0, r6
  FFF2BFA4  15                beq.s   loc_FFF2BFA9  ; XREF OUT: 0xFFF2BFA9:loc_FFF2BFA9
  FFF2BFA5  5CD4              movu.w  [r13], r4
  FFF2BFA7  2E13              bra.b   loc_FFF2BFBA  ; XREF OUT: 0xFFF2BFBA:loc_FFF2BFBA
loc_FFF2BFA9:
  ; XREF IN: 0xFFF2BFA4(Code_Near_Jump)
  FFF2BFA9  5CD4              movu.w  [r13], r4
  FFF2BFAB  FBF224340000      mov.l   #byte_3424, r15  ; XREF OUT: 0x00003424:byte_3424
  FFF2BFB1  6234              add     #3, r4
  FFF2BFB3  5F45              movu.w  r4, r5
  FFF2BFB5  5CF4              movu.w  [r15], r4
  FFF2BFB7  FC1754            min     r5, r4
loc_FFF2BFBA:
  ; XREF IN: 0xFFF2BFA7(Code_Near_Jump)
  FFF2BFBA  D3C4              mov.w   r4, [r12]
loc_FFF2BFBC:
  ; XREF IN: 0xFFF2BFA0(Code_Near_Jump)
  FFF2BFBC  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BFC2  B959              movu.w  0Ah[r5], r1
  FFF2BFC4  755126            cmp     #26h, r1 ; '&'
  FFF2BFC7  2134              bne.b   loc_FFF2BFFB  ; XREF OUT: 0xFFF2BFFB:loc_FFF2BFFB
  FFF2BFC9  05C0FD00          bsr.a   sub_FFF3BD89  ; XREF OUT: 0xFFF3BD89:sub_FFF3BD89
  FFF2BFCD  6131              cmp     #3, r1
  FFF2BFCF  19                bne.s   loc_FFF2BFD8  ; XREF OUT: 0xFFF2BFD8:loc_FFF2BFD8
  FFF2BFD0  5CC1              movu.w  [r12], r1
  FFF2BFD2  47B1              cmp     r11, r1
  FFF2BFD4  14                beq.s   loc_FFF2BFD8  ; XREF OUT: 0xFFF2BFD8:loc_FFF2BFD8
  FFF2BFD5  392002            bsr.w   sub_FFF2C1F5  ; XREF OUT: 0xFFF2C1F5:sub_FFF2C1F5
loc_FFF2BFD8:
  ; XREF IN: 0xFFF2BFCF(Code_Near_Jump), 0xFFF2BFD4(Code_Near_Jump)
  FFF2BFD8  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BFDE  5C35              movu.w  [r3], r5
  FFF2BFE0  7555A8            cmp     #-58h, r5
  FFF2BFE3  200F              beq.b   loc_FFF2BFF2  ; XREF OUT: 0xFFF2BFF2:loc_FFF2BFF2
  FFF2BFE5  7555A9            cmp     #-57h, r5
  FFF2BFE8  12                beq.s   loc_FFF2BFF2  ; XREF OUT: 0xFFF2BFF2:loc_FFF2BFF2
  FFF2BFE9  7555AA            cmp     #-56h, r5
  FFF2BFEC  16                beq.s   loc_FFF2BFF2  ; XREF OUT: 0xFFF2BFF2:loc_FFF2BFF2
  FFF2BFED  7555AB            cmp     #-55h, r5
  FFF2BFF0  2120              bne.b   loc_FFF2C010  ; XREF OUT: 0xFFF2C010:loc_FFF2C010
loc_FFF2BFF2:
  ; XREF IN: 0xFFF2BFE3(Code_Near_Jump), 0xFFF2BFE8(Code_Near_Jump), 0xFFF2BFEC(Code_Near_Jump)
  FFF2BFF2  5CC5              movu.w  [r12], r5
  FFF2BFF4  5B51              movu.b  r5, r1
  FFF2BFF6  39090A            bsr.w   sub_FFF2C9FF  ; XREF OUT: 0xFFF2C9FF:sub_FFF2C9FF
  FFF2BFF9  2E17              bra.b   loc_FFF2C010  ; XREF OUT: 0xFFF2C010:loc_FFF2C010
loc_FFF2BFFB:
  ; XREF IN: 0xFFF2BFC7(Code_Near_Jump)
  FFF2BFFB  5F45              movu.w  r4, r5
  FFF2BFFD  47B5              cmp     r11, r5
  FFF2BFFF  2011              beq.b   loc_FFF2C010  ; XREF OUT: 0xFFF2C010:loc_FFF2C010
  FFF2C001  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2C007  B15D              movu.b  5[r5], r5
  FFF2C009  7555FF            cmp     #-1, r5
  FFF2C00C  14                beq.s   loc_FFF2C010  ; XREF OUT: 0xFFF2C010:loc_FFF2C010
  FFF2C00D  39FBF7            bsr.w   sub_FFF2B808  ; XREF OUT: 0xFFF2B808:sub_FFF2B808
loc_FFF2C010:
  ; XREF IN: 0xFFF2BFF0(Code_Near_Jump), 0xFFF2BFF9(Code_Near_Jump), 0xFFF2BFFF(Code_Near_Jump), 0xFFF2C00C(Code_Near_Jump)
  FFF2C010  47A9              cmp     r10, r9
  FFF2C012  12                beq.s   loc_FFF2C01C  ; XREF OUT: 0xFFF2C01C:loc_FFF2C01C
  FFF2C013  39AEFE            bsr.w   sub_FFF2BEC1  ; XREF OUT: 0xFFF2BEC1:sub_FFF2BEC1
  FFF2C016  6601              mov.l   #0, r1
  FFF2C018  0541C7FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF2C01C:
  ; XREF IN: 0xFFF2BF38(Code_Near_Jump), 0xFFF2C012(Code_Near_Jump)
  FFF2C01C  06C4CB            cmp     [r12].uw, r11
  FFF2C01F  FCDB11            scne.l  r1
  FFF2C022  3F6D08            rtsd    #20h, r6-r13
