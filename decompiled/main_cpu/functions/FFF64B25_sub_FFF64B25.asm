; ============================================================================
; Function: sub_FFF64B25
; Address:  0xFFF64B25 - 0xFFF64D38 (size=531 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1CC9F (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF291E8 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF64DFE (sub_FFF64DFE) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF62D95 (sub_FFF62D95) [Code_Near_Call]
;   -> 0xFFF5E2A1 (sub_FFF5E2A1) [Code_Near_Call]
;   -> 0xFFF6E45F (sub_FFF6E45F) [Code_Near_Call]
;   -> 0xFFF62DA8 (sub_FFF62DA8) [Code_Near_Call]
;   -> 0xFFF5E2B2 (sub_FFF5E2B2) [Code_Near_Call]
;   -> 0xFFF6E472 (sub_FFF6E472) [Code_Near_Call]
;   -> 0xFFF79CED (sub_FFF79CED) [Code_Near_Call]
;   -> 0xFFF79CE3 (sub_FFF79CE3) [Code_Near_Call]
;   -> 0xFFF6B9AB (sub_FFF6B9AB) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
; ============================================================================

sub_FFF64B25:
  ; XREF IN: 0xFFF1CC9F(Code_Near_Call), 0xFFF291E8(Code_Near_Call), 0xFFF64DFE(Code_Near_Call)
  FFF64B25  6E6B              pushm   r6-r11
  FFF64B27  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF64B2D  EC48              mov.l   [r4], r8
  FFF64B2F  0566E2FF          bsr.a   sub_FFF62D95  ; XREF OUT: 0xFFF62D95:sub_FFF62D95
  FFF64B33  EF16              mov.l   r1, r6
  FFF64B35  056C97FF          bsr.a   sub_FFF5E2A1  ; XREF OUT: 0xFFF5E2A1:sub_FFF5E2A1
  FFF64B39  5716              or      r1, r6
  FFF64B3B  05249900          bsr.a   sub_FFF6E45F  ; XREF OUT: 0xFFF6E45F:sub_FFF6E45F
  FFF64B3F  FB72201A0100      mov.l   #byte_11A20, r7  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64B45  5716              or      r1, r6
  FFF64B47  597A03            movu.b  3[r7], r10
  FFF64B4A  5B66              movu.b  r6, r6
  FFF64B4C  686A              shlr    #6, r10
  FFF64B4E  6106              cmp     #0, r6
  FFF64B50  201D              beq.b   loc_FFF64B6D  ; XREF OUT: 0xFFF64B6D:loc_FFF64B6D
  FFF64B52  F17403            bset    #4, 3[r7].b
  FFF64B55  FBB2201A0100      mov.l   #byte_11A20, r11  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64B5B  F9B40200          mov.b   #0, 2[r11]
  FFF64B5F  0549E2FF          bsr.a   sub_FFF62DA8  ; XREF OUT: 0xFFF62DA8:sub_FFF62DA8
  FFF64B63  054F97FF          bsr.a   sub_FFF5E2B2  ; XREF OUT: 0xFFF5E2B2:sub_FFF5E2B2
  FFF64B67  050B9900          bsr.a   sub_FFF6E472  ; XREF OUT: 0xFFF6E472:sub_FFF6E472
  FFF64B6B  2E18              bra.b   loc_FFF64B83  ; XREF OUT: 0xFFF64B83:loc_FFF64B83
loc_FFF64B6D:
  ; XREF IN: 0xFFF64B50(Code_Near_Jump)
  FFF64B6D  F57403            btst    #4, 3[r7].b
  FFF64B70  2013              beq.b   loc_FFF64B83  ; XREF OUT: 0xFFF64B83:loc_FFF64B83
  FFF64B72  FBB2201A0100      mov.l   #byte_11A20, r11  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64B78  59B502            movu.b  2[r11], r5
  FFF64B7B  75554B            cmp     #4Bh, r5 ; 'K'
  FFF64B7E  2B05              ble.b   loc_FFF64B83  ; XREF OUT: 0xFFF64B83:loc_FFF64B83
  FFF64B80  F17C03            bclr    #4, 3[r7].b
loc_FFF64B83:
  ; XREF IN: 0xFFF64B6B(Code_Near_Jump), 0xFFF64B70(Code_Near_Jump), 0xFFF64B7E(Code_Near_Jump)
  FFF64B83  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF64B88  F55540            btst    #5, 40h[r5].b
  FFF64B8B  FCDB52            scgeu.l r5
  FFF64B8E  EF59              mov.l   r5, r9
  FFF64B90  055D5101          bsr.a   sub_FFF79CED  ; XREF OUT: 0xFFF79CED:sub_FFF79CED
  FFF64B94  6101              cmp     #0, r1
  FFF64B96  3A9900            beq.w   loc_FFF64C2F  ; XREF OUT: 0xFFF64C2F:loc_FFF64C2F
  FFF64B99  FB42E7DA0000      mov.l   #byte_DAE7, r4  ; XREF OUT: 0x0000DAE7:byte_DAE7
  FFF64B9F  5845              movu.b  [r4], r5
  FFF64BA1  6105              cmp     #0, r5
  FFF64BA3  3B8C00            bne.w   loc_FFF64C2F  ; XREF OUT: 0xFFF64C2F:loc_FFF64C2F
  FFF64BA6  6108              cmp     #0, r8
  FFF64BA8  2059              beq.b   loc_FFF64C01  ; XREF OUT: 0xFFF64C01:loc_FFF64C01
  FFF64BAA  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF64BB0  5845              movu.b  [r4], r5
  FFF64BB2  755533            cmp     #33h, r5 ; '3'
  FFF64BB5  204C              beq.b   loc_FFF64C01  ; XREF OUT: 0xFFF64C01:loc_FFF64C01
  FFF64BB7  75551B            cmp     #1Bh, r5
  FFF64BBA  2047              beq.b   loc_FFF64C01  ; XREF OUT: 0xFFF64C01:loc_FFF64C01
  FFF64BBC  6108              cmp     #0, r8
  FFF64BBE  2B2F              ble.b   loc_FFF64BED  ; XREF OUT: 0xFFF64BED:loc_FFF64BED
  FFF64BC0  6106              cmp     #0, r6
  FFF64BC2  210C              bne.b   loc_FFF64BCE  ; XREF OUT: 0xFFF64BCE:loc_FFF64BCE
  FFF64BC4  FB62241A0100      mov.l   #byte_11A24, r6  ; XREF OUT: 0x00011A24:byte_11A24
  FFF64BCA  F86404            mov.b   #4, [r6]
  FFF64BCD  0A                bra.s   loc_FFF64BD7  ; XREF OUT: 0xFFF64BD7:loc_FFF64BD7
loc_FFF64BCE:
  ; XREF IN: 0xFFF64BC2(Code_Near_Jump)
  FFF64BCE  FB62241A0100      mov.l   #byte_11A24, r6  ; XREF OUT: 0x00011A24:byte_11A24
  FFF64BD4  F86403            mov.b   #3, [r6]
loc_FFF64BD7:
  ; XREF IN: 0xFFF64BCD(Code_Near_Jump)
  FFF64BD7  FBB2201A0100      mov.l   #byte_11A20, r11  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64BDD  F57403            btst    #4, 3[r7].b
  FFF64BE0  1F                bne.s   loc_FFF64BE7  ; XREF OUT: 0xFFF64BE7:loc_FFF64BE7
  FFF64BE1  F8B404            mov.b   #4, [r11]
  FFF64BE4  389400            bra.w   loc_FFF64C78  ; XREF OUT: 0xFFF64C78:loc_FFF64C78
loc_FFF64BE7:
  ; XREF IN: 0xFFF64BE0(Code_Near_Jump)
  FFF64BE7  F8B403            mov.b   #3, [r11]
  FFF64BEA  388E00            bra.w   loc_FFF64C78  ; XREF OUT: 0xFFF64C78:loc_FFF64C78
loc_FFF64BED:
  ; XREF IN: 0xFFF64BBE(Code_Near_Jump)
  FFF64BED  6625              mov.l   #2, r5
  FFF64BEF  FBB2201A0100      mov.l   #byte_11A20, r11  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64BF5  FB62241A0100      mov.l   #byte_11A24, r6  ; XREF OUT: 0x00011A24:byte_11A24
  FFF64BFB  C3B5              mov.b   r5, [r11]
  FFF64BFD  C365              mov.b   r5, [r6]
  FFF64BFF  2E79              bra.b   loc_FFF64C78  ; XREF OUT: 0xFFF64C78:loc_FFF64C78
loc_FFF64C01:
  ; XREF IN: 0xFFF64BA8(Code_Near_Jump), 0xFFF64BB5(Code_Near_Jump), 0xFFF64BBA(Code_Near_Jump)
  FFF64C01  6615              mov.l   #1, r5
  FFF64C03  FBB2201A0100      mov.l   #byte_11A20, r11  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64C09  FB62241A0100      mov.l   #byte_11A24, r6  ; XREF OUT: 0x00011A24:byte_11A24
  FFF64C0F  FB42CE1A0100      mov.l   #byte_11ACE, r4  ; XREF OUT: 0x00011ACE:byte_11ACE
  FFF64C15  C3B5              mov.b   r5, [r11]
  FFF64C17  C365              mov.b   r5, [r6]
  FFF64C19  5845              movu.b  [r4], r5
  FFF64C1B  6115              cmp     #1, r5
  FFF64C1D  1C                bne.s   loc_FFF64C21  ; XREF OUT: 0xFFF64C21:loc_FFF64C21
  FFF64C1E  6119              cmp     #1, r9
  FFF64C20  19                bne.s   loc_FFF64C29  ; XREF OUT: 0xFFF64C29:loc_FFF64C29
loc_FFF64C21:
  ; XREF IN: 0xFFF64C1D(Code_Near_Jump)
  FFF64C21  6105              cmp     #0, r5
  FFF64C23  2155              bne.b   loc_FFF64C78  ; XREF OUT: 0xFFF64C78:loc_FFF64C78
  FFF64C25  6109              cmp     #0, r9
  FFF64C27  2051              beq.b   loc_FFF64C78  ; XREF OUT: 0xFFF64C78:loc_FFF64C78
loc_FFF64C29:
  ; XREF IN: 0xFFF64C20(Code_Near_Jump)
  FFF64C29  05BA5001          bsr.a   sub_FFF79CE3  ; XREF OUT: 0xFFF79CE3:sub_FFF79CE3
  FFF64C2D  2E4B              bra.b   loc_FFF64C78  ; XREF OUT: 0xFFF64C78:loc_FFF64C78
loc_FFF64C2F:
  ; XREF IN: 0xFFF64B96(Code_Near_Jump), 0xFFF64BA3(Code_Near_Jump)
  FFF64C2F  FB62241A0100      mov.l   #byte_11A24, r6  ; XREF OUT: 0x00011A24:byte_11A24
  FFF64C35  5865              movu.b  [r6], r5
  FFF64C37  6105              cmp     #0, r5
  FFF64C39  17                beq.s   loc_FFF64C40  ; XREF OUT: 0xFFF64C40:loc_FFF64C40
  FFF64C3A  6601              mov.l   #0, r1
  FFF64C3C  056F6D00          bsr.a   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
loc_FFF64C40:
  ; XREF IN: 0xFFF64C39(Code_Near_Jump)
  FFF64C40  05751500          bsr.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
  FFF64C44  6605              mov.l   #0, r5
  FFF64C46  FBB2201A0100      mov.l   #byte_11A20, r11  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64C4C  C3B5              mov.b   r5, [r11]
  FFF64C4E  C365              mov.b   r5, [r6]
  FFF64C50  FB56FF            mov.l   #-1, r5
  FFF64C53  FB4208180000      mov.l   #byte_1808, r4  ; XREF OUT: 0x00001808:byte_1808
  FFF64C59  E345              mov.l   r5, [r4]
  FFF64C5B  FB420C180000      mov.l   #byte_180C, r4  ; XREF OUT: 0x0000180C:byte_180C
  FFF64C61  E345              mov.l   r5, [r4]
  FFF64C63  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF64C69  F84401            mov.b   #1, [r4]
  FFF64C6C  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF64C72  F84400            mov.b   #0, [r4]
  FFF64C75  F17B03            bclr    #3, 3[r7].b
loc_FFF64C78:
  ; XREF IN: 0xFFF64BE4(Code_Near_Jump), 0xFFF64BEA(Code_Near_Jump), 0xFFF64BFF(Code_Near_Jump), 0xFFF64C23(Code_Near_Jump), 0xFFF64C27(Code_Near_Jump), 0xFFF64C2D(Code_Near_Jump)
  FFF64C78  58B1              movu.b  [r11], r1
  FFF64C7A  FB42CE1A0100      mov.l   #byte_11ACE, r4  ; XREF OUT: 0x00011ACE:byte_11ACE
  FFF64C80  C349              mov.b   r9, [r4]
  FFF64C82  5862              movu.b  [r6], r2
  FFF64C84  6101              cmp     #0, r1
  FFF64C86  16                beq.s   loc_FFF64C8C  ; XREF OUT: 0xFFF64C8C:loc_FFF64C8C
  FFF64C87  F57303            btst    #3, 3[r7].b
  FFF64C8A  200C              beq.b   loc_FFF64C96  ; XREF OUT: 0xFFF64C96:loc_FFF64C96
loc_FFF64C8C:
  ; XREF IN: 0xFFF64C86(Code_Near_Jump)
  FFF64C8C  B0FD              movu.b  3[r7], r5
  FFF64C8E  75253F            and     #3Fh, r5 ; '?'
  FFF64C91  80FD              mov.b   r5, 3[r7]
  FFF64C93  F17D03            bclr    #5, 3[r7].b
loc_FFF64C96:
  ; XREF IN: 0xFFF64C8A(Code_Near_Jump)
  FFF64C96  F57503            btst    #5, 3[r7].b
  FFF64C99  2145              bne.b   loc_FFF64CDE  ; XREF OUT: 0xFFF64CDE:loc_FFF64CDE
  FFF64C9B  6122              cmp     #2, r2
  FFF64C9D  18                bne.s   loc_FFF64CA5  ; XREF OUT: 0xFFF64CA5:loc_FFF64CA5
  FFF64C9E  B0FD              movu.b  3[r7], r5
  FFF64CA0  75253F            and     #3Fh, r5 ; '?'
  FFF64CA3  2E24              bra.b   loc_FFF64CC7  ; XREF OUT: 0xFFF64CC7:loc_FFF64CC7
loc_FFF64CA5:
  ; XREF IN: 0xFFF64C9D(Code_Near_Jump)
  FFF64CA5  FB42281A0100      mov.l   #byte_11A28, r4  ; XREF OUT: 0x00011A28:byte_11A28
  FFF64CAB  5845              movu.b  [r4], r5
  FFF64CAD  6105              cmp     #0, r5
  FFF64CAF  1D                bne.s   loc_FFF64CB4  ; XREF OUT: 0xFFF64CB4:loc_FFF64CB4
  FFF64CB0  6101              cmp     #0, r1
  FFF64CB2  210E              bne.b   loc_FFF64CC0  ; XREF OUT: 0xFFF64CC0:loc_FFF64CC0
loc_FFF64CB4:
  ; XREF IN: 0xFFF64CAF(Code_Near_Jump)
  FFF64CB4  6145              cmp     #4, r5
  FFF64CB6  211C              bne.b   loc_FFF64CD2  ; XREF OUT: 0xFFF64CD2:loc_FFF64CD2
  FFF64CB8  6141              cmp     #4, r1
  FFF64CBA  2018              beq.b   loc_FFF64CD2  ; XREF OUT: 0xFFF64CD2:loc_FFF64CD2
  FFF64CBC  6101              cmp     #0, r1
  FFF64CBE  2014              beq.b   loc_FFF64CD2  ; XREF OUT: 0xFFF64CD2:loc_FFF64CD2
loc_FFF64CC0:
  ; XREF IN: 0xFFF64CB2(Code_Near_Jump)
  FFF64CC0  B0FD              movu.b  3[r7], r5
  FFF64CC2  75253F            and     #3Fh, r5 ; '?'
  FFF64CC5  7875              bset    #7, r5
loc_FFF64CC7:
  ; XREF IN: 0xFFF64CA3(Code_Near_Jump)
  FFF64CC7  80FD              mov.b   r5, 3[r7]
  FFF64CC9  F17503            bset    #5, 3[r7].b
  FFF64CCC  F9B40100          mov.b   #0, 1[r11]
  FFF64CD0  2E0E              bra.b   loc_FFF64CDE  ; XREF OUT: 0xFFF64CDE:loc_FFF64CDE
loc_FFF64CD2:
  ; XREF IN: 0xFFF64CB6(Code_Near_Jump), 0xFFF64CBA(Code_Near_Jump), 0xFFF64CBE(Code_Near_Jump)
  FFF64CD2  6141              cmp     #4, r1
  FFF64CD4  1A                bne.s   loc_FFF64CDE  ; XREF OUT: 0xFFF64CDE:loc_FFF64CDE
  FFF64CD5  B0FD              movu.b  3[r7], r5
  FFF64CD7  75253F            and     #3Fh, r5 ; '?'
  FFF64CDA  7865              bset    #6, r5
  FFF64CDC  80FD              mov.b   r5, 3[r7]
loc_FFF64CDE:
  ; XREF IN: 0xFFF64C99(Code_Near_Jump), 0xFFF64CD0(Code_Near_Jump), 0xFFF64CD4(Code_Near_Jump)
  FFF64CDE  754552            mov.l   #52h, r5 ; 'R'
  FFF64CE1  6122              cmp     #2, r2
  FFF64CE3  1C                bne.s   loc_FFF64CE7  ; XREF OUT: 0xFFF64CE7:loc_FFF64CE7
  FFF64CE4  7545BB            mov.l   #-45h, r5
loc_FFF64CE7:
  ; XREF IN: 0xFFF64CE3(Code_Near_Jump)
  FFF64CE7  45B501            cmp     1[r11], r5
  FFF64CEA  2830              bge.b   loc_FFF64D1A  ; XREF OUT: 0xFFF64D1A:loc_FFF64D1A
  FFF64CEC  F9B40100          mov.b   #0, 1[r11]
  FFF64CF0  F57503            btst    #5, 3[r7].b
  FFF64CF3  2027              beq.b   loc_FFF64D1A  ; XREF OUT: 0xFFF64D1A:loc_FFF64D1A
  FFF64CF5  B0FC              movu.b  3[r7], r4
  FFF64CF7  FD8645            shlr    #6, r4, r5
  FFF64CFA  5B55              movu.b  r5, r5
  FFF64CFC  6115              cmp     #1, r5
  FFF64CFE  2012              beq.b   loc_FFF64D10  ; XREF OUT: 0xFFF64D10:loc_FFF64D10
  FFF64D00  75243F            and     #3Fh, r4 ; '?'
  FFF64D03  7864              bset    #6, r4
  FFF64D05  80FC              mov.b   r4, 3[r7]
  FFF64D07  6141              cmp     #4, r1
  FFF64D09  2111              bne.b   loc_FFF64D1A  ; XREF OUT: 0xFFF64D1A:loc_FFF64D1A
  FFF64D0B  F17D03            bclr    #5, 3[r7].b
  FFF64D0E  2E0C              bra.b   loc_FFF64D1A  ; XREF OUT: 0xFFF64D1A:loc_FFF64D1A
loc_FFF64D10:
  ; XREF IN: 0xFFF64CFE(Code_Near_Jump)
  FFF64D10  75243F            and     #3Fh, r4 ; '?'
  FFF64D13  6122              cmp     #2, r2
  FFF64D15  13                beq.s   loc_FFF64D18  ; XREF OUT: 0xFFF64D18:loc_FFF64D18
  FFF64D16  7874              bset    #7, r4
loc_FFF64D18:
  ; XREF IN: 0xFFF64D15(Code_Near_Jump)
  FFF64D18  80FC              mov.b   r4, 3[r7]
loc_FFF64D1A:
  ; XREF IN: 0xFFF64CEA(Code_Near_Jump), 0xFFF64CF3(Code_Near_Jump), 0xFFF64D09(Code_Near_Jump), 0xFFF64D0E(Code_Near_Jump)
  FFF64D1A  B0FD              movu.b  3[r7], r5
  FFF64D1C  FB42281A0100      mov.l   #byte_11A28, r4  ; XREF OUT: 0x00011A28:byte_11A28
  FFF64D22  6865              shlr    #6, r5
  FFF64D24  C341              mov.b   r1, [r4]
  FFF64D26  5BA4              movu.b  r10, r4
  FFF64D28  5B55              movu.b  r5, r5
  FFF64D2A  4754              cmp     r5, r4
  FFF64D2C  11                beq.s   loc_FFF64D35  ; XREF OUT: 0xFFF64D35:loc_FFF64D35
  FFF64D2D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF64D33  F054              bset    #4, [r5].b
loc_FFF64D35:
  ; XREF IN: 0xFFF64D2C(Code_Near_Jump)
  FFF64D35  3F6B06            rtsd    #18h, r6-r11
