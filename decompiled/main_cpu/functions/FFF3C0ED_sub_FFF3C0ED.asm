; ============================================================================
; Function: sub_FFF3C0ED
; Address:  0xFFF3C0ED - 0xFFF3C2D6 (size=489 bytes, chunks=1)
; Callers (116):
;   <- 0xFFF1BFFD (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1EDDF (sub_FFF1EDBE) [Code_Near_Call]
;   <- 0xFFF1EE6B (sub_FFF1EE5B) [Code_Near_Call]
;   <- 0xFFF1EEB7 (sub_FFF1EEB5) [Code_Near_Call]
;   <- 0xFFF1F0DF (sub_FFF1F0CD) [Code_Near_Call]
;   <- 0xFFF1F189 (sub_FFF1F179) [Code_Near_Call]
;   <- 0xFFF1F1D9 (sub_FFF1F1C9) [Code_Near_Call]
;   <- 0xFFF1F282 (sub_FFF1F26E) [Code_Near_Call]
;   <- 0xFFF1F438 (sub_FFF1F426) [Code_Near_Call]
;   <- 0xFFF1F455 (sub_FFF1F452) [Code_Near_Call]
;   <- 0xFFF1F472 (sub_FFF1F46F) [Code_Near_Call]
;   <- 0xFFF1F49A (sub_FFF1F479) [Code_Near_Call]
;   <- 0xFFF1F730 (sub_FFF1F72D) [Code_Near_Call]
;   <- 0xFFF1F822 (sub_FFF1F80B) [Code_Near_Call]
;   <- 0xFFF1FFBD (sub_FFF1FFB3) [Code_Near_Call]
;   <- 0xFFF20329 (sub_FFF20326) [Code_Near_Call]
;   <- 0xFFF203DC (sub_FFF203D9) [Code_Near_Call]
;   <- 0xFFF205AF (sub_FFF205AD) [Code_Near_Call]
;   <- 0xFFF20AC4 (sub_FFF20AC2) [Code_Near_Call]
;   <- 0xFFF20B6A (sub_FFF20B63) [Code_Near_Call]
;   <- 0xFFF20C96 (sub_FFF20C84) [Code_Near_Call]
;   <- 0xFFF20E4F (sub_FFF20E3D) [Code_Near_Call]
;   <- 0xFFF215D9 (sub_FFF215BA) [Code_Near_Call]
;   <- 0xFFF2205D (sub_FFF2204E) [Code_Near_Call]
;   <- 0xFFF2206F (sub_FFF2206C) [Code_Near_Call]
;   <- 0xFFF22642 (sub_FFF22640) [Code_Near_Call]
;   <- 0xFFF22BD6 (sub_FFF22B9F) [Code_Near_Call]
;   <- 0xFFF22BFC (sub_FFF22BF0) [Code_Near_Call]
;   <- 0xFFF22C30 (sub_FFF22C1E) [Code_Near_Call]
;   <- 0xFFF22C4D (sub_FFF22C4A) [Code_Near_Call]
;   <- 0xFFF22C6A (sub_FFF22C67) [Code_Near_Call]
;   <- 0xFFF22C87 (sub_FFF22C84) [Code_Near_Call]
;   <- 0xFFF22CA4 (sub_FFF22CA1) [Code_Near_Call]
;   <- 0xFFF22CEC (sub_FFF22CEA) [Code_Near_Call]
;   <- 0xFFF22CF5 (sub_FFF22CF3) [Code_Near_Call]
;   <- 0xFFF22D30 (sub_FFF22D2E) [Code_Near_Call]
;   <- 0xFFF22D6C (sub_FFF22D69) [Code_Near_Call]
;   <- 0xFFF22D90 (sub_FFF22D8D) [Code_Near_Call]
;   <- 0xFFF22ECF (sub_FFF22ECD) [Code_Near_Call]
;   <- 0xFFF22F41 (sub_FFF22F3E) [Code_Near_Call]
;   <- 0xFFF22F7F (sub_FFF22F7C) [Code_Near_Call]
;   <- 0xFFF22F9C (sub_FFF22F99) [Code_Near_Call]
;   <- 0xFFF22FE5 (sub_FFF22FD9) [Code_Near_Call]
;   <- 0xFFF23002 (sub_FFF22FFF) [Code_Near_Call]
;   <- 0xFFF2301F (sub_FFF2301C) [Code_Near_Call]
;   <- 0xFFF23061 (sub_FFF2305E) [Code_Near_Call]
;   <- 0xFFF230DC (sub_FFF230D0) [Code_Near_Call]
;   <- 0xFFF23142 (sub_FFF2313F) [Code_Near_Call]
;   <- 0xFFF2314C (sub_FFF23149) [Code_Near_Call]
;   <- 0xFFF23229 (sub_FFF23226) [Code_Near_Call]
;   ... (66 more callers)
; Callees (16):
;   -> 0xFFF3BD44 (sub_FFF3BD44) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF4FED7 (sub_FFF4FED7) [Code_Near_Call]
;   -> 0xFFF3BD1D (sub_FFF3BD1D) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF3E411 (sub_FFF3E411) [Code_Near_Call]
;   -> 0xFFF3C400 (sub_FFF3C400) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
; ============================================================================

sub_FFF3C0ED:
  ; XREF IN: 0xFFF1EDDF(Code_Near_Call), 0xFFF1EE6B(Code_Near_Call), 0xFFF1EEB7(Code_Near_Call), 0xFFF1F0DF(Code_Near_Call), 0xFFF1F189(Code_Near_Call), 0xFFF1F1D9(Code_Near_Call), 0xFFF1F282(Code_Near_Call), 0xFFF1F438(Code_Near_Call), ... (+106)
  FFF3C0ED  FBF2D9C00000      mov.l   #byte_C0D9, r15  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF3C0F3  5CF3              movu.w  [r15], r3
  FFF3C0F5  5F11              movu.w  r1, r1
  FFF3C0F7  755324            cmp     #24h, r3 ; '$'
  FFF3C0FA  2B0B              ble.b   loc_FFF3C105  ; XREF OUT: 0xFFF3C105:loc_FFF3C105
  FFF3C0FC  755124            cmp     #24h, r1 ; '$'
  FFF3C0FF  2A06              bgt.b   loc_FFF3C105  ; XREF OUT: 0xFFF3C105:loc_FFF3C105
  FFF3C101  F9F41B00          mov.b   #0, 1Bh[r15]
loc_FFF3C105:
  ; XREF IN: 0xFFF3C0FA(Code_Near_Jump), 0xFFF3C0FF(Code_Near_Jump)
  FFF3C105  755124            cmp     #24h, r1 ; '$'
  FFF3C108  2B31              ble.b   loc_FFF3C139  ; XREF OUT: 0xFFF3C139:loc_FFF3C139
  FFF3C10A  59F21B            movu.b  1Bh[r15], r2
  FFF3C10D  FB52E0C00000      mov.l   #byte_C0E0, r5  ; XREF OUT: 0x0000C0E0:byte_C0E0
  FFF3C113  FE1253            mov.w   r3, [r2, r5]
  FFF3C116  755324            cmp     #24h, r3 ; '$'
  FFF3C119  2A08              bgt.b   loc_FFF3C121  ; XREF OUT: 0xFFF3C121:loc_FFF3C121
  FFF3C11B  F9F41B01          mov.b   #1, 1Bh[r15]
  FFF3C11F  2E1A              bra.b   loc_FFF3C139  ; XREF OUT: 0xFFF3C139:loc_FFF3C139
loc_FFF3C121:
  ; XREF IN: 0xFFF3C119(Code_Near_Jump)
  FFF3C121  7134DB            add     #-25h, r3, r4
  FFF3C124  FB524A62F8FF      mov.l   #off_FFF8624A, r5  ; XREF OUT: 0xFFF8624A:off_FFF8624A
  FFF3C12A  751418            mul     #18h, r4
  FFF3C12D  4B45              add     r4, r5
  FFF3C12F  5C54              movu.w  [r5], r4
  FFF3C131  6104              cmp     #0, r4
  FFF3C133  16                beq.s   loc_FFF3C139  ; XREF OUT: 0xFFF3C139:loc_FFF3C139
  FFF3C134  6212              add     #1, r2
  FFF3C136  C7F21B            mov.b   r2, 1Bh[r15]
loc_FFF3C139:
  ; XREF IN: 0xFFF3C108(Code_Near_Jump), 0xFFF3C11F(Code_Near_Jump), 0xFFF3C133(Code_Near_Jump)
  FFF3C139  6602              mov.l   #0, r2
loc_FFF3C13B:
  ; XREF IN: 0xFFF1BFFD(Code_Near_Call), 0xFFF3C09B(Code_Near_Jump)
  FFF3C13B  6E69              pushm   r6-r9
  FFF3C13D  6040              sub     #4, sp
  FFF3C13F  FB5222D90000      mov.l   #byte_D922, r5  ; XREF OUT: 0x0000D922:byte_D922
  FFF3C145  FB82D9C00000      mov.l   #byte_C0D9, r8  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF3C14B  C352              mov.b   r2, [r5]
  FFF3C14D  5C85              movu.w  [r8], r5
  FFF3C14F  FB92AE360000      mov.l   #byte_36AE, r9  ; XREF OUT: 0x000036AE:byte_36AE
  FFF3C155  5F16              movu.w  r1, r6
  FFF3C157  D395              mov.w   r5, [r9]
  FFF3C159  EF67              mov.l   r6, r7
  FFF3C15B  7556D1            cmp     #-2Fh, r6
  FFF3C15E  2B06              ble.b   loc_FFF3C164  ; XREF OUT: 0xFFF3C164:loc_FFF3C164
  FFF3C160  6606              mov.l   #0, r6
  FFF3C162  EF67              mov.l   r6, r7
loc_FFF3C164:
  ; XREF IN: 0xFFF3C15E(Code_Near_Jump)
  FFF3C164  D386              mov.w   r6, [r8]
  FFF3C166  EF51              mov.l   r5, r1
  FFF3C168  39DCFB            bsr.w   sub_FFF3BD44  ; XREF OUT: 0xFFF3BD44:sub_FFF3BD44
  FFF3C16B  6101              cmp     #0, r1
  FFF3C16D  18                bne.s   loc_FFF3C175  ; XREF OUT: 0xFFF3C175:loc_FFF3C175
  FFF3C16E  5C95              movu.w  [r9], r5
  FFF3C170  755529            cmp     #29h, r5 ; ')'
  FFF3C173  210C              bne.b   loc_FFF3C17F  ; XREF OUT: 0xFFF3C17F:loc_FFF3C17F
loc_FFF3C175:
  ; XREF IN: 0xFFF3C16D(Code_Near_Jump)
  FFF3C175  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3C17B  F055              bset    #5, [r5].b
  FFF3C17D  5C95              movu.w  [r9], r5
loc_FFF3C17F:
  ; XREF IN: 0xFFF3C173(Code_Near_Jump)
  FFF3C17F  4757              cmp     r5, r7
  FFF3C181  11                beq.s   loc_FFF3C18A  ; XREF OUT: 0xFFF3C18A:loc_FFF3C18A
  FFF3C182  05AB8DFE          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
  FFF3C186  05B558FD          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF3C18A:
  ; XREF IN: 0xFFF3C181(Code_Near_Jump)
  FFF3C18A  755726            cmp     #26h, r7 ; '&'
  FFF3C18D  211D              bne.b   loc_FFF3C1AA  ; XREF OUT: 0xFFF3C1AA:loc_FFF3C1AA
  FFF3C18F  5C95              movu.w  [r9], r5
  FFF3C191  755557            cmp     #57h, r5 ; 'W'
  FFF3C194  2116              bne.b   loc_FFF3C1AA  ; XREF OUT: 0xFFF3C1AA:loc_FFF3C1AA
  FFF3C196  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF3C19C  5C45              movu.w  [r4], r5
  FFF3C19E  755564            cmp     #64h, r5 ; 'd'
  FFF3C1A1  11                beq.s   loc_FFF3C1AA  ; XREF OUT: 0xFFF3C1AA:loc_FFF3C1AA
  FFF3C1A2  755565            cmp     #65h, r5 ; 'e'
  FFF3C1A5  15                beq.s   loc_FFF3C1AA  ; XREF OUT: 0xFFF3C1AA:loc_FFF3C1AA
  FFF3C1A6  05313D01          bsr.a   sub_FFF4FED7  ; XREF OUT: 0xFFF4FED7:sub_FFF4FED7
loc_FFF3C1AA:
  ; XREF IN: 0xFFF3C18D(Code_Near_Jump), 0xFFF3C194(Code_Near_Jump), 0xFFF3C1A1(Code_Near_Jump), 0xFFF3C1A5(Code_Near_Jump)
  FFF3C1AA  EF61              mov.l   r6, r1
  FFF3C1AC  3971FB            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
  FFF3C1AF  E11004            mov.l   10h[r1], 14h+var_14[sp]
  FFF3C1B2  5803              movu.b  14h+var_14[sp], r3
  FFF3C1B4  EF16              mov.l   r1, r6
  FFF3C1B6  FD8635            shlr    #6, r3, r5
  FFF3C1B9  5B55              movu.b  r5, r5
  FFF3C1BB  6115              cmp     #1, r5
  FFF3C1BD  18                bne.s   loc_FFF3C1C5  ; XREF OUT: 0xFFF3C1C5:loc_FFF3C1C5
  FFF3C1BE  5D8401            movu.w  2[r8], r4
  FFF3C1C1  755411            cmp     #11h, r4
  FFF3C1C4  14                beq.s   loc_FFF3C1C8  ; XREF OUT: 0xFFF3C1C8:loc_FFF3C1C8
loc_FFF3C1C5:
  ; XREF IN: 0xFFF3C1BD(Code_Near_Jump)
  FFF3C1C5  6125              cmp     #2, r5
  FFF3C1C7  1F                bne.s   loc_FFF3C1CE  ; XREF OUT: 0xFFF3C1CE:loc_FFF3C1CE
loc_FFF3C1C8:
  ; XREF IN: 0xFFF3C1C4(Code_Near_Jump)
  FFF3C1C8  0574BBFD          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF3C1CC  5803              movu.b  14h+var_14[sp], r3
loc_FFF3C1CE:
  ; XREF IN: 0xFFF3C1C7(Code_Near_Jump)
  FFF3C1CE  FDDA35            shll    #1Ah, r3, r5
  FFF3C1D1  69E5              shlr    #1Eh, r5
  FFF3C1D3  5B54              movu.b  r5, r4
  FFF3C1D5  6114              cmp     #1, r4
  FFF3C1D7  18                bne.s   loc_FFF3C1DF  ; XREF OUT: 0xFFF3C1DF:loc_FFF3C1DF
  FFF3C1D8  5D8501            movu.w  2[r8], r5
  FFF3C1DB  61E5              cmp     #0Eh, r5
  FFF3C1DD  200F              beq.b   loc_FFF3C1EC  ; XREF OUT: 0xFFF3C1EC:loc_FFF3C1EC
loc_FFF3C1DF:
  ; XREF IN: 0xFFF3C1D7(Code_Near_Jump)
  FFF3C1DF  6124              cmp     #2, r4
  FFF3C1E1  18                bne.s   loc_FFF3C1E9  ; XREF OUT: 0xFFF3C1E9:loc_FFF3C1E9
  FFF3C1E2  5C95              movu.w  [r9], r5
  FFF3C1E4  755525            cmp     #25h, r5 ; '%'
  FFF3C1E7  2905              blt.b   loc_FFF3C1EC  ; XREF OUT: 0xFFF3C1EC:loc_FFF3C1EC
loc_FFF3C1E9:
  ; XREF IN: 0xFFF3C1E1(Code_Near_Jump)
  FFF3C1E9  6134              cmp     #3, r4
  FFF3C1EB  1F                bne.s   loc_FFF3C1F2  ; XREF OUT: 0xFFF3C1F2:loc_FFF3C1F2
loc_FFF3C1EC:
  ; XREF IN: 0xFFF3C1DD(Code_Near_Jump), 0xFFF3C1E7(Code_Near_Jump)
  FFF3C1EC  050AC702          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF3C1F0  5803              movu.b  14h+var_14[sp], r3
loc_FFF3C1F2:
  ; XREF IN: 0xFFF3C1EB(Code_Near_Jump)
  FFF3C1F2  FDDC35            shll    #1Ch, r3, r5
  FFF3C1F5  69E5              shlr    #1Eh, r5
  FFF3C1F7  5B55              movu.b  r5, r5
  FFF3C1F9  6115              cmp     #1, r5
  FFF3C1FB  18                bne.s   loc_FFF3C203  ; XREF OUT: 0xFFF3C203:loc_FFF3C203
  FFF3C1FC  5D8401            movu.w  2[r8], r4
  FFF3C1FF  755419            cmp     #19h, r4
  FFF3C202  14                beq.s   loc_FFF3C206  ; XREF OUT: 0xFFF3C206:loc_FFF3C206
loc_FFF3C203:
  ; XREF IN: 0xFFF3C1FB(Code_Near_Jump)
  FFF3C203  6125              cmp     #2, r5
  FFF3C205  1F                bne.s   loc_FFF3C20C  ; XREF OUT: 0xFFF3C20C:loc_FFF3C20C
loc_FFF3C206:
  ; XREF IN: 0xFFF3C202(Code_Near_Jump)
  FFF3C206  05A37EFD          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF3C20A  5803              movu.b  14h+var_14[sp], r3
loc_FFF3C20C:
  ; XREF IN: 0xFFF3C205(Code_Near_Jump)
  FFF3C20C  6433              and     #3, r3
  FFF3C20E  6113              cmp     #1, r3
  FFF3C210  18                bne.s   loc_FFF3C218  ; XREF OUT: 0xFFF3C218:loc_FFF3C218
  FFF3C211  5D8401            movu.w  2[r8], r4
  FFF3C214  755412            cmp     #12h, r4
  FFF3C217  14                beq.s   loc_FFF3C21B  ; XREF OUT: 0xFFF3C21B:loc_FFF3C21B
loc_FFF3C218:
  ; XREF IN: 0xFFF3C210(Code_Near_Jump)
  FFF3C218  6123              cmp     #2, r3
  FFF3C21A  19                bne.s   loc_FFF3C223  ; XREF OUT: 0xFFF3C223:loc_FFF3C223
loc_FFF3C21B:
  ; XREF IN: 0xFFF3C217(Code_Near_Jump)
  FFF3C21B  FB52E08C0000      mov.l   #byte_8CE0, r5  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF3C221  F056              bset    #6, [r5].b
loc_FFF3C223:
  ; XREF IN: 0xFFF3C21A(Code_Near_Jump)
  FFF3C223  F50701            btst    #7, 14h+var_13[sp].b
  FFF3C226  15                beq.s   loc_FFF3C22B  ; XREF OUT: 0xFFF3C22B:loc_FFF3C22B
  FFF3C227  05B0EAFF          bsr.a   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
loc_FFF3C22B:
  ; XREF IN: 0xFFF3C226(Code_Near_Jump)
  FFF3C22B  F50601            btst    #6, 14h+var_13[sp].b
  FFF3C22E  15                beq.s   loc_FFF3C233  ; XREF OUT: 0xFFF3C233:loc_FFF3C233
  FFF3C22F  05C976FE          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
loc_FFF3C233:
  ; XREF IN: 0xFFF3C22E(Code_Near_Jump)
  FFF3C233  F50501            btst    #5, 14h+var_13[sp].b
  FFF3C236  2016              beq.b   loc_FFF3C24C  ; XREF OUT: 0xFFF3C24C:loc_FFF3C24C
  FFF3C238  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C23E  594532            movu.b  32h[r4], r5
  FFF3C241  6D95              shll    #19h, r5
  FFF3C243  69C5              shlr    #1Ch, r5
  FFF3C245  7C15              btst    #1, r5
  FFF3C247  1D                bne.s   loc_FFF3C24C  ; XREF OUT: 0xFFF3C24C:loc_FFF3C24C
  FFF3C248  0543DFFF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF3C24C:
  ; XREF IN: 0xFFF3C236(Code_Near_Jump), 0xFFF3C247(Code_Near_Jump)
  FFF3C24C  F50401            btst    #4, 14h+var_13[sp].b
  FFF3C24F  2016              beq.b   loc_FFF3C265  ; XREF OUT: 0xFFF3C265:loc_FFF3C265
  FFF3C251  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C257  595432            movu.b  32h[r5], r4
  FFF3C25A  6D94              shll    #19h, r4
  FFF3C25C  69C4              shlr    #1Ch, r4
  FFF3C25E  7C14              btst    #1, r4
  FFF3C260  15                beq.s   loc_FFF3C265  ; XREF OUT: 0xFFF3C265:loc_FFF3C265
  FFF3C261  052ADFFF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF3C265:
  ; XREF IN: 0xFFF3C24F(Code_Near_Jump), 0xFFF3C260(Code_Near_Jump)
  FFF3C265  F50301            btst    #3, 14h+var_13[sp].b
  FFF3C268  15                beq.s   loc_FFF3C26D  ; XREF OUT: 0xFFF3C26D:loc_FFF3C26D
  FFF3C269  053A6100          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
loc_FFF3C26D:
  ; XREF IN: 0xFFF3C268(Code_Near_Jump)
  FFF3C26D  F50201            btst    #2, 14h+var_13[sp].b
  FFF3C270  17                beq.s   loc_FFF3C277  ; XREF OUT: 0xFFF3C277:loc_FFF3C277
  FFF3C271  6601              mov.l   #0, r1
  FFF3C273  059E2100          bsr.a   sub_FFF3E411  ; XREF OUT: 0xFFF3E411:sub_FFF3E411
loc_FFF3C277:
  ; XREF IN: 0xFFF3C270(Code_Near_Jump)
  FFF3C277  B1E4              movu.b  6[r6], r4
  FFF3C279  755724            cmp     #24h, r7 ; '$'
  FFF3C27C  2A25              bgt.b   loc_FFF3C2A1  ; XREF OUT: 0xFFF3C2A1:loc_FFF3C2A1
  FFF3C27E  B8E5              movu.w  4[r6], r5
  FFF3C280  7705FFFF00        cmp     #0FFFFh, r5
  FFF3C285  14                beq.s   loc_FFF3C289  ; XREF OUT: 0xFFF3C289:loc_FFF3C289
  FFF3C286  D78501            mov.w   r5, 2[r8]
loc_FFF3C289:
  ; XREF IN: 0xFFF3C285(Code_Near_Jump)
  FFF3C289  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3C28F  C063              mov.b   [r6], [r3]
  FFF3C291  B86D              movu.w  2[r6], r5
  FFF3C293  8134              mov.b   r4, 4[r3]
  FFF3C295  718405            add     #5, r8, r4
  FFF3C298  903D              mov.w   r5, 2[r3]
  FFF3C29A  3C35FF            mov.b   #-1, 5[r3]
  FFF3C29D  D345              mov.w   r5, [r4]
  FFF3C29F  2E0F              bra.b   loc_FFF3C2AE  ; XREF OUT: 0xFFF3C2AE:loc_FFF3C2AE
loc_FFF3C2A1:
  ; XREF IN: 0xFFF3C27C(Code_Near_Jump)
  FFF3C2A1  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3C2A7  C063              mov.b   [r6], [r3]
  FFF3C2A9  3C34FF            mov.b   #-1, 4[r3]
  FFF3C2AC  813C              mov.b   r4, 5[r3]
loc_FFF3C2AE:
  ; XREF IN: 0xFFF3C29F(Code_Near_Jump)
  FFF3C2AE  395201            bsr.w   sub_FFF3C400  ; XREF OUT: 0xFFF3C400:sub_FFF3C400
  FFF3C2B1  0525ABFF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF3C2B5  6101              cmp     #0, r1
  FFF3C2B7  2010              beq.b   loc_FFF3C2C7  ; XREF OUT: 0xFFF3C2C7:loc_FFF3C2C7
  FFF3C2B9  050FABFF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF3C2BD  6121              cmp     #2, r1
  FFF3C2BF  18                bne.s   loc_FFF3C2C7  ; XREF OUT: 0xFFF3C2C7:loc_FFF3C2C7
  FFF3C2C0  D4880E            mov.w   [r8], 1Ch[r8]
  FFF3C2C3  D588010F          mov.w   2[r8], 1Eh[r8]
loc_FFF3C2C7:
  ; XREF IN: 0xFFF3C2B7(Code_Near_Jump), 0xFFF3C2BF(Code_Near_Jump)
  FFF3C2C7  A8E5              mov.l   8[r6], r5
  FFF3C2C9  7F15              jsr     r5
  FFF3C2CB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3C2D1  F054              bset    #4, [r5].b
  FFF3C2D3  3F6905            rtsd    #14h, r6-r9
