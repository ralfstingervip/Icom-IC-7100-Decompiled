; ============================================================================
; Function: sub_FFF09ECD
; Address:  0xFFF09ECD - 0xFFF09FD2 (size=261 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A040 (sub_FFF0A010) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF425F8 (sub_FFF425F8) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF42629 (sub_FFF42629) [Code_Near_Call]
;   -> 0xFFF4265D (sub_FFF4265D) [Code_Near_Call]
;   -> 0xFFF05085 (sub_FFF05085) [Code_Near_Call]
;   -> 0xFFF09EB9 (sub_FFF09EB9) [Code_Near_Call]
;   -> 0xFFF426A9 (sub_FFF426A9) [Code_Near_Call]
;   -> 0xFFF426DA (sub_FFF426DA) [Code_Near_Call]
;   -> 0xFFF426FB (sub_FFF426FB) [Code_Near_Call]
; ============================================================================

sub_FFF09ECD:
  ; XREF IN: 0xFFF0A040(Code_Near_Call)
  FFF09ECD  6E67              pushm   r6-r7
  FFF09ECF  5B16              movu.b  r1, r6
  FFF09ED1  05278703          bsr.a   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF09ED5  6607              mov.l   #0, r7
  FFF09ED7  6101              cmp     #0, r1
  FFF09ED9  3B9E00            bne.w   loc_FFF09F77  ; XREF OUT: 0xFFF09F77:loc_FFF09F77
  FFF09EDC  6106              cmp     #0, r6
  FFF09EDE  2078              beq.b   loc_FFF09F56  ; XREF OUT: 0xFFF09F56:loc_FFF09F56
  FFF09EE0  6116              cmp     #1, r6
  FFF09EE2  204B              beq.b   loc_FFF09F2D  ; XREF OUT: 0xFFF09F2D:loc_FFF09F2D
  FFF09EE4  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF09EEA  F447              btst    #7, [r4].b
  FFF09EEC  FCDB42            scgeu.l r4
  FFF09EEF  3BDE00            bne.w   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
  FFF09EF2  05A54700          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF09EF6  6101              cmp     #0, r1
  FFF09EF8  3BBA00            bne.w   loc_FFF09FB2  ; XREF OUT: 0xFFF09FB2:loc_FFF09FB2
  FFF09EFB  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF09F01  F451              btst    #1, [r5].b
  FFF09F03  FCDB52            scgeu.l r5
  FFF09F06  210E              bne.b   loc_FFF09F14  ; XREF OUT: 0xFFF09F14:loc_FFF09F14
  FFF09F08  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09F0E  F55301            btst    #3, 1[r5].b
  FFF09F11  3BA100            bne.w   loc_FFF09FB2  ; XREF OUT: 0xFFF09FB2:loc_FFF09FB2
loc_FFF09F14:
  ; XREF IN: 0xFFF09F06(Code_Near_Jump)
  FFF09F14  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF09F1A  F457              btst    #7, [r5].b
  FFF09F1C  12                beq.s   loc_FFF09F26  ; XREF OUT: 0xFFF09F26:loc_FFF09F26
  FFF09F1D  05C03701          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF09F21  6151              cmp     #5, r1
  FFF09F23  3A8F00            beq.w   loc_FFF09FB2  ; XREF OUT: 0xFFF09FB2:loc_FFF09FB2
loc_FFF09F26:
  ; XREF IN: 0xFFF09F1C(Code_Near_Jump)
  FFF09F26  05038703          bsr.a   sub_FFF42629  ; XREF OUT: 0xFFF42629:sub_FFF42629
  FFF09F2A  38A300            bra.w   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
loc_FFF09F2D:
  ; XREF IN: 0xFFF09EE2(Code_Near_Jump)
  FFF09F2D  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF09F33  5845              movu.b  [r4], r5
  FFF09F35  6105              cmp     #0, r5
  FFF09F37  3B9600            bne.w   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
  FFF09F3A  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF09F40  F451              btst    #1, [r5].b
  FFF09F42  FCDB52            scgeu.l r5
  FFF09F45  210D              bne.b   loc_FFF09F52  ; XREF OUT: 0xFFF09F52:loc_FFF09F52
  FFF09F47  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09F4D  F55301            btst    #3, 1[r5].b
  FFF09F50  2162              bne.b   loc_FFF09FB2  ; XREF OUT: 0xFFF09FB2:loc_FFF09FB2
loc_FFF09F52:
  ; XREF IN: 0xFFF09F45(Code_Near_Jump)
  FFF09F52  6611              mov.l   #1, r1
  FFF09F54  2E1D              bra.b   loc_FFF09F71  ; XREF OUT: 0xFFF09F71:loc_FFF09F71
loc_FFF09F56:
  ; XREF IN: 0xFFF09EDE(Code_Near_Jump)
  FFF09F56  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF09F5C  F457              btst    #7, [r5].b
  FFF09F5E  15                beq.s   loc_FFF09F63  ; XREF OUT: 0xFFF09F63:loc_FFF09F63
  FFF09F5F  05FE8603          bsr.a   sub_FFF4265D  ; XREF OUT: 0xFFF4265D:sub_FFF4265D
loc_FFF09F63:
  ; XREF IN: 0xFFF09F5E(Code_Near_Jump)
  FFF09F63  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF09F69  5845              movu.b  [r4], r5
  FFF09F6B  6105              cmp     #0, r5
  FFF09F6D  2060              beq.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
  FFF09F6F  6601              mov.l   #0, r1
loc_FFF09F71:
  ; XREF IN: 0xFFF09F54(Code_Near_Jump)
  FFF09F71  0514B1FF          bsr.a   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF09F75  2E58              bra.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
loc_FFF09F77:
  ; XREF IN: 0xFFF09ED9(Code_Near_Jump)
  FFF09F77  6106              cmp     #0, r6
  FFF09F79  203D              beq.b   loc_FFF09FB6  ; XREF OUT: 0xFFF09FB6:loc_FFF09FB6
  FFF09F7B  6116              cmp     #1, r6
  FFF09F7D  16                beq.s   loc_FFF09F83  ; XREF OUT: 0xFFF09F83:loc_FFF09F83
  FFF09F7E  6126              cmp     #2, r6
  FFF09F80  12                beq.s   loc_FFF09F8A  ; XREF OUT: 0xFFF09F8A:loc_FFF09F8A
  FFF09F81  2E4C              bra.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
loc_FFF09F83:
  ; XREF IN: 0xFFF09F7D(Code_Near_Jump)
  FFF09F83  3936FF            bsr.w   sub_FFF09EB9  ; XREF OUT: 0xFFF09EB9:sub_FFF09EB9
  FFF09F86  6101              cmp     #0, r1
  FFF09F88  2145              bne.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
loc_FFF09F8A:
  ; XREF IN: 0xFFF09F80(Code_Near_Jump)
  FFF09F8A  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF09F90  F457              btst    #7, [r5].b
  FFF09F92  213B              bne.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
  FFF09F94  05034700          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF09F98  6101              cmp     #0, r1
  FFF09F9A  2118              bne.b   loc_FFF09FB2  ; XREF OUT: 0xFFF09FB2:loc_FFF09FB2
  FFF09F9C  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF09FA2  F457              btst    #7, [r5].b
  FFF09FA4  10                beq.s   loc_FFF09FAC  ; XREF OUT: 0xFFF09FAC:loc_FFF09FAC
  FFF09FA5  05383701          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF09FA9  6151              cmp     #5, r1
  FFF09FAB  17                beq.s   loc_FFF09FB2  ; XREF OUT: 0xFFF09FB2:loc_FFF09FB2
loc_FFF09FAC:
  ; XREF IN: 0xFFF09FA4(Code_Near_Jump)
  FFF09FAC  05FD8603          bsr.a   sub_FFF426A9  ; XREF OUT: 0xFFF426A9:sub_FFF426A9
  FFF09FB0  2E1D              bra.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
loc_FFF09FB2:
  ; XREF IN: 0xFFF09EF8(Code_Near_Jump), 0xFFF09F11(Code_Near_Jump), 0xFFF09F23(Code_Near_Jump), 0xFFF09F50(Code_Near_Jump), 0xFFF09F9A(Code_Near_Jump), 0xFFF09FAB(Code_Near_Jump)
  FFF09FB2  6617              mov.l   #1, r7
  FFF09FB4  2E19              bra.b   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
loc_FFF09FB6:
  ; XREF IN: 0xFFF09F79(Code_Near_Jump)
  FFF09FB6  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF09FBC  F457              btst    #7, [r5].b
  FFF09FBE  15                beq.s   loc_FFF09FC3  ; XREF OUT: 0xFFF09FC3:loc_FFF09FC3
  FFF09FBF  051B8703          bsr.a   sub_FFF426DA  ; XREF OUT: 0xFFF426DA:sub_FFF426DA
loc_FFF09FC3:
  ; XREF IN: 0xFFF09FBE(Code_Near_Jump)
  FFF09FC3  39F6FE            bsr.w   sub_FFF09EB9  ; XREF OUT: 0xFFF09EB9:sub_FFF09EB9
  FFF09FC6  6101              cmp     #0, r1
  FFF09FC8  15                beq.s   loc_FFF09FCD  ; XREF OUT: 0xFFF09FCD:loc_FFF09FCD
  FFF09FC9  05328703          bsr.a   sub_FFF426FB  ; XREF OUT: 0xFFF426FB:sub_FFF426FB
loc_FFF09FCD:
  ; XREF IN: 0xFFF09EEF(Code_Near_Jump), 0xFFF09F2A(Code_Near_Jump), 0xFFF09F37(Code_Near_Jump), 0xFFF09F6D(Code_Near_Jump), 0xFFF09F75(Code_Near_Jump), 0xFFF09F81(Code_Near_Jump), 0xFFF09F88(Code_Near_Jump), 0xFFF09F92(Code_Near_Jump), ... (+3)
  FFF09FCD  EF71              mov.l   r7, r1
  FFF09FCF  3F6702            rtsd    #8, r6-r7
