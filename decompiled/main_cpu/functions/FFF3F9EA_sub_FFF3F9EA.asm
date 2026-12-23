; ============================================================================
; Function: sub_FFF3F9EA
; Address:  0xFFF3F9EA - 0xFFF3FB01 (size=279 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3FB82 (sub_FFF0D49E) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF0E46C (sub_FFF0E46C) [Code_Near_Call]
;   -> 0xFFF2AEF1 (sub_FFF2AEF1) [Code_Near_Call]
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
;   -> 0xFFF299ED (sub_FFF299ED) [Code_Near_Call]
;   -> 0xFFF29A8D (sub_FFF29A8D) [Code_Near_Call]
;   -> 0xFFF2AE7B (sub_FFF2AE7B) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF1B2FB (sub_FFF1B2FB) [Code_Near_Call]
; ============================================================================

sub_FFF3F9EA:
  ; XREF IN: 0xFFF3FB82(Code_Near_Call)
  FFF3F9EA  6E6C              pushm   r6-r12
  FFF3F9EC  710084            add     #-7Ch, sp, sp
  FFF3F9EF  FBF2C3890000      mov.l   #byte_89C3, r15  ; XREF OUT: 0x000089C3:byte_89C3
  FFF3F9F5  5B2A              movu.b  r2, r10
  FFF3F9F7  71F50E            add     #0Eh, r15, r5
  FFF3F9FA  C7015C            mov.b   r1, 7Ch+var_20[sp]
  FFF3F9FD  A60D              mov.l   r5, 7Ch+var_18[sp]
  FFF3F9FF  62E5              add     #0Eh, r5
  FFF3FA01  5B11              movu.b  r1, r1
  FFF3FA03  EFA2              mov.l   r10, r2
  FFF3FA05  EF39              mov.l   r3, r9
  FFF3FA07  EF46              mov.l   r4, r6
  FFF3FA09  E70F18            mov.l   r15, 7Ch+var_1C[sp]
  FFF3FA0C  A685              mov.l   r5, 7Ch+var_14[sp]
  FFF3FA0E  0577B8FE          bsr.a   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF3FA12  EF02              mov.l   sp, r2
  FFF3FA14  754359            mov.l   #59h, r3 ; 'Y'
  FFF3FA17  05977BFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FA1B  5B66              movu.b  r6, r6
  FFF3FA1D  A68E              mov.l   r6, 7Ch+var_10[sp]
  FFF3FA1F  71A69C            add     #-64h, r10, r6
  FFF3FA22  71A8FF            add     #-1, r10, r8
  FFF3FA25  E7081C            mov.l   r8, 7Ch+var_C[sp]
  FFF3FA28  71A796            add     #-6Ah, r10, r7
  FFF3FA2B  C70878            mov.b   r8, 7Ch+var_4[sp]
  FFF3FA2E  A708              mov.l   sp, 7Ch+var_8[sp]
  FFF3FA30  710B01            add     #7Ch+var_7B, sp, r11
  FFF3FA33  662C              mov.l   #2, r12
loc_FFF3FA35:
  ; XREF IN: 0xFFF3FAFB(Code_Near_Jump)
  FFF3FA35  6608              mov.l   #0, r8
  FFF3FA37  ECB1              mov.l   [r11], r1
  FFF3FA39  755A6A            cmp     #6Ah, r10 ; 'j'
  FFF3FA3C  201F              beq.b   loc_FFF3FA5B  ; XREF OUT: 0xFFF3FA5B:loc_FFF3FA5B
  FFF3FA3E  755A6B            cmp     #6Bh, r10 ; 'k'
  FFF3FA41  201A              beq.b   loc_FFF3FA5B  ; XREF OUT: 0xFFF3FA5B:loc_FFF3FA5B
  FFF3FA43  755A6C            cmp     #6Ch, r10 ; 'l'
  FFF3FA46  16                beq.s   loc_FFF3FA4C  ; XREF OUT: 0xFFF3FA4C:loc_FFF3FA4C
  FFF3FA47  755A6D            cmp     #6Dh, r10 ; 'm'
  FFF3FA4A  211E              bne.b   loc_FFF3FA68  ; XREF OUT: 0xFFF3FA68:loc_FFF3FA68
loc_FFF3FA4C:
  ; XREF IN: 0xFFF3FA46(Code_Near_Jump)
  FFF3FA4C  3956FA            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3FA4F  75511C            cmp     #1Ch, r1
  FFF3FA52  2921              blt.b   loc_FFF3FA73  ; XREF OUT: 0xFFF3FA73:loc_FFF3FA73
  FFF3FA54  75511C            cmp     #1Ch, r1
  FFF3FA57  2A1C              bgt.b   loc_FFF3FA73  ; XREF OUT: 0xFFF3FA73:loc_FFF3FA73
  FFF3FA59  2E0F              bra.b   loc_FFF3FA68  ; XREF OUT: 0xFFF3FA68:loc_FFF3FA68
loc_FFF3FA5B:
  ; XREF IN: 0xFFF3FA3C(Code_Near_Jump), 0xFFF3FA41(Code_Near_Jump)
  FFF3FA5B  3947FA            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3FA5E  755117            cmp     #17h, r1
  FFF3FA61  2912              blt.b   loc_FFF3FA73  ; XREF OUT: 0xFFF3FA73:loc_FFF3FA73
  FFF3FA63  75511B            cmp     #1Bh, r1
  FFF3FA66  2A0D              bgt.b   loc_FFF3FA73  ; XREF OUT: 0xFFF3FA73:loc_FFF3FA73
loc_FFF3FA68:
  ; XREF IN: 0xFFF3FA4A(Code_Near_Jump), 0xFFF3FA59(Code_Near_Jump)
  FFF3FA68  ECB1              mov.l   [r11], r1
  FFF3FA6A  05D6EAFC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3FA6E  7C71              btst    #7, r1
  FFF3FA70  210F              bne.b   loc_FFF3FA7F  ; XREF OUT: 0xFFF3FA7F:loc_FFF3FA7F
  FFF3FA72  09                bra.s   loc_FFF3FA7B  ; XREF OUT: 0xFFF3FA7B:loc_FFF3FA7B
loc_FFF3FA73:
  ; XREF IN: 0xFFF3FA52(Code_Near_Jump), 0xFFF3FA57(Code_Near_Jump), 0xFFF3FA61(Code_Near_Jump), 0xFFF3FA66(Code_Near_Jump)
  FFF3FA73  6618              mov.l   #1, r8
  FFF3FA75  EF81              mov.l   r8, r1
  FFF3FA77  05F5E9FC          bsr.a   sub_FFF0E46C  ; XREF OUT: 0xFFF0E46C:sub_FFF0E46C
loc_FFF3FA7B:
  ; XREF IN: 0xFFF3FA72(Code_Near_Jump)
  FFF3FA7B  6118              cmp     #1, r8
  FFF3FA7D  2177              bne.b   loc_FFF3FAF4  ; XREF OUT: 0xFFF3FAF4:loc_FFF3FAF4
loc_FFF3FA7F:
  ; XREF IN: 0xFFF3FA70(Code_Near_Jump)
  FFF3FA7F  ED0E1B            mov.l   7Ch+var_10[sp], r14
  FFF3FA82  610E              cmp     #0, r14
  FFF3FA84  216E              bne.b   loc_FFF3FAF2  ; XREF OUT: 0xFFF3FAF2:loc_FFF3FAF2
  FFF3FA86  755A64            cmp     #64h, r10 ; 'd'
  FFF3FA89  2815              bge.b   loc_FFF3FA9E  ; XREF OUT: 0xFFF3FA9E:loc_FFF3FA9E
  FFF3FA8B  59015C            movu.b  7Ch+var_20[sp], r1
  FFF3FA8E  EFA2              mov.l   r10, r2
  FFF3FA90  0561B4FE          bsr.a   sub_FFF2AEF1  ; XREF OUT: 0xFFF2AEF1:sub_FFF2AEF1
  FFF3FA94  EF01              mov.l   sp, r1
  FFF3FA96  052F9FFE          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF3FA9A  6613              mov.l   #1, r3
  FFF3FA9C  2E2E              bra.b   loc_FFF3FACA  ; XREF OUT: 0xFFF3FACA:loc_FFF3FACA
loc_FFF3FA9E:
  ; XREF IN: 0xFFF3FA89(Code_Near_Jump)
  FFF3FA9E  755A6A            cmp     #6Ah, r10 ; 'j'
  FFF3FAA1  280B              bge.b   locret_FFF3FAAC  ; XREF OUT: 0xFFF3FAAC:locret_FFF3FAAC
  FFF3FAA3  AF09              mov.l   7Ch+var_8[sp], r1
  FFF3FAA5  5B62              movu.b  r6, r2
  FFF3FAA7  05469FFE          bsr.a   sub_FFF299ED  ; XREF OUT: 0xFFF299ED:sub_FFF299ED
  FFF3FAAB  09                bra.s   loc_FFF3FAB4  ; XREF OUT: 0xFFF3FAB4:loc_FFF3FAB4
locret_FFF3FAAC:
  ; XREF IN: 0xFFF3FAA1(Code_Near_Jump)
  FFF3FAAC  AF09              mov.l   7Ch+var_8[sp], r1
  FFF3FAAE  5B72              movu.b  r7, r2
  FFF3FAB0  05DD9FFE          bsr.a   sub_FFF29A8D  ; XREF OUT: 0xFFF29A8D:sub_FFF29A8D
loc_FFF3FAB4:
  ; XREF IN: 0xFFF3FAAB(Code_Near_Jump)
  FFF3FAB4  6040              sub     #4, sp
  FFF3FAB6  590160            movu.b  80h+var_20[sp], r1
  FFF3FAB9  AF83              mov.l   80h+var_8[sp], r3
  FFF3FABB  F80400            mov.b   #0, 80h+var_80[sp]
  FFF3FABE  6604              mov.l   #0, r4
  FFF3FAC0  EFA2              mov.l   r10, r2
  FFF3FAC2  05B9B3FE          bsr.a   sub_FFF2AE7B  ; XREF OUT: 0xFFF2AE7B:sub_FFF2AE7B
  FFF3FAC6  6240              add     #4, sp
  FFF3FAC8  6603              mov.l   #0, r3
loc_FFF3FACA:
  ; XREF IN: 0xFFF3FA9C(Code_Near_Jump)
  FFF3FACA  AE01              mov.l   7Ch+var_1C[sp], r1
  FFF3FACC  AF02              mov.l   7Ch+var_C[sp], r2
  FFF3FACE  6619              mov.l   #1, r9
  FFF3FAD0  05D0AFFD          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF3FAD4  AE09              mov.l   7Ch+var_18[sp], r1
  FFF3FAD6  AF02              mov.l   7Ch+var_C[sp], r2
  FFF3FAD8  6603              mov.l   #0, r3
  FFF3FADA  05C6AFFD          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF3FADE  B10B              movu.b  7Ch+var_77[sp], r3
  FFF3FAE0  AE81              mov.l   7Ch+var_14[sp], r1
  FFF3FAE2  590278            movu.b  7Ch+var_4[sp], r2
  FFF3FAE5  64F3              and     #0Fh, r3
  FFF3FAE7  0514B8FD          bsr.a   sub_FFF1B2FB  ; XREF OUT: 0xFFF1B2FB:sub_FFF1B2FB
  FFF3FAEB  ED0E27            mov.l   7Ch+arg_0[sp], r14
  FFF3FAEE  F8E401            mov.b   #1, [r14]
  FFF3FAF1  0B                bra.s   loc_FFF3FAF4  ; XREF OUT: 0xFFF3FAF4:loc_FFF3FAF4
loc_FFF3FAF2:
  ; XREF IN: 0xFFF3FA84(Code_Near_Jump)
  FFF3FAF2  6609              mov.l   #0, r9
loc_FFF3FAF4:
  ; XREF IN: 0xFFF3FA7D(Code_Near_Jump), 0xFFF3FAF1(Code_Near_Jump)
  FFF3FAF4  71BB24            add     #24h, r11, r11 ; '$'
  FFF3FAF7  5B91              movu.b  r9, r1
  FFF3FAF9  601C              sub     #1, r12
  FFF3FAFB  3B3AFF            bne.w   loc_FFF3FA35  ; XREF OUT: 0xFFF3FA35:loc_FFF3FA35
  FFF3FAFE  3F6C26            rtsd    #98h, r6-r12
