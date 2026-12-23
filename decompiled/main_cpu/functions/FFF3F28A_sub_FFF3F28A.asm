; ============================================================================
; Function: sub_FFF3F28A
; Address:  0xFFF3F28A - 0xFFF3F3F3 (size=361 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF04878 (sub_FFF04829) [Code_Near_Call]
;   <- 0xFFF1BD91 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF21BB7 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF3E692 (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EF3D (sub_FFF3EF3B) [Code_Near_Call]
;   <- 0xFFF41C5A (sub_FFF4184B) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF3F41C (sub_FFF3F41C) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3F6F6 (sub_FFF3F6F6) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF36683 (sub_FFF36683) [Code_Near_Call]
;   -> 0xFFF04D5B (sub_FFF04D5B) [Code_Near_Call]
;   -> 0xFFF41E6D (sub_FFF41E6D) [Code_Near_Call]
;   -> 0xFFF3F726 (sub_FFF3F726) [Code_Near_Call]
;   -> 0xFFF434CD (sub_FFF434CD) [Code_Near_Call]
; ============================================================================

sub_FFF3F28A:
  ; XREF IN: 0xFFF04878(Code_Near_Call), 0xFFF1BD91(Code_Near_Call), 0xFFF21BB7(Code_Near_Call), 0xFFF3E692(Code_Near_Call), 0xFFF3EF3D(Code_Near_Call), 0xFFF41C5A(Code_Near_Call)
  FFF3F28A  6E68              pushm   r6-r8
  FFF3F28C  FB72BED30000      mov.l   #byte_D3BE, r7  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F292  5B11              movu.b  r1, r1
  FFF3F294  F477              btst    #7, [r7].b
  FFF3F296  FCDB52            scgeu.l r5
  FFF3F299  6101              cmp     #0, r1
  FFF3F29B  202C              beq.b   loc_FFF3F2C7  ; XREF OUT: 0xFFF3F2C7:loc_FFF3F2C7
  FFF3F29D  6105              cmp     #0, r5
  FFF3F29F  2128              bne.b   loc_FFF3F2C7  ; XREF OUT: 0xFFF3F2C7:loc_FFF3F2C7
  FFF3F2A1  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F2A7  EC51              mov.l   [r5], r1
  FFF3F2A9  39F901            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3F2AC  FB42E5D50000      mov.l   #byte_D5E5, r4  ; XREF OUT: 0x0000D5E5:byte_D5E5
  FFF3F2B2  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F2B8  C341              mov.b   r1, [r4]
  FFF3F2BA  AA59              mov.l   24h[r5], r1
  FFF3F2BC  39E601            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3F2BF  FB42E6D50000      mov.l   #byte_D5E6, r4  ; XREF OUT: 0x0000D5E6:byte_D5E6
  FFF3F2C5  C341              mov.b   r1, [r4]
loc_FFF3F2C7:
  ; XREF IN: 0xFFF3F29B(Code_Near_Jump), 0xFFF3F29F(Code_Near_Jump)
  FFF3F2C7  FB82AFD50000      mov.l   #byte_D5AF, r8  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF3F2CD  F477              btst    #7, [r7].b
  FFF3F2CF  FCDB52            scgeu.l r5
  FFF3F2D2  F88400            mov.b   #0, [r8]
  FFF3F2D5  715300            add     #0, r5, r3
  FFF3F2D8  2134              bne.b   loc_FFF3F30C  ; XREF OUT: 0xFFF3F30C:loc_FFF3F30C
  FFF3F2DA  F476              btst    #6, [r7].b
  FFF3F2DC  2130              bne.b   loc_FFF3F30C  ; XREF OUT: 0xFFF3F30C:loc_FFF3F30C
  FFF3F2DE  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F2E4  B14D              movu.b  5[r4], r5
  FFF3F2E6  6DD5              shll    #1Dh, r5
  FFF3F2E8  69E5              shlr    #1Eh, r5
  FFF3F2EA  5B54              movu.b  r5, r4
  FFF3F2EC  6104              cmp     #0, r4
  FFF3F2EE  201E              beq.b   loc_FFF3F30C  ; XREF OUT: 0xFFF3F30C:loc_FFF3F30C
  FFF3F2F0  392C01            bsr.w   sub_FFF3F41C  ; XREF OUT: 0xFFF3F41C:sub_FFF3F41C
  FFF3F2F3  FB5248080000      mov.l   #byte_848, r5  ; XREF OUT: 0x00000848:byte_848
  FFF3F2F9  E351              mov.l   r1, [r5]
  FFF3F2FB  0545F2FC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3F2FF  F477              btst    #7, [r7].b
  FFF3F301  FCDB52            scgeu.l r5
  FFF3F304  EF53              mov.l   r5, r3
  FFF3F306  7C71              btst    #7, r1
  FFF3F308  14                beq.s   loc_FFF3F30C  ; XREF OUT: 0xFFF3F30C:loc_FFF3F30C
  FFF3F309  F88401            mov.b   #1, [r8]
loc_FFF3F30C:
  ; XREF IN: 0xFFF3F2D8(Code_Near_Jump), 0xFFF3F2DC(Code_Near_Jump), 0xFFF3F2EE(Code_Near_Jump), 0xFFF3F308(Code_Near_Jump)
  FFF3F30C  6103              cmp     #0, r3
  FFF3F30E  3B9600            bne.w   loc_FFF3F3A4  ; XREF OUT: 0xFFF3F3A4:loc_FFF3F3A4
  FFF3F311  FB42E5D50000      mov.l   #byte_D5E5, r4  ; XREF OUT: 0x0000D5E5:byte_D5E5
  FFF3F317  5841              movu.b  [r4], r1
  FFF3F319  EF16              mov.l   r1, r6
  FFF3F31B  F476              btst    #6, [r7].b
  FFF3F31D  200C              beq.b   loc_FFF3F329  ; XREF OUT: 0xFFF3F329:loc_FFF3F329
  FFF3F31F  FB42E6D50000      mov.l   #byte_D5E6, r4  ; XREF OUT: 0x0000D5E6:byte_D5E6
  FFF3F325  5841              movu.b  [r4], r1
  FFF3F327  2E25              bra.b   loc_FFF3F34C  ; XREF OUT: 0xFFF3F34C:loc_FFF3F34C
loc_FFF3F329:
  ; XREF IN: 0xFFF3F31D(Code_Near_Jump)
  FFF3F329  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F32F  B14D              movu.b  5[r4], r5
  FFF3F331  6DD5              shll    #1Dh, r5
  FFF3F333  69E5              shlr    #1Eh, r5
  FFF3F335  5B54              movu.b  r5, r4
  FFF3F337  6104              cmp     #0, r4
  FFF3F339  2013              beq.b   loc_FFF3F34C  ; XREF OUT: 0xFFF3F34C:loc_FFF3F34C
  FFF3F33B  5885              movu.b  [r8], r5
  FFF3F33D  6105              cmp     #0, r5
  FFF3F33F  210D              bne.b   loc_FFF3F34C  ; XREF OUT: 0xFFF3F34C:loc_FFF3F34C
  FFF3F341  FB5248080000      mov.l   #byte_848, r5  ; XREF OUT: 0x00000848:byte_848
  FFF3F347  EC51              mov.l   [r5], r1
  FFF3F349  395901            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
loc_FFF3F34C:
  ; XREF IN: 0xFFF3F327(Code_Near_Jump), 0xFFF3F339(Code_Near_Jump), 0xFFF3F33F(Code_Near_Jump)
  FFF3F34C  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F352  F447              btst    #7, [r4].b
  FFF3F354  FCDB52            scgeu.l r5
  FFF3F357  EF52              mov.l   r5, r2
  FFF3F359  F446              btst    #6, [r4].b
  FFF3F35B  FCDB52            scgeu.l r5
  FFF3F35E  FB82E8D50000      mov.l   #byte_D5E8, r8  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF3F364  EF54              mov.l   r5, r4
  FFF3F366  FC3B25            not     r2, r5
  FFF3F369  C381              mov.b   r1, [r8]
  FFF3F36B  EF63              mov.l   r6, r3
  FFF3F36D  FC3345            tst     r4, r5
  FFF3F370  13                beq.s   loc_FFF3F373  ; XREF OUT: 0xFFF3F373:loc_FFF3F373
  FFF3F371  EF13              mov.l   r1, r3
loc_FFF3F373:
  ; XREF IN: 0xFFF3F370(Code_Near_Jump)
  FFF3F373  FBF2E9D50000      mov.l   #byte_D5E9, r15  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF3F379  C3F3              mov.b   r3, [r15]
  FFF3F37B  EF63              mov.l   r6, r3
  FFF3F37D  5742              or      r4, r2
  FFF3F37F  13                beq.s   loc_FFF3F382  ; XREF OUT: 0xFFF3F382:loc_FFF3F382
  FFF3F380  EF13              mov.l   r1, r3
loc_FFF3F382:
  ; XREF IN: 0xFFF3F37F(Code_Near_Jump)
  FFF3F382  FB22E7D50000      mov.l   #byte_D5E7, r2  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF3F388  C323              mov.b   r3, [r2]
  FFF3F38A  053BF1FF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3F38E  6101              cmp     #0, r1
  FFF3F390  2014              beq.b   loc_FFF3F3A4  ; XREF OUT: 0xFFF3F3A4:loc_FFF3F3A4
  FFF3F392  5885              movu.b  [r8], r5
  FFF3F394  FB22E7D50000      mov.l   #byte_D5E7, r2  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF3F39A  FBF2E9D50000      mov.l   #byte_D5E9, r15  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF3F3A0  C325              mov.b   r5, [r2]
  FFF3F3A2  C3F5              mov.b   r5, [r15]
loc_FFF3F3A4:
  ; XREF IN: 0xFFF3F30E(Code_Near_Jump), 0xFFF3F390(Code_Near_Jump)
  FFF3F3A4  F477              btst    #7, [r7].b
  FFF3F3A6  211A              bne.b   loc_FFF3F3C0  ; XREF OUT: 0xFFF3F3C0:loc_FFF3F3C0
  FFF3F3A8  394E03            bsr.w   sub_FFF3F6F6  ; XREF OUT: 0xFFF3F6F6:sub_FFF3F6F6
  FFF3F3AB  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF3F3B1  068441            cmp     [r4].l, r1
  FFF3F3B4  200C              beq.b   loc_FFF3F3C0  ; XREF OUT: 0xFFF3F3C0:loc_FFF3F3C0
  FFF3F3B6  E341              mov.l   r1, [r4]
  FFF3F3B8  0518E6FF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF3F3BC  05317BFC          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
loc_FFF3F3C0:
  ; XREF IN: 0xFFF3F3A6(Code_Near_Jump), 0xFFF3F3B4(Code_Near_Jump)
  FFF3F3C0  05C372FF          bsr.a   sub_FFF36683  ; XREF OUT: 0xFFF36683:sub_FFF36683
  FFF3F3C4  059759FC          bsr.a   sub_FFF04D5B  ; XREF OUT: 0xFFF04D5B:sub_FFF04D5B
  FFF3F3C8  05A52A00          bsr.a   sub_FFF41E6D  ; XREF OUT: 0xFFF41E6D:sub_FFF41E6D
  FFF3F3CC  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF3F3D2  5845              movu.b  [r4], r5
  FFF3F3D4  6105              cmp     #0, r5
  FFF3F3D6  211A              bne.b   loc_FFF3F3F0  ; XREF OUT: 0xFFF3F3F0:loc_FFF3F3F0
  FFF3F3D8  FB22E7D50000      mov.l   #byte_D5E7, r2  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF3F3DE  5821              movu.b  [r2], r1
  FFF3F3E0  394603            bsr.w   sub_FFF3F726  ; XREF OUT: 0xFFF3F726:sub_FFF3F726
  FFF3F3E3  FB42E1C20000      mov.l   #byte_C2E1, r4  ; XREF OUT: 0x0000C2E1:byte_C2E1
  FFF3F3E9  FEC141            movu.b  [r1, r4], r1
  FFF3F3EC  05E14000          bsr.a   sub_FFF434CD  ; XREF OUT: 0xFFF434CD:sub_FFF434CD
loc_FFF3F3F0:
  ; XREF IN: 0xFFF3F3D6(Code_Near_Jump)
  FFF3F3F0  3F6803            rtsd    #0Ch, r6-r8
