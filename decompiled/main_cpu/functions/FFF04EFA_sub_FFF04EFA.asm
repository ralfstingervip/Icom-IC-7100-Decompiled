; ============================================================================
; Function: sub_FFF04EFA
; Address:  0xFFF04EFA - 0xFFF05085 (size=395 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF04EEB (sub_FFF04EE7) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AABF (sub_FFF1AABF) [Code_Near_Call]
;   -> 0xFFF19693 (sub_FFF19693) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
; ============================================================================

sub_FFF04EFA:
  ; XREF IN: 0xFFF04EEB(Code_Near_Call)
  FFF04EFA  6E69              pushm   r6-r9
  FFF04EFC  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF04F02  F441              btst    #1, [r4].b
  FFF04F04  3AA300            beq.w   loc_FFF04FA7  ; XREF OUT: 0xFFF04FA7:loc_FFF04FA7
  FFF04F07  F442              btst    #2, [r4].b
  FFF04F09  3A9E00            beq.w   loc_FFF04FA7  ; XREF OUT: 0xFFF04FA7:loc_FFF04FA7
  FFF04F0C  FB9227890000      mov.l   #byte_8927, r9  ; XREF OUT: 0x00008927:byte_8927
  FFF04F12  5895              movu.b  [r9], r5
  FFF04F14  7625F000          and     #0F0h, r5
  FFF04F18  F04A              bclr    #2, [r4].b
  FFF04F1A  7555B0            cmp     #-50h, r5
  FFF04F1D  3B8A00            bne.w   loc_FFF04FA7  ; XREF OUT: 0xFFF04FA7:loc_FFF04FA7
  FFF04F20  FB7215890000      mov.l   #byte_8915, r7  ; XREF OUT: 0x00008915:byte_8915
  FFF04F26  5873              movu.b  [r7], r3
  FFF04F28  6616              mov.l   #1, r6
  FFF04F2A  2E0F              bra.b   loc_FFF04F39  ; XREF OUT: 0xFFF04F39:loc_FFF04F39
loc_FFF04F2C:
  ; XREF IN: 0xFFF04F3D(Code_Near_Jump)
  FFF04F2C  FEC695            movu.b  [r6, r9], r5
  FFF04F2F  7625F000          and     #0F0h, r5
  FFF04F33  7555F0            cmp     #-10h, r5
  FFF04F36  19                bne.s   loc_FFF04F3F  ; XREF OUT: 0xFFF04F3F:loc_FFF04F3F
  FFF04F37  6216              add     #1, r6
loc_FFF04F39:
  ; XREF IN: 0xFFF04F2A(Code_Near_Jump)
  FFF04F39  5B66              movu.b  r6, r6
  FFF04F3B  4736              cmp     r3, r6
  FFF04F3D  29EF              blt.b   loc_FFF04F2C  ; XREF OUT: 0xFFF04F2C:loc_FFF04F2C
loc_FFF04F3F:
  ; XREF IN: 0xFFF04F36(Code_Near_Jump)
  FFF04F3F  7168FF            add     #-1, r6, r8
  FFF04F42  2E13              bra.b   loc_FFF04F55  ; XREF OUT: 0xFFF04F55:loc_FFF04F55
loc_FFF04F44:
  ; XREF IN: 0xFFF04F57(Code_Near_Jump)
  FFF04F44  FEC691            movu.b  [r6, r9], r1
  FFF04F47  05785B01          bsr.a   sub_FFF1AABF  ; XREF OUT: 0xFFF1AABF:sub_FFF1AABF
  FFF04F4B  6101              cmp     #0, r1
  FFF04F4D  200C              beq.b   loc_FFF04F59  ; XREF OUT: 0xFFF04F59:loc_FFF04F59
  FFF04F4F  6216              add     #1, r6
  FFF04F51  5B66              movu.b  r6, r6
  FFF04F53  5873              movu.b  [r7], r3
loc_FFF04F55:
  ; XREF IN: 0xFFF04F42(Code_Near_Jump)
  FFF04F55  4736              cmp     r3, r6
  FFF04F57  29ED              blt.b   loc_FFF04F44  ; XREF OUT: 0xFFF04F44:loc_FFF04F44
loc_FFF04F59:
  ; XREF IN: 0xFFF04F4D(Code_Near_Jump)
  FFF04F59  5B88              movu.b  r8, r8
  FFF04F5B  6108              cmp     #0, r8
  FFF04F5D  204A              beq.b   loc_FFF04FA7  ; XREF OUT: 0xFFF04FA7:loc_FFF04FA7
  FFF04F5F  4476              cmp     [r7], r6
  FFF04F61  2146              bne.b   loc_FFF04FA7  ; XREF OUT: 0xFFF04FA7:loc_FFF04FA7
  FFF04F63  5895              movu.b  [r9], r5
  FFF04F65  FB4249890000      mov.l   #byte_8949, r4  ; XREF OUT: 0x00008949:byte_8949
  FFF04F6B  6435              and     #3, r5
  FFF04F6D  6115              cmp     #1, r5
  FFF04F6F  1D                bne.s   loc_FFF04F74  ; XREF OUT: 0xFFF04F74:loc_FFF04F74
  FFF04F70  F84402            mov.b   #2, [r4]
  FFF04F73  0E                bra.s   loc_FFF04F79  ; XREF OUT: 0xFFF04F79:loc_FFF04F79
loc_FFF04F74:
  ; XREF IN: 0xFFF04F6F(Code_Near_Jump)
  FFF04F74  6125              cmp     #2, r5
  FFF04F76  FCD040            sceq.b  [r4]
loc_FFF04F79:
  ; XREF IN: 0xFFF04F73(Code_Near_Jump)
  FFF04F79  599501            movu.b  1[r9], r5
  FFF04F7C  7C05              btst    #0, r5
  FFF04F7E  201D              beq.b   loc_FFF04F9B  ; XREF OUT: 0xFFF04F9B:loc_FFF04F9B
  FFF04F80  66F1              mov.l   #0Fh, r1
  FFF04F82  05114701          bsr.a   sub_FFF19693  ; XREF OUT: 0xFFF19693:sub_FFF19693
  FFF04F86  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF04F8C  FB423B890000      mov.l   #byte_893B, r4  ; XREF OUT: 0x0000893B:byte_893B
  FFF04F92  3C5500            mov.b   #0, 5[r5]
  FFF04F95  599501            movu.b  1[r9], r5
  FFF04F98  F84401            mov.b   #1, [r4]
loc_FFF04F9B:
  ; XREF IN: 0xFFF04F7E(Code_Near_Jump)
  FFF04F9B  7C15              btst    #1, r5
  FFF04F9D  12                beq.s   loc_FFF04FA7  ; XREF OUT: 0xFFF04FA7:loc_FFF04FA7
  FFF04F9E  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF04FA4  3C4300            mov.b   #0, 3[r4]
loc_FFF04FA7:
  ; XREF IN: 0xFFF04F04(Code_Near_Jump), 0xFFF04F09(Code_Near_Jump), 0xFFF04F1D(Code_Near_Jump), 0xFFF04F5D(Code_Near_Jump), 0xFFF04F61(Code_Near_Jump), 0xFFF04F9D(Code_Near_Jump)
  FFF04FA7  FB423B890000      mov.l   #byte_893B, r4  ; XREF OUT: 0x0000893B:byte_893B
  FFF04FAD  5845              movu.b  [r4], r5
  FFF04FAF  6105              cmp     #0, r5
  FFF04FB1  2012              beq.b   loc_FFF04FC3  ; XREF OUT: 0xFFF04FC3:loc_FFF04FC3
  FFF04FB3  FB3202DA0000      mov.l   #byte_DA02, r3  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF04FB9  B13D              movu.b  5[r3], r5
  FFF04FBB  75551B            cmp     #1Bh, r5
  FFF04FBE  2B05              ble.b   loc_FFF04FC3  ; XREF OUT: 0xFFF04FC3:loc_FFF04FC3
  FFF04FC0  F84400            mov.b   #0, [r4]
loc_FFF04FC3:
  ; XREF IN: 0xFFF04FB1(Code_Near_Jump), 0xFFF04FBE(Code_Near_Jump)
  FFF04FC3  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF04FC9  B0CD              movu.b  3[r4], r5
  FFF04FCB  6105              cmp     #0, r5
  FFF04FCD  2021              beq.b   loc_FFF04FEE  ; XREF OUT: 0xFFF04FEE:loc_FFF04FEE
  FFF04FCF  6125              cmp     #2, r5
  FFF04FD1  15                beq.s   loc_FFF04FD6  ; XREF OUT: 0xFFF04FD6:loc_FFF04FD6
  FFF04FD2  6115              cmp     #1, r5
  FFF04FD4  16                beq.s   loc_FFF04FDA  ; XREF OUT: 0xFFF04FDA:loc_FFF04FDA
  FFF04FD5  08                bra.s   loc_FFF04FDD  ; XREF OUT: 0xFFF04FDD:loc_FFF04FDD
loc_FFF04FD6:
  ; XREF IN: 0xFFF04FD1(Code_Near_Jump)
  FFF04FD6  754326            mov.l   #26h, r3 ; '&'
  FFF04FD9  0F                bra.s   loc_FFF04FE0  ; XREF OUT: 0xFFF04FE0:loc_FFF04FE0
loc_FFF04FDA:
  ; XREF IN: 0xFFF04FD4(Code_Near_Jump)
  FFF04FDA  6663              mov.l   #6, r3
  FFF04FDC  0C                bra.s   loc_FFF04FE0  ; XREF OUT: 0xFFF04FE0:loc_FFF04FE0
loc_FFF04FDD:
  ; XREF IN: 0xFFF04FD5(Code_Near_Jump)
  FFF04FDD  754396            mov.l   #-6Ah, r3
loc_FFF04FE0:
  ; XREF IN: 0xFFF04FD9(Code_Near_Jump), 0xFFF04FDC(Code_Near_Jump)
  FFF04FE0  FB2243DA0000      mov.l   #byte_DA43, r2  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF04FE6  452311            cmp     11h[r2], r3
  FFF04FE9  2A05              bgt.b   loc_FFF04FEE  ; XREF OUT: 0xFFF04FEE:loc_FFF04FEE
  FFF04FEB  3C4300            mov.b   #0, 3[r4]
loc_FFF04FEE:
  ; XREF IN: 0xFFF04FCD(Code_Near_Jump), 0xFFF04FE9(Code_Near_Jump)
  FFF04FEE  FB4214890000      mov.l   #byte_8914, r4  ; XREF OUT: 0x00008914:byte_8914
  FFF04FF4  5845              movu.b  [r4], r5
  FFF04FF6  6105              cmp     #0, r5
  FFF04FF8  3A8A00            beq.w   loc_FFF05082  ; XREF OUT: 0xFFF05082:loc_FFF05082
  FFF04FFB  05B5A603          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF04FFF  7546FF            mov.l   #-1, r6
  FFF05002  7401408AF701      cmp     #1F78A40h, r1
  FFF05008  231A              bltu.b  loc_FFF05022  ; XREF OUT: 0xFFF05022:loc_FFF05022
  FFF0500A  740140A5AE02      cmp     #2AEA540h, r1
  FFF05010  2212              bgeu.b  loc_FFF05022  ; XREF OUT: 0xFFF05022:loc_FFF05022
  FFF05012  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF05018  5845              movu.b  [r4], r5
  FFF0501A  6606              mov.l   #0, r6
  FFF0501C  6105              cmp     #0, r5
  FFF0501E  214D              bne.b   loc_FFF0506B  ; XREF OUT: 0xFFF0506B:loc_FFF0506B
  FFF05020  2E4D              bra.b   loc_FFF0506D  ; XREF OUT: 0xFFF0506D:loc_FFF0506D
loc_FFF05022:
  ; XREF IN: 0xFFF05008(Code_Near_Jump), 0xFFF05010(Code_Near_Jump)
  FFF05022  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF05028  F441              btst    #1, [r4].b
  FFF0502A  200C              beq.b   loc_FFF05036  ; XREF OUT: 0xFFF05036:loc_FFF05036
  FFF0502C  FB4249890000      mov.l   #byte_8949, r4  ; XREF OUT: 0x00008949:byte_8949
  FFF05032  5846              movu.b  [r4], r6
  FFF05034  2E39              bra.b   loc_FFF0506D  ; XREF OUT: 0xFFF0506D:loc_FFF0506D
loc_FFF05036:
  ; XREF IN: 0xFFF0502A(Code_Near_Jump)
  FFF05036  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF0503B  F55340            btst    #3, 40h[r5].b
  FFF0503E  FCDB52            scgeu.l r5
  FFF05041  EF53              mov.l   r5, r3
  FFF05043  F443              btst    #3, [r4].b
  FFF05045  FCDB52            scgeu.l r5
  FFF05048  FD74D301          xor     #1, r3
  FFF0504C  4753              cmp     r5, r3
  FFF0504E  10                beq.s   loc_FFF05056  ; XREF OUT: 0xFFF05056:loc_FFF05056
  FFF0504F  FCEC4F            bnot    #3, [r4].b
  FFF05052  6616              mov.l   #1, r6
  FFF05054  2E19              bra.b   loc_FFF0506D  ; XREF OUT: 0xFFF0506D:loc_FFF0506D
loc_FFF05056:
  ; XREF IN: 0xFFF0504E(Code_Near_Jump)
  FFF05056  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF0505C  B23D              movu.b  9[r3], r5
  FFF0505E  755514            cmp     #14h, r5
  FFF05061  290C              blt.b   loc_FFF0506D  ; XREF OUT: 0xFFF0506D:loc_FFF0506D
  FFF05063  6606              mov.l   #0, r6
  FFF05065  F443              btst    #3, [r4].b
  FFF05067  FCDB52            scgeu.l r5
  FFF0506A  1B                bne.s   loc_FFF0506D  ; XREF OUT: 0xFFF0506D:loc_FFF0506D
loc_FFF0506B:
  ; XREF IN: 0xFFF0501E(Code_Near_Jump)
  FFF0506B  6626              mov.l   #2, r6
loc_FFF0506D:
  ; XREF IN: 0xFFF05020(Code_Near_Jump), 0xFFF05034(Code_Near_Jump), 0xFFF05054(Code_Near_Jump), 0xFFF05061(Code_Near_Jump), 0xFFF0506A(Code_Near_Jump)
  FFF0506D  6126              cmp     #2, r6
  FFF0506F  2A13              bgt.b   loc_FFF05082  ; XREF OUT: 0xFFF05082:loc_FFF05082
  FFF05071  FB423C890000      mov.l   #byte_893C, r4  ; XREF OUT: 0x0000893C:byte_893C
  FFF05077  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF0507D  C346              mov.b   r6, [r4]
  FFF0507F  3C5900            mov.b   #0, 9[r5]
loc_FFF05082:
  ; XREF IN: 0xFFF04FF8(Code_Near_Jump), 0xFFF0506F(Code_Near_Jump)
  FFF05082  3F6904            rtsd    #10h, r6-r9
