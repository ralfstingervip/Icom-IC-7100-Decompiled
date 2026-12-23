; ============================================================================
; Function: sub_FFF41F9C
; Address:  0xFFF41F9C - 0xFFF421AB (size=527 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41713 (sub_FFF416F9) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF24F45 (sub_FFF24F45) [Code_Near_Call]
;   -> 0xFFF50685 (sub_FFF50685) [Code_Near_Call]
;   -> 0xFFF5062F (sub_FFF5062F) [Code_Near_Call]
;   -> 0xFFF5065F (sub_FFF5065F) [Code_Near_Call]
;   -> 0xFFF50672 (sub_FFF50672) [Code_Near_Call]
;   -> 0xFFF4265D (sub_FFF4265D) [Code_Near_Call]
;   -> 0xFFF426DA (sub_FFF426DA) [Code_Near_Call]
; ============================================================================

sub_FFF41F9C:
  ; XREF IN: 0xFFF41713(Code_Near_Call)
  FFF41F9C  6E69              pushm   r6-r9
  FFF41F9E  60C0              sub     #0Ch, sp
  FFF41FA0  FBF208370000      mov.l   #byte_3708, r15  ; XREF OUT: 0x00003708:byte_3708
  FFF41FA6  5DF502            movu.w  4[r15], r5
  FFF41FA9  F80500            mov.w   #0, 0Ch+var_C[sp]
  FFF41FAC  FD74850A          div     #0Ah, r5
  FFF41FB0  5F16              movu.w  r1, r6
  FFF41FB2  5F51              movu.w  r5, r1
  FFF41FB4  F10501            bset    #5, 0Ch+var_B[sp].b
  FFF41FB7  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF41FBD  B353              movu.b  0Ch[r5], r3
  FFF41FBF  EF67              mov.l   r6, r7
  FFF41FC1  F10701            bset    #7, 0Ch+var_B[sp].b
  FFF41FC4  6103              cmp     #0, r3
  FFF41FC6  3A9300            beq.w   loc_FFF42059  ; XREF OUT: 0xFFF42059:loc_FFF42059
  FFF41FC9  5C02              movu.w  0Ch+var_C[sp], r2
  FFF41FCB  7E02              not     r2
  FFF41FCD  FC3326            tst     r2, r6
  FFF41FD0  2121              bne.b   loc_FFF41FF1  ; XREF OUT: 0xFFF41FF1:loc_FFF41FF1
  FFF41FD2  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF41FD8  F451              btst    #1, [r5].b
  FFF41FDA  2117              bne.b   loc_FFF41FF1  ; XREF OUT: 0xFFF41FF1:loc_FFF41FF1
  FFF41FDC  F55601            btst    #6, 1[r5].b
  FFF41FDF  2112              bne.b   loc_FFF41FF1  ; XREF OUT: 0xFFF41FF1:loc_FFF41FF1
  FFF41FE1  F450              btst    #0, [r5].b
  FFF41FE3  210E              bne.b   loc_FFF41FF1  ; XREF OUT: 0xFFF41FF1:loc_FFF41FF1
  FFF41FE5  FB4290DA0000      mov.l   #byte_DA90, r4  ; XREF OUT: 0x0000DA90:byte_DA90
  FFF41FEB  5845              movu.b  [r4], r5
  FFF41FED  6105              cmp     #0, r5
  FFF41FEF  216A              bne.b   loc_FFF42059  ; XREF OUT: 0xFFF42059:loc_FFF42059
loc_FFF41FF1:
  ; XREF IN: 0xFFF41FD0(Code_Near_Jump), 0xFFF41FDA(Code_Near_Jump), 0xFFF41FDF(Code_Near_Jump), 0xFFF41FE3(Code_Near_Jump)
  FFF41FF1  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF41FF7  F457              btst    #7, [r5].b
  FFF41FF9  2160              bne.b   loc_FFF42059  ; XREF OUT: 0xFFF42059:loc_FFF42059
  FFF41FFB  FB5224D1F8FF      mov.l   #unk_FFF8D124, r5  ; XREF OUT: 0xFFF8D124:unk_FFF8D124
  FFF42001  FB9287DA0000      mov.l   #byte_DA87, r9  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF42007  FED352            movu.w  [r3, r5], r2
  FFF4200A  5895              movu.b  [r9], r5
  FFF4200C  6105              cmp     #0, r5
  FFF4200E  210C              bne.b   loc_FFF4201A  ; XREF OUT: 0xFFF4201A:loc_FFF4201A
  FFF42010  F899FF01          mov.w   #1FFh, [r9]
  FFF42014  F9F50200          mov.w   #0, 4[r15]
  FFF42018  2E4E              bra.b   loc_FFF42066  ; XREF OUT: 0xFFF42066:loc_FFF42066
loc_FFF4201A:
  ; XREF IN: 0xFFF4200E(Code_Near_Jump)
  FFF4201A  6125              cmp     #2, r5
  FFF4201C  2039              beq.b   loc_FFF42055  ; XREF OUT: 0xFFF42055:loc_FFF42055
  FFF4201E  4721              cmp     r2, r1
  FFF42020  2835              bge.b   loc_FFF42055  ; XREF OUT: 0xFFF42055:loc_FFF42055
  FFF42022  7125F6            add     #-0Ah, r2, r5
  FFF42025  4751              cmp     r5, r1
  FFF42027  293F              blt.b   loc_FFF42066  ; XREF OUT: 0xFFF42066:loc_FFF42066
  FFF42029  FF0412            sub     r1, r2, r4
  FFF4202C  459401            cmp     1[r9], r4
  FFF4202F  2037              beq.b   loc_FFF42066  ; XREF OUT: 0xFFF42066:loc_FFF42066
  FFF42031  4312              sub     r1, r2
  FFF42033  C79201            mov.b   r2, 1[r9]
  FFF42036  754112            mov.l   #12h, r1
  FFF42039  05973BFC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF4203D  599501            movu.b  1[r9], r5
  FFF42040  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF42046  62C5              add     #0Ch, r5
  FFF42048  C345              mov.b   r5, [r4]
  FFF4204A  754278            mov.l   #78h, r2 ; 'x'
  FFF4204D  6651              mov.l   #5, r1
  FFF4204F  05902EFE          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF42053  2E13              bra.b   loc_FFF42066  ; XREF OUT: 0xFFF42066:loc_FFF42066
loc_FFF42055:
  ; XREF IN: 0xFFF4201C(Code_Near_Jump), 0xFFF42020(Code_Near_Jump)
  FFF42055  F89402            mov.b   #2, [r9]
  FFF42058  0A                bra.s   loc_FFF42062  ; XREF OUT: 0xFFF42062:loc_FFF42062
loc_FFF42059:
  ; XREF IN: 0xFFF41FC6(Code_Near_Jump), 0xFFF41FEF(Code_Near_Jump), 0xFFF41FF9(Code_Near_Jump)
  FFF42059  FB9287DA0000      mov.l   #byte_DA87, r9  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF4205F  F89500            mov.w   #0, [r9]
loc_FFF42062:
  ; XREF IN: 0xFFF42058(Code_Near_Jump)
  FFF42062  05E32EFE          bsr.a   sub_FFF24F45  ; XREF OUT: 0xFFF24F45:sub_FFF24F45
loc_FFF42066:
  ; XREF IN: 0xFFF42018(Code_Near_Jump), 0xFFF42027(Code_Near_Jump), 0xFFF4202F(Code_Near_Jump), 0xFFF42053(Code_Near_Jump)
  FFF42066  3D0200            mov.w   #0, 0Ch+var_8[sp]
  FFF42069  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4206F  F10705            bset    #7, 0Ch+var_7[sp].b
  FFF42072  F447              btst    #7, [r4].b
  FFF42074  3BED00            bne.w   loc_FFF42161  ; XREF OUT: 0xFFF42161:loc_FFF42161
  FFF42077  FB32AED50000      mov.l   #byte_D5AE, r3  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF4207D  5833              movu.b  [r3], r3
  FFF4207F  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF42085  751324            mul     #24h, r3 ; '$'
  FFF42088  4B23              add     r2, r3
  FFF4208A  B133              movu.b  4[r3], r3
  FFF4208C  64F3              and     #0Fh, r3
  FFF4208E  6183              cmp     #8, r3
  FFF42090  3BD100            bne.w   loc_FFF42161  ; XREF OUT: 0xFFF42161:loc_FFF42161
  FFF42093  B12D              movu.b  5[r2], r5
  FFF42095  6DD5              shll    #1Dh, r5
  FFF42097  69E5              shlr    #1Eh, r5
  FFF42099  5B53              movu.b  r5, r3
  FFF4209B  6103              cmp     #0, r3
  FFF4209D  3AC400            beq.w   loc_FFF42161  ; XREF OUT: 0xFFF42161:loc_FFF42161
  FFF420A0  F446              btst    #6, [r4].b
  FFF420A2  3BBF00            bne.w   loc_FFF42161  ; XREF OUT: 0xFFF42161:loc_FFF42161
  FFF420A5  5895              movu.b  [r9], r5
  FFF420A7  6125              cmp     #2, r5
  FFF420A9  3AB800            beq.w   loc_FFF42161  ; XREF OUT: 0xFFF42161:loc_FFF42161
  FFF420AC  B882              movu.w  0Ch+var_8[sp], r2
  FFF420AE  FB82C8E90000      mov.l   #byte_E9C8, r8  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF420B4  7E02              not     r2
  FFF420B6  5883              movu.b  [r8], r3
  FFF420B8  FC3326            tst     r2, r6
  FFF420BB  2134              bne.b   loc_FFF420EF  ; XREF OUT: 0xFFF420EF:loc_FFF420EF
  FFF420BD  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF420C3  F451              btst    #1, [r5].b
  FFF420C5  212A              bne.b   loc_FFF420EF  ; XREF OUT: 0xFFF420EF:loc_FFF420EF
  FFF420C7  F55601            btst    #6, 1[r5].b
  FFF420CA  2125              bne.b   loc_FFF420EF  ; XREF OUT: 0xFFF420EF:loc_FFF420EF
  FFF420CC  F450              btst    #0, [r5].b
  FFF420CE  2121              bne.b   loc_FFF420EF  ; XREF OUT: 0xFFF420EF:loc_FFF420EF
  FFF420D0  FB4290DA0000      mov.l   #byte_DA90, r4  ; XREF OUT: 0x0000DA90:byte_DA90
  FFF420D6  5845              movu.b  [r4], r5
  FFF420D8  6105              cmp     #0, r5
  FFF420DA  2015              beq.b   loc_FFF420EF  ; XREF OUT: 0xFFF420EF:loc_FFF420EF
  FFF420DC  6133              cmp     #3, r3
  FFF420DE  17                beq.s   loc_FFF420E5  ; XREF OUT: 0xFFF420E5:loc_FFF420E5
  FFF420DF  05A6E500          bsr.a   sub_FFF50685  ; XREF OUT: 0xFFF50685:sub_FFF50685
  FFF420E3  5883              movu.b  [r8], r3
loc_FFF420E5:
  ; XREF IN: 0xFFF420DE(Code_Near_Jump)
  FFF420E5  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF420EB  F05F              bclr    #7, [r5].b
  FFF420ED  2E54              bra.b   loc_FFF42141  ; XREF OUT: 0xFFF42141:loc_FFF42141
loc_FFF420EF:
  ; XREF IN: 0xFFF420BB(Code_Near_Jump), 0xFFF420C5(Code_Near_Jump), 0xFFF420CA(Code_Near_Jump), 0xFFF420CE(Code_Near_Jump), 0xFFF420DA(Code_Near_Jump)
  FFF420EF  6133              cmp     #3, r3
  FFF420F1  2111              bne.b   loc_FFF42102  ; XREF OUT: 0xFFF42102:loc_FFF42102
  FFF420F3  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF420F9  F457              btst    #7, [r5].b
  FFF420FB  1F                bne.s   loc_FFF42102  ; XREF OUT: 0xFFF42102:loc_FFF42102
  FFF420FC  0533E500          bsr.a   sub_FFF5062F  ; XREF OUT: 0xFFF5062F:sub_FFF5062F
  FFF42100  5883              movu.b  [r8], r3
loc_FFF42102:
  ; XREF IN: 0xFFF420F1(Code_Near_Jump), 0xFFF420FB(Code_Near_Jump)
  FFF42102  6103              cmp     #0, r3
  FFF42104  1F                bne.s   loc_FFF4210B  ; XREF OUT: 0xFFF4210B:loc_FFF4210B
  FFF42105  052AE500          bsr.a   sub_FFF5062F  ; XREF OUT: 0xFFF5062F:sub_FFF5062F
  FFF42109  2E36              bra.b   loc_FFF4213F  ; XREF OUT: 0xFFF4213F:loc_FFF4213F
loc_FFF4210B:
  ; XREF IN: 0xFFF42104(Code_Near_Jump)
  FFF4210B  FB52C83F0000      mov.l   #byte_3FC8, r5  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF42111  5C55              movu.w  [r5], r5
  FFF42113  6105              cmp     #0, r5
  FFF42115  212C              bne.b   loc_FFF42141  ; XREF OUT: 0xFFF42141:loc_FFF42141
  FFF42117  6113              cmp     #1, r3
  FFF42119  210F              bne.b   loc_FFF42128  ; XREF OUT: 0xFFF42128:loc_FFF42128
  FFF4211B  0544E500          bsr.a   sub_FFF5065F  ; XREF OUT: 0xFFF5065F:sub_FFF5065F
  FFF4211F  754119            mov.l   #19h, r1
  FFF42122  05AE3AFC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF42126  2E19              bra.b   loc_FFF4213F  ; XREF OUT: 0xFFF4213F:loc_FFF4213F
loc_FFF42128:
  ; XREF IN: 0xFFF42119(Code_Near_Jump)
  FFF42128  6123              cmp     #2, r3
  FFF4212A  2117              bne.b   loc_FFF42141  ; XREF OUT: 0xFFF42141:loc_FFF42141
  FFF4212C  0546E500          bsr.a   sub_FFF50672  ; XREF OUT: 0xFFF50672:sub_FFF50672
  FFF42130  75411A            mov.l   #1Ah, r1
  FFF42133  059D3AFC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF42137  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF4213D  F057              bset    #7, [r5].b
loc_FFF4213F:
  ; XREF IN: 0xFFF42109(Code_Near_Jump), 0xFFF42126(Code_Near_Jump)
  FFF4213F  5883              movu.b  [r8], r3
loc_FFF42141:
  ; XREF IN: 0xFFF420ED(Code_Near_Jump), 0xFFF42115(Code_Near_Jump), 0xFFF4212A(Code_Near_Jump)
  FFF42141  6133              cmp     #3, r3
  FFF42143  212A              bne.b   loc_FFF4216D  ; XREF OUT: 0xFFF4216D:loc_FFF4216D
  FFF42145  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF4214B  F457              btst    #7, [r5].b
  FFF4214D  2120              bne.b   loc_FFF4216D  ; XREF OUT: 0xFFF4216D:loc_FFF4216D
  FFF4214F  FB52C83F0000      mov.l   #byte_3FC8, r5  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF42155  5C55              movu.w  [r5], r5
  FFF42157  6105              cmp     #0, r5
  FFF42159  2114              bne.b   loc_FFF4216D  ; XREF OUT: 0xFFF4216D:loc_FFF4216D
  FFF4215B  052AE500          bsr.a   sub_FFF50685  ; XREF OUT: 0xFFF50685:sub_FFF50685
  FFF4215F  2E0E              bra.b   loc_FFF4216D  ; XREF OUT: 0xFFF4216D:loc_FFF4216D
loc_FFF42161:
  ; XREF IN: 0xFFF42074(Code_Near_Jump), 0xFFF42090(Code_Near_Jump), 0xFFF4209D(Code_Near_Jump), 0xFFF420A2(Code_Near_Jump), 0xFFF420A9(Code_Near_Jump)
  FFF42161  0524E500          bsr.a   sub_FFF50685  ; XREF OUT: 0xFFF50685:sub_FFF50685
  FFF42165  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF4216B  F05F              bclr    #7, [r5].b
loc_FFF4216D:
  ; XREF IN: 0xFFF42143(Code_Near_Jump), 0xFFF4214D(Code_Near_Jump), 0xFFF42159(Code_Near_Jump), 0xFFF4215F(Code_Near_Jump)
  FFF4216D  3D0400            mov.w   #0, 0Ch+var_4[sp]
  FFF42170  F10008            bset    #0, 0Ch+var_4[sp].b
  FFF42173  F10709            bset    #7, 0Ch+var_3[sp].b
  FFF42176  F10108            bset    #1, 0Ch+var_4[sp].b
  FFF42179  F10609            bset    #6, 0Ch+var_3[sp].b
  FFF4217C  F10509            bset    #5, 0Ch+var_3[sp].b
  FFF4217F  5895              movu.b  [r9], r5
  FFF42181  F10309            bset    #3, 0Ch+var_3[sp].b
  FFF42184  6125              cmp     #2, r5
  FFF42186  200C              beq.b   loc_FFF42192  ; XREF OUT: 0xFFF42192:loc_FFF42192
  FFF42188  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF4218E  F457              btst    #7, [r5].b
  FFF42190  2016              beq.b   loc_FFF421A6  ; XREF OUT: 0xFFF421A6:loc_FFF421A6
loc_FFF42192:
  ; XREF IN: 0xFFF42186(Code_Near_Jump)
  FFF42192  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF42198  F05D              bclr    #5, [r5].b
  FFF4219A  06D10704          and     0Ch+var_4[sp].uw, r7
  FFF4219E  05BF0400          bsr.a   sub_FFF4265D  ; XREF OUT: 0xFFF4265D:sub_FFF4265D
  FFF421A2  05380500          bsr.a   sub_FFF426DA  ; XREF OUT: 0xFFF426DA:sub_FFF426DA
loc_FFF421A6:
  ; XREF IN: 0xFFF42190(Code_Near_Jump)
  FFF421A6  5F71              movu.w  r7, r1
  FFF421A8  3F6907            rtsd    #1Ch, r6-r9
