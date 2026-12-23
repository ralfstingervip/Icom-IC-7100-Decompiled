; ============================================================================
; Function: sub_FFF288CC
; Address:  0xFFF288CC - 0xFFF28A97 (size=459 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2500B (sub_FFF24FE3) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF2884A (sub_FFF2884A) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF2873B (sub_FFF2873B) [Code_Near_Call]
;   -> 0xFFF26956 (sub_FFF26956) [Code_Near_Call]
;   -> 0xFFF2571E (sub_FFF2571E) [Code_Near_Call]
;   -> 0xFFF2652E (sub_FFF2652E) [Code_Near_Call]
;   -> 0xFFF266AD (sub_FFF266AD) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
;   -> 0xFFF284F7 (sub_FFF284F7) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF281D3 (sub_FFF281D3) [Code_Near_Call]
;   -> 0xFFF268D9 (sub_FFF268D9) [Code_Near_Call]
;   -> 0xFFF268CD (sub_FFF268CD) [Code_Near_Call]
;   -> 0xFFF26811 (sub_FFF26811) [Code_Near_Call]
; ============================================================================

sub_FFF288CC:
  ; XREF IN: 0xFFF2500B(Code_Near_Call)
  FFF288CC  6E6A              pushm   r6-r10
  FFF288CE  6606              mov.l   #0, r6
  FFF288D0  5B19              movu.b  r1, r9
  FFF288D2  FB12F9B10000      mov.l   #byte_B1F9, r1  ; XREF OUT: 0x0000B1F9:byte_B1F9
  FFF288D8  FB3A0901          mov.l   #109h, r3
  FFF288DC  EF62              mov.l   r6, r2
  FFF288DE  7F88              sstr.b
  FFF288E0  FB1202B30000      mov.l   #byte_B302, r1  ; XREF OUT: 0x0000B302:byte_B302
  FFF288E6  FB3A3801          mov.l   #138h, r3
  FFF288EA  EF62              mov.l   r6, r2
  FFF288EC  7F88              sstr.b
  FFF288EE  FB123AB40000      mov.l   #byte_B43A, r1  ; XREF OUT: 0x0000B43A:byte_B43A
  FFF288F4  FB3A2A01          mov.l   #12Ah, r3
  FFF288F8  EF62              mov.l   r6, r2
  FFF288FA  7F88              sstr.b
  FFF288FC  FB1264B50000      mov.l   #byte_B564, r1  ; XREF OUT: 0x0000B564:byte_B564
  FFF28902  754339            mov.l   #39h, r3 ; '9'
  FFF28905  EF62              mov.l   r6, r2
  FFF28907  7F88              sstr.b
  FFF28909  FBA2F7B10000      mov.l   #byte_B1F7, r10  ; XREF OUT: 0x0000B1F7:byte_B1F7
  FFF2890F  FB8205AF0000      mov.l   #byte_AF05, r8  ; XREF OUT: 0x0000AF05:byte_AF05
  FFF28915  F8A401            mov.b   #1, [r10]
  FFF28918  EF82              mov.l   r8, r2
  FFF2891A  FB120FB20000      mov.l   #byte_B20F, r1  ; XREF OUT: 0x0000B20F:byte_B20F
  FFF28920  392AFF            bsr.w   sub_FFF2884A  ; XREF OUT: 0xFFF2884A:sub_FFF2884A
  FFF28923  718204            add     #4, r8, r2
  FFF28926  FB1213B20000      mov.l   #byte_B213, r1  ; XREF OUT: 0x0000B213:byte_B213
  FFF2892C  391EFF            bsr.w   sub_FFF2884A  ; XREF OUT: 0xFFF2884A:sub_FFF2884A
  FFF2892F  71820C            add     #0Ch, r8, r2
  FFF28932  FB123BB40000      mov.l   #byte_B43B, r1  ; XREF OUT: 0x0000B43B:byte_B43B
  FFF28938  3912FF            bsr.w   sub_FFF2884A  ; XREF OUT: 0xFFF2884A:sub_FFF2884A
  FFF2893B  718210            add     #10h, r8, r2
  FFF2893E  FB1274B50000      mov.l   #byte_B574, r1  ; XREF OUT: 0x0000B574:byte_B574
  FFF28944  3906FF            bsr.w   sub_FFF2884A  ; XREF OUT: 0xFFF2884A:sub_FFF2884A
  FFF28947  FB72C2C0F9FF      mov.l   #(aAutoRepeaterSe+1CEh), r7; ""  ; XREF OUT: 0xFFF9C0C2
  FFF2894D  05D43400          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF28951  FEC174            movu.b  [r1, r7], r4
  FFF28954  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2895A  7C04              btst    #0, r4
  FFF2895C  FCFD5209          bmgeu   #7, 9[r5].b
  FFF28960  051B3500          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF28964  FEC173            movu.b  [r1, r7], r3
  FFF28967  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2896D  7C03              btst    #0, r3
  FFF2896F  FCF95209          bmgeu   #6, 9[r5].b
  FFF28973  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF28979  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF2897F  F5307D            btst    #0, 7Dh[r3].b
  FFF28982  FCF15209          bmgeu   #4, 9[r5].b
  FFF28986  5845              movu.b  [r4], r5
  FFF28988  6145              cmp     #4, r5
  FFF2898A  1E                bne.s   loc_FFF28990  ; XREF OUT: 0xFFF28990:loc_FFF28990
  FFF2898B  39B0FD            bsr.w   sub_FFF2873B  ; XREF OUT: 0xFFF2873B:sub_FFF2873B
  FFF2898E  2E3A              bra.b   loc_FFF289C8  ; XREF OUT: 0xFFF289C8:loc_FFF289C8
loc_FFF28990:
  ; XREF IN: 0xFFF2898A(Code_Near_Jump)
  FFF28990  6109              cmp     #0, r9
  FFF28992  10                beq.s   loc_FFF2899A  ; XREF OUT: 0xFFF2899A:loc_FFF2899A
  FFF28993  EF91              mov.l   r9, r1
  FFF28995  39C1DF            bsr.w   sub_FFF26956  ; XREF OUT: 0xFFF26956:sub_FFF26956
  FFF28998  2E2E              bra.b   loc_FFF289C6  ; XREF OUT: 0xFFF289C6:loc_FFF289C6
loc_FFF2899A:
  ; XREF IN: 0xFFF28992(Code_Near_Jump)
  FFF2899A  FB3202D60000      mov.l   #byte_D602, r3  ; XREF OUT: 0x0000D602:byte_D602
  FFF289A0  5834              movu.b  [r3], r4
  FFF289A2  6104              cmp     #0, r4
  FFF289A4  16                beq.s   loc_FFF289AA  ; XREF OUT: 0xFFF289AA:loc_FFF289AA
  FFF289A5  3979CD            bsr.w   sub_FFF2571E  ; XREF OUT: 0xFFF2571E:sub_FFF2571E
  FFF289A8  2E1E              bra.b   loc_FFF289C6  ; XREF OUT: 0xFFF289C6:loc_FFF289C6
loc_FFF289AA:
  ; XREF IN: 0xFFF289A4(Code_Near_Jump)
  FFF289AA  6115              cmp     #1, r5
  FFF289AC  213E              bne.b   loc_FFF289EA  ; XREF OUT: 0xFFF289EA:loc_FFF289EA
  FFF289AE  6602              mov.l   #0, r2
  FFF289B0  EF21              mov.l   r2, r1
  FFF289B2  397CDB            bsr.w   sub_FFF2652E  ; XREF OUT: 0xFFF2652E:sub_FFF2652E
  FFF289B5  39F8DC            bsr.w   sub_FFF266AD  ; XREF OUT: 0xFFF266AD:sub_FFF266AD
  FFF289B8  FB2287B20000      mov.l   #byte_B287, r2  ; XREF OUT: 0x0000B287:byte_B287
  FFF289BE  6611              mov.l   #1, r1
  FFF289C0  395FC6            bsr.w   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF289C3  3934FB            bsr.w   sub_FFF284F7  ; XREF OUT: 0xFFF284F7:sub_FFF284F7
loc_FFF289C6:
  ; XREF IN: 0xFFF28998(Code_Near_Jump), 0xFFF289A8(Code_Near_Jump)
  FFF289C6  6626              mov.l   #2, r6
loc_FFF289C8:
  ; XREF IN: 0xFFF2898E(Code_Near_Jump)
  FFF289C8  6126              cmp     #2, r6
  FFF289CA  3BCA00            bne.w   loc_FFF28A94  ; XREF OUT: 0xFFF28A94:loc_FFF28A94
  FFF289CD  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF289D3  5845              movu.b  [r4], r5
  FFF289D5  6155              cmp     #5, r5
  FFF289D7  3BBD00            bne.w   loc_FFF28A94  ; XREF OUT: 0xFFF28A94:loc_FFF28A94
  FFF289DA  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF289E0  5845              movu.b  [r4], r5
  FFF289E2  61B5              cmp     #0Bh, r5
  FFF289E4  3AAD00            beq.w   loc_FFF28A91  ; XREF OUT: 0xFFF28A91:loc_FFF28A91
  FFF289E7  38AD00            bra.w   loc_FFF28A94  ; XREF OUT: 0xFFF28A94:loc_FFF28A94
loc_FFF289EA:
  ; XREF IN: 0xFFF289AC(Code_Near_Jump)
  FFF289EA  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF289F0  5DF305            movu.w  0Ah[r15], r3
  FFF289F3  755324            cmp     #24h, r3 ; '$'
  FFF289F6  2B05              ble.b   loc_FFF289FB  ; XREF OUT: 0xFFF289FB:loc_FFF289FB
  FFF289F8  387E00            bra.w   loc_FFF28A76  ; XREF OUT: 0xFFF28A76:loc_FFF28A76
loc_FFF289FB:
  ; XREF IN: 0xFFF289F6(Code_Near_Jump)
  FFF289FB  05AFAB01          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF289FF  FB5282B90000      mov.l   #byte_B982, r5  ; XREF OUT: 0x0000B982:byte_B982
  FFF28A05  EF12              mov.l   r1, r2
  FFF28A07  5A51B105          movu.b  5B1h[r5], r1
  FFF28A0B  FB621047F8FF      mov.l   #unk_FFF84710, r6  ; XREF OUT: 0xFFF84710:unk_FFF84710
  FFF28A11  391DDB            bsr.w   sub_FFF2652E  ; XREF OUT: 0xFFF2652E:sub_FFF2652E
  FFF28A14  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF28A1A  5DF405            movu.w  0Ah[r15], r4
  FFF28A1D  EF45              mov.l   r4, r5
  FFF28A1F  75151C            mul     #1Ch, r5
  FFF28A22  4B56              add     r5, r6
  FFF28A24  F56701            btst    #7, 1[r6].b
  FFF28A27  201E              beq.b   loc_FFF28A45  ; XREF OUT: 0xFFF28A45:loc_FFF28A45
  FFF28A29  C46A03            mov.b   [r6], 3[r10]
  FFF28A2C  6164              cmp     #6, r4
  FFF28A2E  16                beq.s   loc_FFF28A34  ; XREF OUT: 0xFFF28A34:loc_FFF28A34
  FFF28A2F  6174              cmp     #7, r4
  FFF28A31  12                beq.s   loc_FFF28A3B  ; XREF OUT: 0xFFF28A3B:loc_FFF28A3B
  FFF28A32  2E40              bra.b   loc_FFF28A72  ; XREF OUT: 0xFFF28A72:loc_FFF28A72
loc_FFF28A34:
  ; XREF IN: 0xFFF28A2E(Code_Near_Jump)
  FFF28A34  FB2222B20000      mov.l   #byte_B222, r2  ; XREF OUT: 0x0000B222:byte_B222
  FFF28A3A  0F                bra.s   loc_FFF28A41  ; XREF OUT: 0xFFF28A41:loc_FFF28A41
loc_FFF28A3B:
  ; XREF IN: 0xFFF28A31(Code_Near_Jump)
  FFF28A3B  FB2222B20000      mov.l   #byte_B222, r2  ; XREF OUT: 0x0000B222:byte_B222
loc_FFF28A41:
  ; XREF IN: 0xFFF28A3A(Code_Near_Jump)
  FFF28A41  6601              mov.l   #0, r1
  FFF28A43  2E2C              bra.b   loc_FFF28A6F  ; XREF OUT: 0xFFF28A6F:loc_FFF28A6F
loc_FFF28A45:
  ; XREF IN: 0xFFF28A27(Code_Near_Jump)
  FFF28A45  718208            add     #8, r8, r2
  FFF28A48  FB1289B20000      mov.l   #byte_B289, r1  ; XREF OUT: 0x0000B289:byte_B289
  FFF28A4E  39FCFD            bsr.w   sub_FFF2884A  ; XREF OUT: 0xFFF2884A:sub_FFF2884A
  FFF28A51  C46A91            mov.b   [r6], 91h[r10]
  FFF28A54  397FF7            bsr.w   sub_FFF281D3  ; XREF OUT: 0xFFF281D3:sub_FFF281D3
  FFF28A57  F56601            btst    #6, 1[r6].b
  FFF28A5A  14                beq.s   loc_FFF28A5E  ; XREF OUT: 0xFFF28A5E:loc_FFF28A5E
  FFF28A5B  3952DC            bsr.w   sub_FFF266AD  ; XREF OUT: 0xFFF266AD:sub_FFF266AD
loc_FFF28A5E:
  ; XREF IN: 0xFFF28A5A(Code_Near_Jump)
  FFF28A5E  B06D              movu.b  1[r6], r5
  FFF28A60  FB2287B20000      mov.l   #byte_B287, r2  ; XREF OUT: 0x0000B287:byte_B287
  FFF28A66  6DA5              shll    #1Ah, r5
  FFF28A68  69E5              shlr    #1Eh, r5
  FFF28A6A  C7A596            mov.b   r5, 96h[r10]
  FFF28A6D  6611              mov.l   #1, r1
loc_FFF28A6F:
  ; XREF IN: 0xFFF28A43(Code_Near_Jump)
  FFF28A6F  39B0C5            bsr.w   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
loc_FFF28A72:
  ; XREF IN: 0xFFF28A32(Code_Near_Jump)
  FFF28A72  A9E5              mov.l   18h[r6], r5
  FFF28A74  2E15              bra.b   loc_FFF28A89  ; XREF OUT: 0xFFF28A89:loc_FFF28A89
loc_FFF28A76:
  ; XREF IN: 0xFFF289F8(Code_Near_Jump)
  FFF28A76  7135DB            add     #-25h, r3, r5
  FFF28A79  FB42B417F8FF      mov.l   #byte_FFF817B4, r4; BE32 fn -> 0xFFF2E6C3  ; XREF OUT: 0xFFF817B4:byte_FFF817B4
  FFF28A7F  6C35              shll    #3, r5
  FFF28A81  4B54              add     r5, r4
  FFF28A83  EC45              mov.l   [r4], r5
  FFF28A85  C54A0403          mov.b   4[r4], 3[r10]
loc_FFF28A89:
  ; XREF IN: 0xFFF28A74(Code_Near_Jump)
  FFF28A89  7F15              jsr     r5
  FFF28A8B  394EDE            bsr.w   sub_FFF268D9  ; XREF OUT: 0xFFF268D9:sub_FFF268D9
  FFF28A8E  393FDE            bsr.w   sub_FFF268CD  ; XREF OUT: 0xFFF268CD:sub_FFF268CD
loc_FFF28A91:
  ; XREF IN: 0xFFF289E4(Code_Near_Jump)
  FFF28A91  3980DD            bsr.w   sub_FFF26811  ; XREF OUT: 0xFFF26811:sub_FFF26811
loc_FFF28A94:
  ; XREF IN: 0xFFF289CA(Code_Near_Jump), 0xFFF289D7(Code_Near_Jump), 0xFFF289E7(Code_Near_Jump)
  FFF28A94  3F6A05            rtsd    #14h, r6-r10
