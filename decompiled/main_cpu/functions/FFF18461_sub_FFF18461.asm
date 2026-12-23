; ============================================================================
; Function: sub_FFF18461
; Address:  0xFFF18461 - 0xFFF185E6 (size=389 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1269F (sub_FFF1268F) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF197BC (sub_FFF197BC) [Code_Near_Call]
;   -> 0xFFF197B1 (sub_FFF197B1) [Code_Near_Call]
;   -> 0xFFF197DE (sub_FFF197DE) [Code_Near_Call]
; ============================================================================

sub_FFF18461:
  ; XREF IN: 0xFFF1269F(Code_Near_Call)
  FFF18461  6E6A              pushm   r6-r10
  FFF18463  60C0              sub     #0Ch, sp
  FFF18465  FBA2EAD50000      mov.l   #byte_D5EA, r10  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1846B  59A10F            movu.b  0Fh[r10], r1
  FFF1846E  FB426882F9FF      mov.l   #unk_FFF98268, r4  ; XREF OUT: 0xFFF98268:unk_FFF98268
  FFF18474  EF15              mov.l   r1, r5
  FFF18476  64F5              and     #0Fh, r5
  FFF18478  6335              mul     #3, r5
  FFF1847A  4B54              add     r5, r4
  FFF1847C  F54702            btst    #7, 2[r4].b
  FFF1847F  FCDB52            scgeu.l r5
  FFF18482  64F1              and     #0Fh, r1
  FFF18484  EF56              mov.l   r5, r6
  FFF18486  053860FF          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF1848A  6605              mov.l   #0, r5
  FFF1848C  6101              cmp     #0, r1
  FFF1848E  17                beq.s   loc_FFF18495  ; XREF OUT: 0xFFF18495:loc_FFF18495
  FFF1848F  F5A710            btst    #7, 10h[r10].b
  FFF18492  FCDB52            scgeu.l r5
loc_FFF18495:
  ; XREF IN: 0xFFF1848E(Code_Near_Jump)
  FFF18495  EF52              mov.l   r5, r2
  FFF18497  6106              cmp     #0, r6
  FFF18499  2016              beq.b   loc_FFF184AF  ; XREF OUT: 0xFFF184AF:loc_FFF184AF
  FFF1849B  FB321AC30000      mov.l   #byte_C31A, r3  ; XREF OUT: 0x0000C31A:byte_C31A
  FFF184A1  FEC235            movu.b  [r2, r3], r5
  FFF184A4  FB4282AEF9FF      mov.l   #unk_FFF9AE82, r4  ; XREF OUT: 0xFFF9AE82:unk_FFF9AE82
  FFF184AA  4B54              add     r5, r4
  FFF184AC  C040              mov.b   [r4], 0Ch+var_C[sp]
  FFF184AE  09                bra.s   loc_FFF184B7  ; XREF OUT: 0xFFF184B7:loc_FFF184B7
loc_FFF184AF:
  ; XREF IN: 0xFFF18499(Code_Near_Jump)
  FFF184AF  FB5286AEF9FF      mov.l   #unk_FFF9AE86, r5  ; XREF OUT: 0xFFF9AE86:unk_FFF9AE86
  FFF184B5  C050              mov.b   [r5], 0Ch+var_C[sp]
loc_FFF184B7:
  ; XREF IN: 0xFFF184AE(Code_Near_Jump)
  FFF184B7  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF184BD  5845              movu.b  [r4], r5
  FFF184BF  6607              mov.l   #0, r7
  FFF184C1  6618              mov.l   #1, r8
  FFF184C3  E40001            mov.l   0Ch+var_C[sp], 0Ch+var_8[sp]
  FFF184C6  EF76              mov.l   r7, r6
  FFF184C8  EF89              mov.l   r8, r9
  FFF184CA  6115              cmp     #1, r5
  FFF184CC  3AED00            beq.w   loc_FFF185B9  ; XREF OUT: 0xFFF185B9:loc_FFF185B9
  FFF184CF  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF184D5  F447              btst    #7, [r4].b
  FFF184D7  3AA600            beq.w   loc_FFF1857D  ; XREF OUT: 0xFFF1857D:loc_FFF1857D
  FFF184DA  FB327EDA0000      mov.l   #byte_DA7E, r3  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF184E0  D43004            mov.w   [r3], 0Ch+var_4[sp]
  FFF184E3  F10D09            bclr    #5, 0Ch+var_3[sp].b
  FFF184E6  F10E09            bclr    #6, 0Ch+var_3[sp].b
  FFF184E9  59A50F            movu.b  0Fh[r10], r5
  FFF184EC  64F5              and     #0Fh, r5
  FFF184EE  F10B09            bclr    #3, 0Ch+var_3[sp].b
  FFF184F1  6175              cmp     #7, r5
  FFF184F3  1E                bne.s   loc_FFF184F9  ; XREF OUT: 0xFFF184F9:loc_FFF184F9
  FFF184F4  F443              btst    #3, [r4].b
  FFF184F6  3BCD00            bne.w   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
loc_FFF184F9:
  ; XREF IN: 0xFFF184F3(Code_Near_Jump)
  FFF184F9  FB5280DA0000      mov.l   #byte_DA80, r5  ; XREF OUT: 0x0000DA80:byte_DA80
  FFF184FF  F55101            btst    #1, 1[r5].b
  FFF18502  3BC100            bne.w   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF18505  F451              btst    #1, [r5].b
  FFF18507  3BBC00            bne.w   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF1850A  F55201            btst    #2, 1[r5].b
  FFF1850D  3BAE00            bne.w   loc_FFF185BB  ; XREF OUT: 0xFFF185BB:loc_FFF185BB
  FFF18510  051F0205          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF18514  6101              cmp     #0, r1
  FFF18516  12                beq.s   loc_FFF18520  ; XREF OUT: 0xFFF18520:loc_FFF18520
  FFF18517  05C7C002          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF1851B  6101              cmp     #0, r1
  FFF1851D  3B9E00            bne.w   loc_FFF185BB  ; XREF OUT: 0xFFF185BB:loc_FFF185BB
loc_FFF18520:
  ; XREF IN: 0xFFF18516(Code_Near_Jump)
  FFF18520  FB327EDA0000      mov.l   #byte_DA7E, r3  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF18526  F53501            btst    #5, 1[r3].b
  FFF18529  19                bne.s   loc_FFF18532  ; XREF OUT: 0xFFF18532:loc_FFF18532
  FFF1852A  F53601            btst    #6, 1[r3].b
  FFF1852D  1D                bne.s   loc_FFF18532  ; XREF OUT: 0xFFF18532:loc_FFF18532
  FFF1852E  F53301            btst    #3, 1[r3].b
  FFF18531  10                beq.s   loc_FFF18539  ; XREF OUT: 0xFFF18539:loc_FFF18539
loc_FFF18532:
  ; XREF IN: 0xFFF18529(Code_Near_Jump), 0xFFF1852D(Code_Near_Jump)
  FFF18532  B904              movu.w  0Ch+var_4[sp], r4
  FFF18534  6104              cmp     #0, r4
  FFF18536  3A8D00            beq.w   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
loc_FFF18539:
  ; XREF IN: 0xFFF18531(Code_Near_Jump)
  FFF18539  FB5280DA0000      mov.l   #byte_DA80, r5  ; XREF OUT: 0x0000DA80:byte_DA80
  FFF1853F  F454              btst    #4, [r5].b
  FFF18541  10                beq.s   loc_FFF18549  ; XREF OUT: 0xFFF18549:loc_FFF18549
  FFF18542  6609              mov.l   #0, r9
  FFF18544  397812            bsr.w   sub_FFF197BC  ; XREF OUT: 0xFFF197BC:sub_FFF197BC
  FFF18547  2E32              bra.b   loc_FFF18579  ; XREF OUT: 0xFFF18579:loc_FFF18579
loc_FFF18549:
  ; XREF IN: 0xFFF18541(Code_Near_Jump)
  FFF18549  F50704            btst    #7, 0Ch+var_8[sp].b
  FFF1854C  200C              beq.b   loc_FFF18558  ; XREF OUT: 0xFFF18558:loc_FFF18558
  FFF1854E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18554  B0C7              movu.b  2[r4], r7
  FFF18556  6608              mov.l   #0, r8
loc_FFF18558:
  ; XREF IN: 0xFFF1854C(Code_Near_Jump)
  FFF18558  F50604            btst    #6, 0Ch+var_8[sp].b
  FFF1855B  10                beq.s   loc_FFF18563  ; XREF OUT: 0xFFF18563:loc_FFF18563
  FFF1855C  395512            bsr.w   sub_FFF197B1  ; XREF OUT: 0xFFF197B1:sub_FFF197B1
  FFF1855F  EF16              mov.l   r1, r6
  FFF18561  6609              mov.l   #0, r9
loc_FFF18563:
  ; XREF IN: 0xFFF1855B(Code_Near_Jump)
  FFF18563  F50504            btst    #5, 0Ch+var_8[sp].b
  FFF18566  205D              beq.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF18568  FB42E0DA0000      mov.l   #byte_DAE0, r4  ; XREF OUT: 0x0000DAE0:byte_DAE0
  FFF1856E  5845              movu.b  [r4], r5
  FFF18570  6105              cmp     #0, r5
  FFF18572  2051              beq.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF18574  6609              mov.l   #0, r9
  FFF18576  396812            bsr.w   sub_FFF197DE  ; XREF OUT: 0xFFF197DE:sub_FFF197DE
loc_FFF18579:
  ; XREF IN: 0xFFF18547(Code_Near_Jump)
  FFF18579  EF16              mov.l   r1, r6
  FFF1857B  2E48              bra.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
loc_FFF1857D:
  ; XREF IN: 0xFFF184D7(Code_Near_Jump)
  FFF1857D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18583  B94D              movu.w  0Ah[r4], r5
  FFF18585  755538            cmp     #38h, r5 ; '8'
  FFF18588  202A              beq.b   loc_FFF185B2  ; XREF OUT: 0xFFF185B2:loc_FFF185B2
  FFF1858A  75553C            cmp     #3Ch, r5 ; '<'
  FFF1858D  2025              beq.b   loc_FFF185B2  ; XREF OUT: 0xFFF185B2:loc_FFF185B2
  FFF1858F  F50704            btst    #7, 0Ch+var_8[sp].b
  FFF18592  2031              beq.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF18594  6102              cmp     #0, r2
  FFF18596  212D              bne.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF18598  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1859E  F55701            btst    #7, 1[r5].b
  FFF185A1  2022              beq.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
  FFF185A3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF185A9  5A456B01          movu.b  16Bh[r4], r5
  FFF185AD  6105              cmp     #0, r5
  FFF185AF  1A                bne.s   loc_FFF185B9  ; XREF OUT: 0xFFF185B9:loc_FFF185B9
  FFF185B0  2E13              bra.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
loc_FFF185B2:
  ; XREF IN: 0xFFF18588(Code_Near_Jump), 0xFFF1858D(Code_Near_Jump)
  FFF185B2  594742            movu.b  42h[r4], r7
  FFF185B5  6608              mov.l   #0, r8
  FFF185B7  2E0C              bra.b   loc_FFF185C3  ; XREF OUT: 0xFFF185C3:loc_FFF185C3
loc_FFF185B9:
  ; XREF IN: 0xFFF184CC(Code_Near_Jump), 0xFFF185AF(Code_Near_Jump)
  FFF185B9  6608              mov.l   #0, r8
loc_FFF185BB:
  ; XREF IN: 0xFFF1850D(Code_Near_Jump), 0xFFF1851D(Code_Near_Jump)
  FFF185BB  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF185C1  B0C7              movu.b  2[r4], r7
loc_FFF185C3:
  ; XREF IN: 0xFFF184F6(Code_Near_Jump), 0xFFF18502(Code_Near_Jump), 0xFFF18507(Code_Near_Jump), 0xFFF18536(Code_Near_Jump), 0xFFF18566(Code_Near_Jump), 0xFFF18572(Code_Near_Jump), 0xFFF1857B(Code_Near_Jump), 0xFFF18592(Code_Near_Jump), ... (+4)
  FFF185C3  FB427F8D0000      mov.l   #byte_8D7F, r4  ; XREF OUT: 0x00008D7F:byte_8D7F
  FFF185C9  FB52808D0000      mov.l   #byte_8D80, r5  ; XREF OUT: 0x00008D80:byte_8D80
  FFF185CF  C347              mov.b   r7, [r4]
  FFF185D1  FB427D8D0000      mov.l   #byte_8D7D, r4  ; XREF OUT: 0x00008D7D:byte_8D7D
  FFF185D7  C358              mov.b   r8, [r5]
  FFF185D9  FB52818D0000      mov.l   #byte_8D81, r5  ; XREF OUT: 0x00008D81:byte_8D81
  FFF185DF  C346              mov.b   r6, [r4]
  FFF185E1  C359              mov.b   r9, [r5]
  FFF185E3  3F6A08            rtsd    #20h, r6-r10
