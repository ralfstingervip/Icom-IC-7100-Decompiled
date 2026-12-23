; ============================================================================
; Function: sub_FFF27959
; Address:  0xFFF27959 - 0xFFF27A65 (size=268 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF26863 (sub_FFF2685D) [Code_Near_Jump]
;   <- 0xFFF27AFB (sub_FFF27A65) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF2677D (sub_FFF2677D) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9E8C4: '280k'
;   0xFFF9E8C9: '   0 '
; ============================================================================

sub_FFF27959:
  ; XREF IN: 0xFFF26863(Code_Near_Jump), 0xFFF27AFB(Code_Near_Call)
  FFF27959  6E68              pushm   r6-r8
  FFF2795B  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF27961  EF16              mov.l   r1, r6
  FFF27963  B241              movu.b  8[r4], r1
  FFF27965  F54709            btst    #7, 9[r4].b
  FFF27968  FCDB22            scgeu.l r2
  FFF2796B  64F1              and     #0Fh, r1
  FFF2796D  051A6BFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF27971  EF17              mov.l   r1, r7
  FFF27973  6171              cmp     #7, r1
  FFF27975  3ABF00            beq.w   loc_FFF27A34  ; XREF OUT: 0xFFF27A34:loc_FFF27A34
  FFF27978  FB8262340000      mov.l   #byte_3462, r8  ; XREF OUT: 0x00003462:byte_3462
  FFF2797E  5D810B            movu.w  16h[r8], r1
  FFF27981  716205            add     #5, r6, r2
  FFF27984  6603              mov.l   #0, r3
  FFF27986  39F7ED            bsr.w   sub_FFF2677D  ; XREF OUT: 0xFFF2677D:sub_FFF2677D
  FFF27989  598304            movu.b  4[r8], r3
  FFF2798C  CD8106            mov.b   6[r8], r1
  FFF2798F  716209            add     #9, r6, r2
  FFF27992  FF3513            mul     r1, r3, r5
  FFF27995  DD810D            mov.w   1Ah[r8], r1
  FFF27998  6623              mov.l   #2, r3
  FFF2799A  4351              sub     r5, r1
  FFF2799C  39E1ED            bsr.w   sub_FFF2677D  ; XREF OUT: 0xFFF2677D:sub_FFF2677D
  FFF2799F  5885              movu.b  [r8], r5
  FFF279A1  660F              mov.l   #0, r15
  FFF279A3  6613              mov.l   #1, r3
  FFF279A5  6105              cmp     #0, r5
  FFF279A7  13                beq.s   loc_FFF279AA  ; XREF OUT: 0xFFF279AA:loc_FFF279AA
  FFF279A8  6603              mov.l   #0, r3
loc_FFF279AA:
  ; XREF IN: 0xFFF279A7(Code_Near_Jump)
  FFF279AA  7C03              btst    #0, r3
  FFF279AC  FCFC62            bmgeu   #7, [r6].b
  FFF279AF  5885              movu.b  [r8], r5
  FFF279B1  5D8101            movu.w  2[r8], r1
  FFF279B4  6105              cmp     #0, r5
  FFF279B6  2024              beq.b   loc_FFF279DA  ; XREF OUT: 0xFFF279DA:loc_FFF279DA
  FFF279B8  6147              cmp     #4, r7
  FFF279BA  2020              beq.b   loc_FFF279DA  ; XREF OUT: 0xFFF279DA:loc_FFF279DA
  FFF279BC  7601F401          cmp     #1F4h, r1
  FFF279C0  2A0C              bgt.b   loc_FFF279CC  ; XREF OUT: 0xFFF279CC:loc_FFF279CC
  FFF279C2  754332            mov.l   #32h, r3 ; '2'
  FFF279C5  75422D            mov.l   #2Dh, r2 ; '-'
  FFF279C8  661F              mov.l   #1, r15
  FFF279CA  2E17              bra.b   loc_FFF279E1  ; XREF OUT: 0xFFF279E1:loc_FFF279E1
loc_FFF279CC:
  ; XREF IN: 0xFFF279C0(Code_Near_Jump)
  FFF279CC  754396            mov.l   #-6Ah, r3
  FFF279CF  754249            mov.l   #49h, r2 ; 'I'
  FFF279D2  6137              cmp     #3, r7
  FFF279D4  210D              bne.b   loc_FFF279E1  ; XREF OUT: 0xFFF279E1:loc_FFF279E1
  FFF279D6  754239            mov.l   #39h, r2 ; '9'
  FFF279D9  08                bra.s   loc_FFF279E1  ; XREF OUT: 0xFFF279E1:loc_FFF279E1
loc_FFF279DA:
  ; XREF IN: 0xFFF279B6(Code_Near_Jump), 0xFFF279BA(Code_Near_Jump)
  FFF279DA  FB3A5802          mov.l   #258h, r3
  FFF279DE  754235            mov.l   #35h, r2 ; '5'
loc_FFF279E1:
  ; XREF IN: 0xFFF279CA(Code_Near_Jump), 0xFFF279D4(Code_Near_Jump), 0xFFF279D9(Code_Near_Jump)
  FFF279E1  FC2331            div     r3, r1
  FFF279E4  7801              bset    #0, r1
  FFF279E6  80E1              mov.b   r1, 2[r6]
  FFF279E8  DD8107            mov.w   0Eh[r8], r1
  FFF279EB  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF279F1  FC2331            div     r3, r1
  FFF279F4  80E9              mov.b   r1, 3[r6]
  FFF279F6  DD8108            mov.w   10h[r8], r1
  FFF279F9  FC2331            div     r3, r1
  FFF279FC  8161              mov.b   r1, 4[r6]
  FFF279FE  FB32A9D50000      mov.l   #byte_D5A9, r3  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF27A04  F436              btst    #6, [r3].b
  FFF27A06  FCF862            bmgeu   #6, [r6].b
  FFF27A09  806A              mov.b   r2, 1[r6]
  FFF27A0B  7C0F              btst    #0, r15
  FFF27A0D  FCF462            bmgeu   #5, [r6].b
  FFF27A10  F54707            btst    #7, 7[r4].b
  FFF27A13  2117              bne.b   loc_FFF27A2A  ; XREF OUT: 0xFFF27A2A:loc_FFF27A2A
  FFF27A15  5885              movu.b  [r8], r5
  FFF27A17  6105              cmp     #0, r5
  FFF27A19  2011              beq.b   loc_FFF27A2A  ; XREF OUT: 0xFFF27A2A:loc_FFF27A2A
  FFF27A1B  CD850A            mov.b   0Ah[r8], r5
  FFF27A1E  6105              cmp     #0, r5
  FFF27A20  1F                bne.s   loc_FFF27A27  ; XREF OUT: 0xFFF27A27:loc_FFF27A27
  FFF27A21  CD850B            mov.b   0Bh[r8], r5
  FFF27A24  6105              cmp     #0, r5
  FFF27A26  14                beq.s   loc_FFF27A2A  ; XREF OUT: 0xFFF27A2A:loc_FFF27A2A
loc_FFF27A27:
  ; XREF IN: 0xFFF27A20(Code_Near_Jump)
  FFF27A27  6614              mov.l   #1, r4
  FFF27A29  0B                bra.s   loc_FFF27A2C  ; XREF OUT: 0xFFF27A2C:loc_FFF27A2C
loc_FFF27A2A:
  ; XREF IN: 0xFFF27A13(Code_Near_Jump), 0xFFF27A19(Code_Near_Jump), 0xFFF27A26(Code_Near_Jump)
  FFF27A2A  6604              mov.l   #0, r4
loc_FFF27A2C:
  ; XREF IN: 0xFFF27A29(Code_Near_Jump)
  FFF27A2C  7C04              btst    #0, r4
  FFF27A2E  FCF062            bmgeu   #4, [r6].b
  FFF27A31  3F6803            rtsd    #0Ch, r6-r8
loc_FFF27A34:
  ; XREF IN: 0xFFF27975(Code_Near_Jump)
  FFF27A34  FB22C4E8F9FF      mov.l   #a280k, r2; "280k"  ; XREF OUT: 0xFFF9E8C4:a280k
  FFF27A3A  716105            add     #5, r6, r1
  FFF27A3D  05CA30FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27A41  FB22C9E8F9FF      mov.l   #asc_FFF9E8C9, r2; "   0 "  ; XREF OUT: 0xFFF9E8C9:asc_FFF9E8C9
  FFF27A47  716109            add     #9, r6, r1
  FFF27A4A  05BD30FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27A4E  3C6225            mov.b   #25h, 2[r6] ; '%'
  FFF27A51  3C6143            mov.b   #43h, 1[r6] ; 'C'
  FFF27A54  3C6300            mov.b   #0, 3[r6]
  FFF27A57  3C6400            mov.b   #0, 4[r6]
  FFF27A5A  F067              bset    #7, [r6].b
  FFF27A5C  F06E              bclr    #6, [r6].b
  FFF27A5E  F06D              bclr    #5, [r6].b
  FFF27A60  F06C              bclr    #4, [r6].b
  FFF27A62  3F6803            rtsd    #0Ch, r6-r8
