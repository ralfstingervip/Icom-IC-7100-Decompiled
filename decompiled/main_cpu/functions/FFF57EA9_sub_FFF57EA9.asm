; ============================================================================
; Function: sub_FFF57EA9
; Address:  0xFFF57EA9 - 0xFFF58296 (size=1005 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28D07 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF4E665 (sub_FFF4E661) [Code_Near_Call]
;   <- 0xFFF4E671 (sub_FFF4E661) [Code_Near_Jump]
; Callees (21):
;   -> 0xFFF4BC2D (sub_FFF4BC2D) [Code_Near_Call]
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Call]
;   -> 0xFFF57C58 (sub_FFF57C58) [Code_Near_Call]
;   -> 0xFFF4B522 (sub_FFF4B522) [Code_Near_Call]
;   -> 0xFFF5AC50 (sub_FFF5AC50) [Code_Near_Call]
;   -> 0xFFF5739C (sub_FFF5739C) [Code_Near_Call]
;   -> 0xFFF576AD (sub_FFF576AD) [Code_Near_Call]
;   -> 0xFFF50D15 (sub_FFF50D15) [Code_Near_Call]
;   -> 0xFFF5573B (sub_FFF5573B) [Code_Near_Call]
;   -> 0xFFF58ACF (sub_FFF58ACF) [Code_Near_Call]
;   -> 0xFFF58AD6 (sub_FFF58AD6) [Code_Near_Call]
;   -> 0xFFF58ADD (sub_FFF58ADD) [Code_Near_Call]
;   -> 0xFFF58AE4 (sub_FFF58AE4) [Code_Near_Call]
;   -> 0xFFF58AEB (sub_FFF58AEB) [Code_Near_Call]
;   -> 0xFFF58ABA (sub_FFF58ABA) [Code_Near_Call]
;   -> 0xFFF58AC1 (sub_FFF58AC1) [Code_Near_Call]
;   -> 0xFFF58AC8 (sub_FFF58AC8) [Code_Near_Call]
;   -> 0xFFF5AE5E (sub_FFF5AE5E) [Code_Near_Call]
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Call]
;   -> 0xFFF4E0DF (sub_FFF4E0DF) [Code_Near_Call]
;   -> 0xFFF4C5F2 (sub_FFF4C5F2) [Code_Near_Call]
; ============================================================================

sub_FFF57EA9:
  ; XREF IN: 0xFFF28D07(Code_Near_Call), 0xFFF4E665(Code_Near_Call), 0xFFF4E671(Code_Near_Jump)
  FFF57EA9  6E6B              pushm   r6-r11
  FFF57EAB  FB3215F70000      mov.l   #byte_F715, r3  ; XREF OUT: 0x0000F715:byte_F715
  FFF57EB1  5835              movu.b  [r3], r5
  FFF57EB3  6105              cmp     #0, r5
  FFF57EB5  203E              beq.b   loc_FFF57EF3  ; XREF OUT: 0xFFF57EF3:loc_FFF57EF3
  FFF57EB7  FB42C40F0000      mov.l   #byte_FC4, r4  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57EBD  5A45BA02          movu.b  2BAh[r4], r5
  FFF57EC1  6105              cmp     #0, r5
  FFF57EC3  210D              bne.b   loc_FFF57ED0  ; XREF OUT: 0xFFF57ED0:loc_FFF57ED0
  FFF57EC5  05683DFF          bsr.a   sub_FFF4BC2D  ; XREF OUT: 0xFFF4BC2D:sub_FFF4BC2D
  FFF57EC9  6101              cmp     #0, r1
  FFF57ECB  15                beq.s   loc_FFF57ED0  ; XREF OUT: 0xFFF57ED0:loc_FFF57ED0
  FFF57ECC  05A235FF          bsr.a   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
loc_FFF57ED0:
  ; XREF IN: 0xFFF57EC3(Code_Near_Jump), 0xFFF57ECB(Code_Near_Jump)
  FFF57ED0  FB4212F70000      mov.l   #byte_F712, r4  ; XREF OUT: 0x0000F712:byte_F712
  FFF57ED6  5845              movu.b  [r4], r5
  FFF57ED8  6601              mov.l   #0, r1
  FFF57EDA  6015              sub     #1, r5
  FFF57EDC  C345              mov.b   r5, [r4]
  FFF57EDE  397AFD            bsr.w   sub_FFF57C58  ; XREF OUT: 0xFFF57C58:sub_FFF57C58
  FFF57EE1  6605              mov.l   #0, r5
  FFF57EE3  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF57EE9  FB3215F70000      mov.l   #byte_F715, r3  ; XREF OUT: 0x0000F715:byte_F715
  FFF57EEF  C345              mov.b   r5, [r4]
  FFF57EF1  C335              mov.b   r5, [r3]
loc_FFF57EF3:
  ; XREF IN: 0xFFF57EB5(Code_Near_Jump)
  FFF57EF3  FB3216F70000      mov.l   #byte_F716, r3  ; XREF OUT: 0x0000F716:byte_F716
  FFF57EF9  5835              movu.b  [r3], r5
  FFF57EFB  6105              cmp     #0, r5
  FFF57EFD  204F              beq.b   loc_FFF57F4C  ; XREF OUT: 0xFFF57F4C:loc_FFF57F4C
  FFF57EFF  FB42C40F0000      mov.l   #byte_FC4, r4  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57F05  5A45BA02          movu.b  2BAh[r4], r5
  FFF57F09  6105              cmp     #0, r5
  FFF57F0B  211E              bne.b   loc_FFF57F29  ; XREF OUT: 0xFFF57F29:loc_FFF57F29
  FFF57F0D  05203DFF          bsr.a   sub_FFF4BC2D  ; XREF OUT: 0xFFF4BC2D:sub_FFF4BC2D
  FFF57F11  6101              cmp     #0, r1
  FFF57F13  2016              beq.b   loc_FFF57F29  ; XREF OUT: 0xFFF57F29:loc_FFF57F29
  FFF57F15  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF57F1B  5845              movu.b  [r4], r5
  FFF57F1D  6105              cmp     #0, r5
  FFF57F1F  16                beq.s   loc_FFF57F25  ; XREF OUT: 0xFFF57F25:loc_FFF57F25
  FFF57F20  054E35FF          bsr.a   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
  FFF57F24  0D                bra.s   loc_FFF57F29  ; XREF OUT: 0xFFF57F29:loc_FFF57F29
loc_FFF57F25:
  ; XREF IN: 0xFFF57F1F(Code_Near_Jump)
  FFF57F25  05FD35FF          bsr.a   sub_FFF4B522  ; XREF OUT: 0xFFF4B522:sub_FFF4B522
loc_FFF57F29:
  ; XREF IN: 0xFFF57F0B(Code_Near_Jump), 0xFFF57F13(Code_Near_Jump), 0xFFF57F24(Code_Near_Jump)
  FFF57F29  FB4212F70000      mov.l   #byte_F712, r4  ; XREF OUT: 0x0000F712:byte_F712
  FFF57F2F  5845              movu.b  [r4], r5
  FFF57F31  6611              mov.l   #1, r1
  FFF57F33  6015              sub     #1, r5
  FFF57F35  C345              mov.b   r5, [r4]
  FFF57F37  3921FD            bsr.w   sub_FFF57C58  ; XREF OUT: 0xFFF57C58:sub_FFF57C58
  FFF57F3A  6605              mov.l   #0, r5
  FFF57F3C  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF57F42  FB3216F70000      mov.l   #byte_F716, r3  ; XREF OUT: 0x0000F716:byte_F716
  FFF57F48  C345              mov.b   r5, [r4]
  FFF57F4A  C335              mov.b   r5, [r3]
loc_FFF57F4C:
  ; XREF IN: 0xFFF57EFD(Code_Near_Jump)
  FFF57F4C  FB4217F70000      mov.l   #byte_F717, r4  ; XREF OUT: 0x0000F717:byte_F717
  FFF57F52  5845              movu.b  [r4], r5
  FFF57F54  6105              cmp     #0, r5
  FFF57F56  201D              beq.b   loc_FFF57F73  ; XREF OUT: 0xFFF57F73:loc_FFF57F73
  FFF57F58  05F82C00          bsr.a   sub_FFF5AC50  ; XREF OUT: 0xFFF5AC50:sub_FFF5AC50
  FFF57F5C  FB4217F70000      mov.l   #byte_F717, r4  ; XREF OUT: 0x0000F717:byte_F717
  FFF57F62  F84400            mov.b   #0, [r4]
  FFF57F65  6621              mov.l   #2, r1
  FFF57F67  39F1FC            bsr.w   sub_FFF57C58  ; XREF OUT: 0xFFF57C58:sub_FFF57C58
  FFF57F6A  FB4213F70000      mov.l   #byte_F713, r4  ; XREF OUT: 0x0000F713:byte_F713
  FFF57F70  F84400            mov.b   #0, [r4]
loc_FFF57F73:
  ; XREF IN: 0xFFF57F56(Code_Near_Jump)
  FFF57F73  FB3214F70000      mov.l   #byte_F714, r3  ; XREF OUT: 0x0000F714:byte_F714
  FFF57F79  5835              movu.b  [r3], r5
  FFF57F7B  6105              cmp     #0, r5
  FFF57F7D  202A              beq.b   loc_FFF57FA7  ; XREF OUT: 0xFFF57FA7:loc_FFF57FA7
  FFF57F7F  FB42C40F0000      mov.l   #byte_FC4, r4  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57F85  5A45BA02          movu.b  2BAh[r4], r5
  FFF57F89  6105              cmp     #0, r5
  FFF57F8B  210E              bne.b   loc_FFF57F99  ; XREF OUT: 0xFFF57F99:loc_FFF57F99
  FFF57F8D  050FF4FF          bsr.a   sub_FFF5739C  ; XREF OUT: 0xFFF5739C:sub_FFF5739C
  FFF57F91  051CF7FF          bsr.a   sub_FFF576AD  ; XREF OUT: 0xFFF576AD:sub_FFF576AD
  FFF57F95  05808DFF          bsr.a   sub_FFF50D15  ; XREF OUT: 0xFFF50D15:sub_FFF50D15
loc_FFF57F99:
  ; XREF IN: 0xFFF57F8B(Code_Near_Jump)
  FFF57F99  FB3214F70000      mov.l   #byte_F714, r3  ; XREF OUT: 0x0000F714:byte_F714
  FFF57F9F  F83400            mov.b   #0, [r3]
  FFF57FA2  6631              mov.l   #3, r1
  FFF57FA4  39B4FC            bsr.w   sub_FFF57C58  ; XREF OUT: 0xFFF57C58:sub_FFF57C58
loc_FFF57FA7:
  ; XREF IN: 0xFFF57F7D(Code_Near_Jump)
  FFF57FA7  FB3218F70000      mov.l   #byte_F718, r3  ; XREF OUT: 0x0000F718:byte_F718
  FFF57FAD  5835              movu.b  [r3], r5
  FFF57FAF  6105              cmp     #0, r5
  FFF57FB1  2021              beq.b   loc_FFF57FD2  ; XREF OUT: 0xFFF57FD2:loc_FFF57FD2
  FFF57FB3  FB42C40F0000      mov.l   #byte_FC4, r4  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57FB9  5A45BA02          movu.b  2BAh[r4], r5
  FFF57FBD  6105              cmp     #0, r5
  FFF57FBF  1D                bne.s   loc_FFF57FC4  ; XREF OUT: 0xFFF57FC4:loc_FFF57FC4
  FFF57FC0  057BD7FF          bsr.a   sub_FFF5573B  ; XREF OUT: 0xFFF5573B:sub_FFF5573B
loc_FFF57FC4:
  ; XREF IN: 0xFFF57FBF(Code_Near_Jump)
  FFF57FC4  FB3218F70000      mov.l   #byte_F718, r3  ; XREF OUT: 0x0000F718:byte_F718
  FFF57FCA  F83400            mov.b   #0, [r3]
  FFF57FCD  6641              mov.l   #4, r1
  FFF57FCF  3989FC            bsr.w   sub_FFF57C58  ; XREF OUT: 0xFFF57C58:sub_FFF57C58
loc_FFF57FD2:
  ; XREF IN: 0xFFF57FB1(Code_Near_Jump)
  FFF57FD2  FB4219F70000      mov.l   #byte_F719, r4  ; XREF OUT: 0x0000F719:byte_F719
  FFF57FD8  5845              movu.b  [r4], r5
  FFF57FDA  6105              cmp     #0, r5
  FFF57FDC  3AB702            beq.w   loc_FFF58293  ; XREF OUT: 0xFFF58293:loc_FFF58293
  FFF57FDF  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF57FE5  F84400            mov.b   #0, [r4]
  FFF57FE8  F457              btst    #7, [r5].b
  FFF57FEA  11                beq.s   loc_FFF57FF3  ; XREF OUT: 0xFFF57FF3:loc_FFF57FF3
  FFF57FEB  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF57FF1  F04F              bclr    #7, [r4].b
loc_FFF57FF3:
  ; XREF IN: 0xFFF57FEA(Code_Near_Jump)
  FFF57FF3  F456              btst    #6, [r5].b
  FFF57FF5  11                beq.s   loc_FFF57FFE  ; XREF OUT: 0xFFF57FFE:loc_FFF57FFE
  FFF57FF6  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF57FFC  F04E              bclr    #6, [r4].b
loc_FFF57FFE:
  ; XREF IN: 0xFFF57FF5(Code_Near_Jump)
  FFF57FFE  F455              btst    #5, [r5].b
  FFF58000  11                beq.s   loc_FFF58009  ; XREF OUT: 0xFFF58009:loc_FFF58009
  FFF58001  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF58007  F04D              bclr    #5, [r4].b
loc_FFF58009:
  ; XREF IN: 0xFFF58000(Code_Near_Jump)
  FFF58009  F454              btst    #4, [r5].b
  FFF5800B  11                beq.s   loc_FFF58014  ; XREF OUT: 0xFFF58014:loc_FFF58014
  FFF5800C  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF58012  F04C              bclr    #4, [r4].b
loc_FFF58014:
  ; XREF IN: 0xFFF5800B(Code_Near_Jump)
  FFF58014  F453              btst    #3, [r5].b
  FFF58016  11                beq.s   loc_FFF5801F  ; XREF OUT: 0xFFF5801F:loc_FFF5801F
  FFF58017  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF5801D  F04B              bclr    #3, [r4].b
loc_FFF5801F:
  ; XREF IN: 0xFFF58016(Code_Near_Jump)
  FFF5801F  F452              btst    #2, [r5].b
  FFF58021  11                beq.s   loc_FFF5802A  ; XREF OUT: 0xFFF5802A:loc_FFF5802A
  FFF58022  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF58028  F04A              bclr    #2, [r4].b
loc_FFF5802A:
  ; XREF IN: 0xFFF58021(Code_Near_Jump)
  FFF5802A  F451              btst    #1, [r5].b
  FFF5802C  11                beq.s   loc_FFF58035  ; XREF OUT: 0xFFF58035:loc_FFF58035
  FFF5802D  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF58033  F049              bclr    #1, [r4].b
loc_FFF58035:
  ; XREF IN: 0xFFF5802C(Code_Near_Jump)
  FFF58035  F450              btst    #0, [r5].b
  FFF58037  11                beq.s   loc_FFF58040  ; XREF OUT: 0xFFF58040:loc_FFF58040
  FFF58038  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF5803E  F048              bclr    #0, [r4].b
loc_FFF58040:
  ; XREF IN: 0xFFF58037(Code_Near_Jump)
  FFF58040  F55701            btst    #7, 1[r5].b
  FFF58043  12                beq.s   loc_FFF5804D  ; XREF OUT: 0xFFF5804D:loc_FFF5804D
  FFF58044  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF5804A  F15F01            bclr    #7, 1[r5].b
loc_FFF5804D:
  ; XREF IN: 0xFFF58043(Code_Near_Jump)
  FFF5804D  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF58053  F457              btst    #7, [r5].b
  FFF58055  11                beq.s   loc_FFF5805E  ; XREF OUT: 0xFFF5805E:loc_FFF5805E
  FFF58056  FB42363E0000      mov.l   #byte_3E36, r4  ; XREF OUT: 0x00003E36:byte_3E36
  FFF5805C  F04F              bclr    #7, [r4].b
loc_FFF5805E:
  ; XREF IN: 0xFFF58055(Code_Near_Jump)
  FFF5805E  F456              btst    #6, [r5].b
  FFF58060  11                beq.s   loc_FFF58069  ; XREF OUT: 0xFFF58069:loc_FFF58069
  FFF58061  FB42363E0000      mov.l   #byte_3E36, r4  ; XREF OUT: 0x00003E36:byte_3E36
  FFF58067  F04E              bclr    #6, [r4].b
loc_FFF58069:
  ; XREF IN: 0xFFF58060(Code_Near_Jump)
  FFF58069  F455              btst    #5, [r5].b
  FFF5806B  11                beq.s   loc_FFF58074  ; XREF OUT: 0xFFF58074:loc_FFF58074
  FFF5806C  FB42363E0000      mov.l   #byte_3E36, r4  ; XREF OUT: 0x00003E36:byte_3E36
  FFF58072  F04D              bclr    #5, [r4].b
loc_FFF58074:
  ; XREF IN: 0xFFF5806B(Code_Near_Jump)
  FFF58074  F454              btst    #4, [r5].b
  FFF58076  11                beq.s   loc_FFF5807F  ; XREF OUT: 0xFFF5807F:loc_FFF5807F
  FFF58077  FB52363E0000      mov.l   #byte_3E36, r5  ; XREF OUT: 0x00003E36:byte_3E36
  FFF5807D  F05C              bclr    #4, [r5].b
loc_FFF5807F:
  ; XREF IN: 0xFFF58076(Code_Near_Jump)
  FFF5807F  FB72343E0000      mov.l   #byte_3E34, r7  ; XREF OUT: 0x00003E34:byte_3E34
  FFF58085  F477              btst    #7, [r7].b
  FFF58087  2010              beq.b   loc_FFF58097  ; XREF OUT: 0xFFF58097:loc_FFF58097
  FFF58089  F07F              bclr    #7, [r7].b
  FFF5808B  05440A00          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF5808F  FB523C3E0000      mov.l   #byte_3E3C, r5  ; XREF OUT: 0x00003E3C:byte_3E3C
  FFF58095  E015              mov.l   [r1], [r5]
loc_FFF58097:
  ; XREF IN: 0xFFF58087(Code_Near_Jump)
  FFF58097  F476              btst    #6, [r7].b
  FFF58099  2010              beq.b   loc_FFF580A9  ; XREF OUT: 0xFFF580A9:loc_FFF580A9
  FFF5809B  F07E              bclr    #6, [r7].b
  FFF5809D  05320A00          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF580A1  FB52403E0000      mov.l   #byte_3E40, r5  ; XREF OUT: 0x00003E40:byte_3E40
  FFF580A7  E015              mov.l   [r1], [r5]
loc_FFF580A9:
  ; XREF IN: 0xFFF58099(Code_Near_Jump)
  FFF580A9  F475              btst    #5, [r7].b
  FFF580AB  2010              beq.b   loc_FFF580BB  ; XREF OUT: 0xFFF580BB:loc_FFF580BB
  FFF580AD  F07D              bclr    #5, [r7].b
  FFF580AF  05200A00          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF580B3  FB52443E0000      mov.l   #byte_3E44, r5  ; XREF OUT: 0x00003E44:byte_3E44
  FFF580B9  E015              mov.l   [r1], [r5]
loc_FFF580BB:
  ; XREF IN: 0xFFF580AB(Code_Near_Jump)
  FFF580BB  F474              btst    #4, [r7].b
  FFF580BD  201C              beq.b   loc_FFF580D9  ; XREF OUT: 0xFFF580D9:loc_FFF580D9
  FFF580BF  F07C              bclr    #4, [r7].b
  FFF580C1  050E0A00          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF580C5  FB42F1E80000      mov.l   #byte_E8F1, r4  ; XREF OUT: 0x0000E8F1:byte_E8F1
  FFF580CB  5843              movu.b  [r4], r3
  FFF580CD  FB52483E0000      mov.l   #byte_3E48, r5  ; XREF OUT: 0x00003E48:byte_3E48
  FFF580D3  6C23              shll    #2, r3
  FFF580D5  4B35              add     r3, r5
  FFF580D7  E015              mov.l   [r1], [r5]
loc_FFF580D9:
  ; XREF IN: 0xFFF580BD(Code_Near_Jump)
  FFF580D9  F473              btst    #3, [r7].b
  FFF580DB  2010              beq.b   loc_FFF580EB  ; XREF OUT: 0xFFF580EB:loc_FFF580EB
  FFF580DD  F07B              bclr    #3, [r7].b
  FFF580DF  05F00900          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF580E3  FB52503E0000      mov.l   #byte_3E50, r5  ; XREF OUT: 0x00003E50:byte_3E50
  FFF580E9  E015              mov.l   [r1], [r5]
loc_FFF580EB:
  ; XREF IN: 0xFFF580DB(Code_Near_Jump)
  FFF580EB  F472              btst    #2, [r7].b
  FFF580ED  201C              beq.b   loc_FFF58109  ; XREF OUT: 0xFFF58109:loc_FFF58109
  FFF580EF  F07A              bclr    #2, [r7].b
  FFF580F1  05DE0900          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF580F5  FB52F3E80000      mov.l   #byte_E8F3, r5  ; XREF OUT: 0x0000E8F3:byte_E8F3
  FFF580FB  5853              movu.b  [r5], r3
  FFF580FD  FB42543E0000      mov.l   #byte_3E54, r4  ; XREF OUT: 0x00003E54:byte_3E54
  FFF58103  6C23              shll    #2, r3
  FFF58105  4B34              add     r3, r4
  FFF58107  E014              mov.l   [r1], [r4]
loc_FFF58109:
  ; XREF IN: 0xFFF580ED(Code_Near_Jump)
  FFF58109  F471              btst    #1, [r7].b
  FFF5810B  2034              beq.b   loc_FFF5813F  ; XREF OUT: 0xFFF5813F:loc_FFF5813F
  FFF5810D  F079              bclr    #1, [r7].b
  FFF5810F  05C70900          bsr.a   sub_FFF58AD6  ; XREF OUT: 0xFFF58AD6:sub_FFF58AD6
  FFF58113  FB52243F0000      mov.l   #byte_3F24, r5  ; XREF OUT: 0x00003F24:byte_3F24
  FFF58119  E015              mov.l   [r1], [r5]
  FFF5811B  05C20900          bsr.a   sub_FFF58ADD  ; XREF OUT: 0xFFF58ADD:sub_FFF58ADD
  FFF5811F  FB52283F0000      mov.l   #byte_3F28, r5  ; XREF OUT: 0x00003F28:byte_3F28
  FFF58125  E015              mov.l   [r1], [r5]
  FFF58127  05BD0900          bsr.a   sub_FFF58AE4  ; XREF OUT: 0xFFF58AE4:sub_FFF58AE4
  FFF5812B  FB522C3F0000      mov.l   #byte_3F2C, r5  ; XREF OUT: 0x00003F2C:byte_3F2C
  FFF58131  E015              mov.l   [r1], [r5]
  FFF58133  05B80900          bsr.a   sub_FFF58AEB  ; XREF OUT: 0xFFF58AEB:sub_FFF58AEB
  FFF58137  FB52303F0000      mov.l   #byte_3F30, r5  ; XREF OUT: 0x00003F30:byte_3F30
  FFF5813D  E015              mov.l   [r1], [r5]
loc_FFF5813F:
  ; XREF IN: 0xFFF5810B(Code_Near_Jump)
  FFF5813F  FB62363E0000      mov.l   #byte_3E36, r6  ; XREF OUT: 0x00003E36:byte_3E36
  FFF58145  F466              btst    #6, [r6].b
  FFF58147  2010              beq.b   loc_FFF58157  ; XREF OUT: 0xFFF58157:loc_FFF58157
  FFF58149  F06E              bclr    #6, [r6].b
  FFF5814B  05840900          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF5814F  FB52383F0000      mov.l   #byte_3F38, r5  ; XREF OUT: 0x00003F38:byte_3F38
  FFF58155  E015              mov.l   [r1], [r5]
loc_FFF58157:
  ; XREF IN: 0xFFF58147(Code_Near_Jump)
  FFF58157  F464              btst    #4, [r6].b
  FFF58159  2010              beq.b   loc_FFF58169  ; XREF OUT: 0xFFF58169:loc_FFF58169
  FFF5815B  F06C              bclr    #4, [r6].b
  FFF5815D  05720900          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF58161  FB52483F0000      mov.l   #byte_3F48, r5  ; XREF OUT: 0x00003F48:byte_3F48
  FFF58167  E015              mov.l   [r1], [r5]
loc_FFF58169:
  ; XREF IN: 0xFFF58159(Code_Near_Jump)
  FFF58169  F467              btst    #7, [r6].b
  FFF5816B  2010              beq.b   loc_FFF5817B  ; XREF OUT: 0xFFF5817B:loc_FFF5817B
  FFF5816D  F06F              bclr    #7, [r6].b
  FFF5816F  05600900          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF58173  FB52343F0000      mov.l   #byte_3F34, r5  ; XREF OUT: 0x00003F34:byte_3F34
  FFF58179  E015              mov.l   [r1], [r5]
loc_FFF5817B:
  ; XREF IN: 0xFFF5816B(Code_Near_Jump)
  FFF5817B  F465              btst    #5, [r6].b
  FFF5817D  3AC400            beq.w   loc_FFF58241  ; XREF OUT: 0xFFF58241:loc_FFF58241
  FFF58180  F06D              bclr    #5, [r6].b
  FFF58182  05380900          bsr.a   sub_FFF58ABA  ; XREF OUT: 0xFFF58ABA:sub_FFF58ABA
  FFF58186  FB423C3F0000      mov.l   #byte_3F3C, r4  ; XREF OUT: 0x00003F3C:byte_3F3C
  FFF5818C  E014              mov.l   [r1], [r4]
  FFF5818E  05330900          bsr.a   sub_FFF58AC1  ; XREF OUT: 0xFFF58AC1:sub_FFF58AC1
  FFF58192  FB82403F0000      mov.l   #byte_3F40, r8  ; XREF OUT: 0x00003F40:byte_3F40
  FFF58198  E018              mov.l   [r1], [r8]
  FFF5819A  052E0900          bsr.a   sub_FFF58AC8  ; XREF OUT: 0xFFF58AC8:sub_FFF58AC8
  FFF5819E  FB92443F0000      mov.l   #byte_3F44, r9  ; XREF OUT: 0x00003F44:byte_3F44
  FFF581A4  E019              mov.l   [r1], [r9]
  FFF581A6  FB62BDE80000      mov.l   #byte_E8BD, r6  ; XREF OUT: 0x0000E8BD:byte_E8BD
  FFF581AC  EF61              mov.l   r6, r1
  FFF581AE  754310            mov.l   #10h, r3
  FFF581B1  754220            mov.l   #20h, r2 ; ' '
  FFF581B4  7F88              sstr.b
  FFF581B6  FBA2CDE80000      mov.l   #byte_E8CD, r10  ; XREF OUT: 0x0000E8CD:byte_E8CD
  FFF581BC  EFA1              mov.l   r10, r1
  FFF581BE  754312            mov.l   #12h, r3
  FFF581C1  754220            mov.l   #20h, r2 ; ' '
  FFF581C4  7F88              sstr.b
  FFF581C6  FBB2DFE80000      mov.l   #byte_E8DF, r11  ; XREF OUT: 0x0000E8DF:byte_E8DF
  FFF581CC  EFB1              mov.l   r11, r1
  FFF581CE  754312            mov.l   #12h, r3
  FFF581D1  754220            mov.l   #20h, r2 ; ' '
  FFF581D4  7F88              sstr.b
  FFF581D6  FB423C3F0000      mov.l   #byte_3F3C, r4  ; XREF OUT: 0x00003F3C:byte_3F3C
  FFF581DC  5845              movu.b  [r4], r5
  FFF581DE  6115              cmp     #1, r5
  FFF581E0  210E              bne.b   loc_FFF581EE  ; XREF OUT: 0xFFF581EE:loc_FFF581EE
  FFF581E2  B84A              movu.w  2[r4], r2
  FFF581E4  EF61              mov.l   r6, r1
  FFF581E6  5B22              movu.b  r2, r2
  FFF581E8  05762C00          bsr.a   sub_FFF5AE5E  ; XREF OUT: 0xFFF5AE5E:sub_FFF5AE5E
  FFF581EC  2E0D              bra.b   loc_FFF581F9  ; XREF OUT: 0xFFF581F9:loc_FFF581F9
loc_FFF581EE:
  ; XREF IN: 0xFFF581E0(Code_Near_Jump)
  FFF581EE  6125              cmp     #2, r5
  FFF581F0  19                bne.s   loc_FFF581F9  ; XREF OUT: 0xFFF581F9:loc_FFF581F9
  FFF581F1  B84A              movu.w  2[r4], r2
  FFF581F3  EF61              mov.l   r6, r1
  FFF581F5  05590C00          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
loc_FFF581F9:
  ; XREF IN: 0xFFF581EC(Code_Near_Jump), 0xFFF581F0(Code_Near_Jump)
  FFF581F9  5885              movu.b  [r8], r5
  FFF581FB  6125              cmp     #2, r5
  FFF581FD  211A              bne.b   loc_FFF58217  ; XREF OUT: 0xFFF58217:loc_FFF58217
  FFF581FF  5D8201            movu.w  2[r8], r2
  FFF58202  EFA1              mov.l   r10, r1
  FFF58204  054A0C00          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF58208  598501            movu.b  1[r8], r5
  FFF5820B  6105              cmp     #0, r5
  FFF5820D  12                beq.s   loc_FFF58217  ; XREF OUT: 0xFFF58217:loc_FFF58217
  FFF5820E  EFA1              mov.l   r10, r1
  FFF58210  754212            mov.l   #12h, r2
  FFF58213  05CC5EFF          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF58217:
  ; XREF IN: 0xFFF581FD(Code_Near_Jump), 0xFFF5820D(Code_Near_Jump)
  FFF58217  5895              movu.b  [r9], r5
  FFF58219  6125              cmp     #2, r5
  FFF5821B  211A              bne.b   loc_FFF58235  ; XREF OUT: 0xFFF58235:loc_FFF58235
  FFF5821D  5D9201            movu.w  2[r9], r2
  FFF58220  EFB1              mov.l   r11, r1
  FFF58222  052C0C00          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF58226  599501            movu.b  1[r9], r5
  FFF58229  6105              cmp     #0, r5
  FFF5822B  12                beq.s   loc_FFF58235  ; XREF OUT: 0xFFF58235:loc_FFF58235
  FFF5822C  EFB1              mov.l   r11, r1
  FFF5822E  754212            mov.l   #12h, r2
  FFF58231  05AE5EFF          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF58235:
  ; XREF IN: 0xFFF5821B(Code_Near_Jump), 0xFFF5822B(Code_Near_Jump)
  FFF58235  05BD43FF          bsr.a   sub_FFF4C5F2  ; XREF OUT: 0xFFF4C5F2:sub_FFF4C5F2
  FFF58239  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF5823F  F054              bset    #4, [r5].b
loc_FFF58241:
  ; XREF IN: 0xFFF5817D(Code_Near_Jump)
  FFF58241  F470              btst    #0, [r7].b
  FFF58243  201C              beq.b   loc_FFF5825F  ; XREF OUT: 0xFFF5825F:loc_FFF5825F
  FFF58245  F078              bclr    #0, [r7].b
  FFF58247  05880800          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF5824B  FB52F5E80000      mov.l   #byte_E8F5, r5  ; XREF OUT: 0x0000E8F5:byte_E8F5
  FFF58251  5853              movu.b  [r5], r3
  FFF58253  FB424C3F0000      mov.l   #byte_3F4C, r4  ; XREF OUT: 0x00003F4C:byte_3F4C
  FFF58259  6C23              shll    #2, r3
  FFF5825B  4B34              add     r3, r4
  FFF5825D  E014              mov.l   [r1], [r4]
loc_FFF5825F:
  ; XREF IN: 0xFFF58243(Code_Near_Jump)
  FFF5825F  F57701            btst    #7, 1[r7].b
  FFF58262  201D              beq.b   loc_FFF5827F  ; XREF OUT: 0xFFF5827F:loc_FFF5827F
  FFF58264  F17F01            bclr    #7, 1[r7].b
  FFF58267  05680800          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF5826B  FB52F7E80000      mov.l   #byte_E8F7, r5  ; XREF OUT: 0x0000E8F7:byte_E8F7
  FFF58271  5853              movu.b  [r5], r3
  FFF58273  FB42743F0000      mov.l   #byte_3F74, r4  ; XREF OUT: 0x00003F74:byte_3F74
  FFF58279  6C23              shll    #2, r3
  FFF5827B  4B34              add     r3, r4
  FFF5827D  E014              mov.l   [r1], [r4]
loc_FFF5827F:
  ; XREF IN: 0xFFF58262(Code_Near_Jump)
  FFF5827F  F57601            btst    #6, 1[r7].b
  FFF58282  2011              beq.b   loc_FFF58293  ; XREF OUT: 0xFFF58293:loc_FFF58293
  FFF58284  F17E01            bclr    #6, 1[r7].b
  FFF58287  05480800          bsr.a   sub_FFF58ACF  ; XREF OUT: 0xFFF58ACF:sub_FFF58ACF
  FFF5828B  FB52C43F0000      mov.l   #byte_3FC4, r5  ; XREF OUT: 0x00003FC4:byte_3FC4
  FFF58291  E015              mov.l   [r1], [r5]
loc_FFF58293:
  ; XREF IN: 0xFFF57FDC(Code_Near_Jump), 0xFFF58282(Code_Near_Jump)
  FFF58293  3F6B06            rtsd    #18h, r6-r11
