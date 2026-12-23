; ============================================================================
; Function: sub_FFF78A9E
; Address:  0xFFF78A9E - 0xFFF78C7E (size=480 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5FC99 (sub_FFF5FC53) [Code_Near_Call]
;   <- 0xFFF5FD70 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FF38 (sub_FFF5FF2E) [Code_Near_Call]
;   <- 0xFFF60DD7 (sub_FFF60DCD) [Code_Near_Call]
;   <- 0xFFF7A044 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A70D (sub_FFF7A6E3) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF789CE (sub_FFF789CE) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF78326 (sub_FFF78326) [Code_Near_Call]
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF77EE7 (sub_FFF77EE7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
; ============================================================================

sub_FFF78A9E:
  ; XREF IN: 0xFFF5FC99(Code_Near_Call), 0xFFF5FD70(Code_Near_Call), 0xFFF5FF38(Code_Near_Call), 0xFFF60DD7(Code_Near_Call), 0xFFF7A044(Code_Near_Call), 0xFFF7A70D(Code_Near_Call)
  FFF78A9E  6E6D              pushm   r6-r13
  FFF78AA0  7100A0            add     #-60h, sp, sp
  FFF78AA3  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF78AA9  EC5D              mov.l   [r5], r13
  FFF78AAB  6605              mov.l   #0, r5
  FFF78AAD  EF39              mov.l   r3, r9
  FFF78AAF  EF2A              mov.l   r2, r10
  FFF78AB1  EF12              mov.l   r1, r2
  FFF78AB3  A485              mov.l   r5, 60h+var_18[sp]
  FFF78AB5  A38D              mov.l   r5, 60h+var_24[sp]
  FFF78AB7  A405              mov.l   r5, 60h+var_20[sp]
  FFF78AB9  EF01              mov.l   sp, r1
  FFF78ABB  754337            mov.l   #37h, r3 ; '7'
  FFF78ABE  EF4C              mov.l   r4, r12
  FFF78AC0  05C81A00          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF78AC4  711600            add     #0, r1, r6
  FFF78AC7  3BAB01            bne.w   loc_FFF78C72  ; XREF OUT: 0xFFF78C72:loc_FFF78C72
  FFF78ACA  EFA5              mov.l   r10, r5
  FFF78ACC  EF08              mov.l   sp, r8
  FFF78ACE  6435              and     #3, r5
  FFF78AD0  12                beq.s   loc_FFF78ADA  ; XREF OUT: 0xFFF78ADA:loc_FFF78ADA
  FFF78AD1  6115              cmp     #1, r5
  FFF78AD3  12                beq.s   loc_FFF78ADD  ; XREF OUT: 0xFFF78ADD:loc_FFF78ADD
  FFF78AD4  6125              cmp     #2, r5
  FFF78AD6  12                beq.s   loc_FFF78AE0  ; XREF OUT: 0xFFF78AE0:loc_FFF78AE0
  FFF78AD7  38A001            bra.w   loc_FFF78C77  ; XREF OUT: 0xFFF78C77:loc_FFF78C77
loc_FFF78ADA:
  ; XREF IN: 0xFFF78AD0(Code_Near_Jump)
  FFF78ADA  6647              mov.l   #4, r7
  FFF78ADC  0E                bra.s   loc_FFF78AE2  ; XREF OUT: 0xFFF78AE2:loc_FFF78AE2
loc_FFF78ADD:
  ; XREF IN: 0xFFF78AD3(Code_Near_Jump)
  FFF78ADD  6627              mov.l   #2, r7
  FFF78ADF  0B                bra.s   loc_FFF78AE2  ; XREF OUT: 0xFFF78AE2:loc_FFF78AE2
loc_FFF78AE0:
  ; XREF IN: 0xFFF78AD6(Code_Near_Jump)
  FFF78AE0  6667              mov.l   #6, r7
loc_FFF78AE2:
  ; XREF IN: 0xFFF78ADC(Code_Near_Jump), 0xFFF78ADF(Code_Near_Jump)
  FFF78AE2  7C3A              btst    #3, r10
  FFF78AE4  13                beq.s   loc_FFF78AE7  ; XREF OUT: 0xFFF78AE7:loc_FFF78AE7
  FFF78AE5  7837              bset    #3, r7
loc_FFF78AE7:
  ; XREF IN: 0xFFF78AE4(Code_Near_Jump)
  FFF78AE7  7CFA              btst    #0Fh, r10
  FFF78AE9  13                beq.s   loc_FFF78AEC  ; XREF OUT: 0xFFF78AEC:loc_FFF78AEC
  FFF78AEA  78D7              bset    #0Dh, r7
loc_FFF78AEC:
  ; XREF IN: 0xFFF78AE9(Code_Near_Jump)
  FFF78AEC  7CAA              btst    #0Ah, r10
  FFF78AEE  13                beq.s   loc_FFF78AF1  ; XREF OUT: 0xFFF78AF1:loc_FFF78AF1
  FFF78AEF  7817              bset    #1, r7
loc_FFF78AF1:
  ; XREF IN: 0xFFF78AEE(Code_Near_Jump)
  FFF78AF1  ECD1              mov.l   [r13], r1
  FFF78AF3  7629FF01          and     #1FFh, r9
  FFF78AF7  053E1A00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78AFB  6601              mov.l   #0, r1
  FFF78AFD  396BF5            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78B00  EDDB0E            mov.l   38h[r13], r11
  FFF78B03  FB6AF7B9          mov.l   #-4609h, r6
  FFF78B07  610B              cmp     #0, r11
  FFF78B09  3A4601            beq.w   loc_FFF78C4F  ; XREF OUT: 0xFFF78C4F:loc_FFF78C4F
  FFF78B0C  E5BD010E          mov.l   4[r11], 38h[r13]
  FFF78B10  710538            add     #60h+var_28, sp, r5
  FFF78B13  E70811            mov.l   r8, 60h+var_1C[sp]
  FFF78B16  7EA5              push.l  r5
  FFF78B18  710440            add     #64h+var_24, sp, r4
  FFF78B1B  710344            add     #64h+var_20, sp, r3
  FFF78B1E  710148            add     #64h+var_1C, sp, r1
  FFF78B21  EF72              mov.l   r7, r2
  FFF78B23  395FFC            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF78B26  6240              add     #4, sp
  FFF78B28  711600            add     #0, r1, r6
  FFF78B2B  3B2401            bne.w   loc_FFF78C4F  ; XREF OUT: 0xFFF78C4F:loc_FFF78C4F
  FFF78B2E  AB8C              mov.l   60h+var_24[sp], r4
  FFF78B30  A8C5              mov.l   8[r4], r5
  FFF78B32  6215              add     #1, r5
  FFF78B34  A0C5              mov.l   r5, 8[r4]
  FFF78B36  7C9A              btst    #9, r10
  FFF78B38  3A8300            beq.w   loc_FFF78BBB  ; XREF OUT: 0xFFF78BBB:loc_FFF78BBB
  FFF78B3B  F8C400            mov.b   #0, [r12]
  FFF78B3E  7EAC              push.l  r12
  FFF78B40  71054C            add     #64h+var_18, sp, r5
  FFF78B43  7EA5              push.l  r5
  FFF78B45  710548            add     #68h+var_20, sp, r5
  FFF78B48  7EA5              push.l  r5
  FFF78B4A  710558            add     #6Ch+var_14, sp, r5
  FFF78B4D  7EA5              push.l  r5
  FFF78B4F  6604              mov.l   #0, r4
  FFF78B51  6612              mov.l   #1, r2
  FFF78B53  EF81              mov.l   r8, r1
  FFF78B55  EF93              mov.l   r9, r3
  FFF78B57  3977FE            bsr.w   sub_FFF789CE  ; XREF OUT: 0xFFF789CE:sub_FFF789CE
  FFF78B5A  710010            add     #10h, sp, sp
  FFF78B5D  711600            add     #0, r1, r6
  FFF78B60  1D                bne.s   loc_FFF78B65  ; XREF OUT: 0xFFF78B65:loc_FFF78B65
  FFF78B61  7AAA              bclr    #0Ah, r10
  FFF78B63  2E75              bra.b   loc_FFF78BD8  ; XREF OUT: 0xFFF78BD8:loc_FFF78BD8
loc_FFF78B65:
  ; XREF IN: 0xFFF78B60(Code_Near_Jump)
  FFF78B65  7606F6B9          cmp     #-460Ah, r6
  FFF78B69  216F              bne.b   loc_FFF78BD8  ; XREF OUT: 0xFFF78BD8:loc_FFF78BD8
  FFF78B6B  AC81              mov.l   60h+var_18[sp], r1
  FFF78B6D  6101              cmp     #0, r1
  FFF78B6F  3AE000            beq.w   loc_FFF78C4F  ; XREF OUT: 0xFFF78C4F:loc_FFF78C4F
  FFF78B72  7C17              btst    #1, r7
  FFF78B74  2022              beq.b   loc_FFF78B96  ; XREF OUT: 0xFFF78B96:loc_FFF78B96
  FFF78B76  A81D              mov.l   4[r1], r5
  FFF78B78  7C75              btst    #7, r5
  FFF78B7A  202F              beq.b   loc_FFF78BA9  ; XREF OUT: 0xFFF78BA9:loc_FFF78BA9
  FFF78B7C  AB8C              mov.l   60h+var_24[sp], r4
  FFF78B7E  B8C5              movu.w  4[r4], r5
  FFF78B80  7C05              btst    #0, r5
  FFF78B82  2127              bne.b   loc_FFF78BA9  ; XREF OUT: 0xFFF78BA9:loc_FFF78BA9
  FFF78B84  5815              movu.b  [r1], r5
  FFF78B86  6125              cmp     #2, r5
  FFF78B88  1D                bne.s   loc_FFF78B8D  ; XREF OUT: 0xFFF78B8D:loc_FFF78B8D
  FFF78B89  7CC7              btst    #0Ch, r7
  FFF78B8B  201E              beq.b   loc_FFF78BA9  ; XREF OUT: 0xFFF78BA9:loc_FFF78BA9
loc_FFF78B8D:
  ; XREF IN: 0xFFF78B88(Code_Near_Jump)
  FFF78B8D  B81D              movu.w  2[r1], r5
  FFF78B8F  7C65              btst    #6, r5
  FFF78B91  15                beq.s   loc_FFF78B96  ; XREF OUT: 0xFFF78B96:loc_FFF78B96
  FFF78B92  7CC7              btst    #0Ch, r7
  FFF78B94  2015              beq.b   loc_FFF78BA9  ; XREF OUT: 0xFFF78BA9:loc_FFF78BA9
loc_FFF78B96:
  ; XREF IN: 0xFFF78B74(Code_Near_Jump), 0xFFF78B91(Code_Near_Jump)
  FFF78B96  7C27              btst    #2, r7
  FFF78B98  17                beq.s   loc_FFF78B9F  ; XREF OUT: 0xFFF78B9F:loc_FFF78B9F
  FFF78B99  A81D              mov.l   4[r1], r5
  FFF78B9B  7C85              btst    #8, r5
  FFF78B9D  200C              beq.b   loc_FFF78BA9  ; XREF OUT: 0xFFF78BA9:loc_FFF78BA9
loc_FFF78B9F:
  ; XREF IN: 0xFFF78B98(Code_Near_Jump)
  FFF78B9F  7C07              btst    #0, r7
  FFF78BA1  2014              beq.b   loc_FFF78BB5  ; XREF OUT: 0xFFF78BB5:loc_FFF78BB5
  FFF78BA3  A81D              mov.l   4[r1], r5
  FFF78BA5  7C65              btst    #6, r5
  FFF78BA7  210E              bne.b   loc_FFF78BB5  ; XREF OUT: 0xFFF78BB5:loc_FFF78BB5
loc_FFF78BA9:
  ; XREF IN: 0xFFF78B7A(Code_Near_Jump), 0xFFF78B82(Code_Near_Jump), 0xFFF78B8B(Code_Near_Jump), 0xFFF78B94(Code_Near_Jump), 0xFFF78B9D(Code_Near_Jump)
  FFF78BA9  6622              mov.l   #2, r2
  FFF78BAB  397DEA            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF78BAE  FB6AF9B9          mov.l   #-4607h, r6
  FFF78BB2  389D00            bra.w   loc_FFF78C4F  ; XREF OUT: 0xFFF78C4F:loc_FFF78C4F
loc_FFF78BB5:
  ; XREF IN: 0xFFF78BA1(Code_Near_Jump), 0xFFF78BA7(Code_Near_Jump)
  FFF78BB5  7CBA              btst    #0Bh, r10
  FFF78BB7  2153              bne.b   loc_FFF78C0A  ; XREF OUT: 0xFFF78C0A:loc_FFF78C0A
  FFF78BB9  2E23              bra.b   loc_FFF78BDC  ; XREF OUT: 0xFFF78BDC:loc_FFF78BDC
loc_FFF78BBB:
  ; XREF IN: 0xFFF78B38(Code_Near_Jump)
  FFF78BBB  7EAC              push.l  r12
  FFF78BBD  71054C            add     #64h+var_18, sp, r5
  FFF78BC0  7EA5              push.l  r5
  FFF78BC2  710554            add     #68h+var_14, sp, r5
  FFF78BC5  7EA5              push.l  r5
  FFF78BC7  AC0A              mov.l   6Ch+var_28[sp], r2
  FFF78BC9  710350            add     #6Ch+var_1C, sp, r3
  FFF78BCC  710148            add     #6Ch+var_24, sp, r1
  FFF78BCF  EF74              mov.l   r7, r4
  FFF78BD1  3955F7            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF78BD4  62C0              add     #0Ch, sp
  FFF78BD6  EF16              mov.l   r1, r6
loc_FFF78BD8:
  ; XREF IN: 0xFFF78B63(Code_Near_Jump), 0xFFF78B69(Code_Near_Jump)
  FFF78BD8  6106              cmp     #0, r6
  FFF78BDA  2175              bne.b   loc_FFF78C4F  ; XREF OUT: 0xFFF78C4F:loc_FFF78C4F
loc_FFF78BDC:
  ; XREF IN: 0xFFF78BB9(Code_Near_Jump)
  FFF78BDC  7CAA              btst    #0Ah, r10
  FFF78BDE  2035              beq.b   loc_FFF78C13  ; XREF OUT: 0xFFF78C13:loc_FFF78C13
  FFF78BE0  AC85              mov.l   60h+var_18[sp], r5
  FFF78BE2  6603              mov.l   #0, r3
  FFF78BE4  AB59              mov.l   34h[r5], r1
  FFF78BE6  6644              mov.l   #4, r4
  FFF78BE8  A389              mov.l   r1, 60h+var_24[sp]
  FFF78BEA  EF32              mov.l   r3, r2
  FFF78BEC  39EFEC            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF78BEF  FB6AFFB9          mov.l   #-4601h, r6
  FFF78BF3  6101              cmp     #0, r1
  FFF78BF5  2115              bne.b   loc_FFF78C0A  ; XREF OUT: 0xFFF78C0A:loc_FFF78C0A
  FFF78BF7  AB8C              mov.l   60h+var_24[sp], r4
  FFF78BF9  6603              mov.l   #0, r3
  FFF78BFB  A945              mov.l   10h[r4], r5
  FFF78BFD  AC81              mov.l   60h+var_18[sp], r1
  FFF78BFF  AB54              mov.l   30h[r5], r4
  FFF78C01  EF32              mov.l   r3, r2
  FFF78C03  7F14              jsr     r4
  FFF78C05  EF16              mov.l   r1, r6
  FFF78C07  6106              cmp     #0, r6
  FFF78C09  12                beq.s   loc_FFF78C13  ; XREF OUT: 0xFFF78C13:loc_FFF78C13
loc_FFF78C0A:
  ; XREF IN: 0xFFF78BB7(Code_Near_Jump), 0xFFF78BF5(Code_Near_Jump)
  FFF78C0A  AC81              mov.l   60h+var_18[sp], r1
  FFF78C0C  6622              mov.l   #2, r2
  FFF78C0E  391AEA            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF78C11  2E3E              bra.b   loc_FFF78C4F  ; XREF OUT: 0xFFF78C4F:loc_FFF78C4F
loc_FFF78C13:
  ; XREF IN: 0xFFF78BDE(Code_Near_Jump), 0xFFF78C09(Code_Near_Jump)
  FFF78C13  AC81              mov.l   60h+var_18[sp], r1
  FFF78C15  39D2F2            bsr.w   sub_FFF77EE7  ; XREF OUT: 0xFFF77EE7:sub_FFF77EE7
  FFF78C18  AC81              mov.l   60h+var_18[sp], r1
  FFF78C1A  3901E8            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF78C1D  E50B1201          mov.l   60h+var_18[sp], 4[r11]
  FFF78C21  6605              mov.l   #0, r5
  FFF78C23  7C3A              btst    #3, r10
  FFF78C25  15                beq.s   loc_FFF78C2A  ; XREF OUT: 0xFFF78C2A:loc_FFF78C2A
  FFF78C26  AC84              mov.l   60h+var_18[sp], r4
  FFF78C28  A94D              mov.l   14h[r4], r5
loc_FFF78C2A:
  ; XREF IN: 0xFFF78C25(Code_Near_Jump)
  FFF78C2A  E7B502            mov.l   r5, 8[r11]
  FFF78C2D  E50B1003          mov.l   60h+var_20[sp], 0Ch[r11]
  FFF78C31  D7B701            mov.w   r7, 2[r11]
  FFF78C34  AC04              mov.l   60h+var_20[sp], r4
  FFF78C36  A8CD              mov.l   0Ch[r4], r5
  FFF78C38  6215              add     #1, r5
  FFF78C3A  A0CD              mov.l   r5, 0Ch[r4]
  FFF78C3C  AB8C              mov.l   60h+var_24[sp], r4
  FFF78C3E  A8C5              mov.l   8[r4], r5
  FFF78C40  6015              sub     #1, r5
  FFF78C42  A0C5              mov.l   r5, 8[r4]
  FFF78C44  ECD1              mov.l   [r13], r1
  FFF78C46  05051900          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF78C4A  DCB1              mov.w   [r11], r1
  FFF78C4C  3F6D20            rtsd    #80h, r6-r13
loc_FFF78C4F:
  ; XREF IN: 0xFFF78B09(Code_Near_Jump), 0xFFF78B2B(Code_Near_Jump), 0xFFF78B6F(Code_Near_Jump), 0xFFF78BB2(Code_Near_Jump), 0xFFF78BDA(Code_Near_Jump), 0xFFF78C11(Code_Near_Jump)
  FFF78C4F  AC01              mov.l   60h+var_20[sp], r1
  FFF78C51  6101              cmp     #0, r1
  FFF78C53  14                beq.s   loc_FFF78C57  ; XREF OUT: 0xFFF78C57:loc_FFF78C57
  FFF78C54  3943E2            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
loc_FFF78C57:
  ; XREF IN: 0xFFF78C53(Code_Near_Jump)
  FFF78C57  AB8C              mov.l   60h+var_24[sp], r4
  FFF78C59  6104              cmp     #0, r4
  FFF78C5B  17                beq.s   loc_FFF78C62  ; XREF OUT: 0xFFF78C62:loc_FFF78C62
  FFF78C5C  A8C5              mov.l   8[r4], r5
  FFF78C5E  6015              sub     #1, r5
  FFF78C60  A0C5              mov.l   r5, 8[r4]
loc_FFF78C62:
  ; XREF IN: 0xFFF78C5B(Code_Near_Jump)
  FFF78C62  610B              cmp     #0, r11
  FFF78C64  10                beq.s   loc_FFF78C6C  ; XREF OUT: 0xFFF78C6C:loc_FFF78C6C
  FFF78C65  E5DB0E01          mov.l   38h[r13], 4[r11]
  FFF78C69  E7DB0E            mov.l   r11, 38h[r13]
loc_FFF78C6C:
  ; XREF IN: 0xFFF78C64(Code_Near_Jump)
  FFF78C6C  ECD1              mov.l   [r13], r1
  FFF78C6E  05DD1800          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF78C72:
  ; XREF IN: 0xFFF78AC7(Code_Near_Jump)
  FFF78C72  EF61              mov.l   r6, r1
  FFF78C74  3F6D20            rtsd    #80h, r6-r13
loc_FFF78C77:
  ; XREF IN: 0xFFF78AD7(Code_Near_Jump)
  FFF78C77  FB1AF2B9          mov.l   #-460Eh, r1
  FFF78C7B  3F6D20            rtsd    #80h, r6-r13
