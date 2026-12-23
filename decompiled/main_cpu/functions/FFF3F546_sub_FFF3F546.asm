; ============================================================================
; Function: sub_FFF3F546
; Address:  0xFFF3F546 - 0xFFF3F656 (size=272 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF17D5D (sub_FFF17D5D) [Code_Near_Call]
; ============================================================================

sub_FFF3F546:
  ; XREF IN: 0xFFF3F511(Code_Near_Call)
  FFF3F546  6E6B              pushm   r6-r11
  FFF3F548  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F54E  FB62EAD50000      mov.l   #byte_D5EA, r6  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF3F554  6603              mov.l   #0, r3
  FFF3F556  F446              btst    #6, [r4].b
  FFF3F558  13                beq.s   loc_FFF3F55B  ; XREF OUT: 0xFFF3F55B:loc_FFF3F55B
  FFF3F559  6633              mov.l   #3, r3
loc_FFF3F55B:
  ; XREF IN: 0xFFF3F558(Code_Near_Jump)
  FFF3F55B  FBF2A8D50000      mov.l   #byte_D5A8, r15  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F561  F4F7              btst    #7, [r15].b
  FFF3F563  14                beq.s   loc_FFF3F567  ; XREF OUT: 0xFFF3F567:loc_FFF3F567
  FFF3F564  6223              add     #2, r3
  FFF3F566  0E                bra.s   loc_FFF3F56C  ; XREF OUT: 0xFFF3F56C:loc_FFF3F56C
loc_FFF3F567:
  ; XREF IN: 0xFFF3F563(Code_Near_Jump)
  FFF3F567  F4F6              btst    #6, [r15].b
  FFF3F569  13                beq.s   loc_FFF3F56C  ; XREF OUT: 0xFFF3F56C:loc_FFF3F56C
  FFF3F56A  6213              add     #1, r3
loc_FFF3F56C:
  ; XREF IN: 0xFFF3F566(Code_Near_Jump), 0xFFF3F569(Code_Near_Jump)
  FFF3F56C  F447              btst    #7, [r4].b
  FFF3F56E  FCDB52            scgeu.l r5
  FFF3F571  EF5A              mov.l   r5, r10
  FFF3F573  5B35              movu.b  r3, r5
  FFF3F575  FB42C1CBF9FF      mov.l   #unk_FFF9CBC1, r4  ; XREF OUT: 0xFFF9CBC1:unk_FFF9CBC1
  FFF3F57B  6335              mul     #3, r5
  FFF3F57D  4B54              add     r5, r4
  FFF3F57F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F585  CC59              mov.b   [r5], r9
  FFF3F587  FBB2BFD30000      mov.l   #byte_D3BF, r11  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F58D  6638              mov.l   #3, r8
  FFF3F58F  6607              mov.l   #0, r7
loc_FFF3F591:
  ; XREF IN: 0xFFF3F5C0(Code_Near_Jump)
  FFF3F591  5845              movu.b  [r4], r5
  FFF3F593  FF2167            add     r6, r7, r1
  FFF3F596  EFB2              mov.l   r11, r2
  FFF3F598  6115              cmp     #1, r5
  FFF3F59A  1C                bne.s   loc_FFF3F59E  ; XREF OUT: 0xFFF3F59E:loc_FFF3F59E
  FFF3F59B  71B224            add     #24h, r11, r2 ; '$'
loc_FFF3F59E:
  ; XREF IN: 0xFFF3F59A(Code_Near_Jump)
  FFF3F59E  C319              mov.b   r9, [r1]
  FFF3F5A0  610A              cmp     #0, r10
  FFF3F5A2  2118              bne.b   loc_FFF3F5BA  ; XREF OUT: 0xFFF3F5BA:loc_FFF3F5BA
  FFF3F5A4  712305            add     #5, r2, r3
  FFF3F5A7  D43101            mov.w   [r3], 2[r1]
  FFF3F5AA  C5210401          mov.b   4[r2], 1[r1]
  FFF3F5AE  C5210704          mov.b   7[r2], 4[r1]
  FFF3F5B2  C5210805          mov.b   8[r2], 5[r1]
  FFF3F5B6  C5210906          mov.b   9[r2], 6[r1]
loc_FFF3F5BA:
  ; XREF IN: 0xFFF3F5A2(Code_Near_Jump)
  FFF3F5BA  6277              add     #7, r7
  FFF3F5BC  6214              add     #1, r4
  FFF3F5BE  6018              sub     #1, r8
  FFF3F5C0  21D1              bne.b   loc_FFF3F591  ; XREF OUT: 0xFFF3F591:loc_FFF3F591
  FFF3F5C2  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF3F5C8  F457              btst    #7, [r5].b
  FFF3F5CA  210C              bne.b   loc_FFF3F5D6  ; XREF OUT: 0xFFF3F5D6:loc_FFF3F5D6
  FFF3F5CC  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF3F5D2  F457              btst    #7, [r5].b
  FFF3F5D4  201F              beq.b   loc_FFF3F5F3  ; XREF OUT: 0xFFF3F5F3:loc_FFF3F5F3
loc_FFF3F5D6:
  ; XREF IN: 0xFFF3F5CA(Code_Near_Jump)
  FFF3F5D6  F5670E            btst    #7, 0Eh[r6].b
  FFF3F5D9  210C              bne.b   loc_FFF3F5E5  ; XREF OUT: 0xFFF3F5E5:loc_FFF3F5E5
  FFF3F5DB  B3EC              movu.b  0Fh[r6], r4
  FFF3F5DD  7624F000          and     #0F0h, r4
  FFF3F5E1  7814              bset    #1, r4
  FFF3F5E3  83EC              mov.b   r4, 0Fh[r6]
loc_FFF3F5E5:
  ; XREF IN: 0xFFF3F5D9(Code_Near_Jump)
  FFF3F5E5  F467              btst    #7, [r6].b
  FFF3F5E7  210C              bne.b   loc_FFF3F5F3  ; XREF OUT: 0xFFF3F5F3:loc_FFF3F5F3
  FFF3F5E9  B06C              movu.b  1[r6], r4
  FFF3F5EB  7624F000          and     #0F0h, r4
  FFF3F5EF  7814              bset    #1, r4
  FFF3F5F1  806C              mov.b   r4, 1[r6]
loc_FFF3F5F3:
  ; XREF IN: 0xFFF3F5D4(Code_Near_Jump), 0xFFF3F5E7(Code_Near_Jump)
  FFF3F5F3  05D2EEFF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3F5F7  6101              cmp     #0, r1
  FFF3F5F9  2039              beq.b   loc_FFF3F632  ; XREF OUT: 0xFFF3F632:loc_FFF3F632
  FFF3F5FB  F5670E            btst    #7, 0Eh[r6].b
  FFF3F5FE  2134              bne.b   loc_FFF3F632  ; XREF OUT: 0xFFF3F632:loc_FFF3F632
  FFF3F600  716707            add     #7, r6, r7
  FFF3F603  71620E            add     #0Eh, r6, r2
  FFF3F606  EF71              mov.l   r7, r1
  FFF3F608  6673              mov.l   #7, r3
  FFF3F60A  7F8F              smovf
  FFF3F60C  EF72              mov.l   r7, r2
  FFF3F60E  EF61              mov.l   r6, r1
  FFF3F610  6673              mov.l   #7, r3
  FFF3F612  7F8F              smovf
  FFF3F614  FBF2A8D50000      mov.l   #byte_D5A8, r15  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F61A  B3ED              movu.b  0Fh[r6], r5
  FFF3F61C  7625F000          and     #0F0h, r5
  FFF3F620  7825              bset    #2, r5
  FFF3F622  83ED              mov.b   r5, 0Fh[r6]
  FFF3F624  F4F7              btst    #7, [r15].b
  FFF3F626  200C              beq.b   loc_FFF3F632  ; XREF OUT: 0xFFF3F632:loc_FFF3F632
  FFF3F628  B06C              movu.b  1[r6], r4
  FFF3F62A  7624F000          and     #0F0h, r4
  FFF3F62E  7824              bset    #2, r4
  FFF3F630  806C              mov.b   r4, 1[r6]
loc_FFF3F632:
  ; XREF IN: 0xFFF3F5F9(Code_Near_Jump), 0xFFF3F5FE(Code_Near_Jump), 0xFFF3F626(Code_Near_Jump)
  FFF3F632  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF3F638  F457              btst    #7, [r5].b
  FFF3F63A  2019              beq.b   loc_FFF3F653  ; XREF OUT: 0xFFF3F653:loc_FFF3F653
  FFF3F63C  F5670E            btst    #7, 0Eh[r6].b
  FFF3F63F  210D              bne.b   loc_FFF3F64C  ; XREF OUT: 0xFFF3F64C:loc_FFF3F64C
  FFF3F641  B3E9              movu.b  0Fh[r6], r1
  FFF3F643  64F1              and     #0Fh, r1
  FFF3F645  0534EEFC          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF3F649  6111              cmp     #1, r1
  FFF3F64B  10                beq.s   loc_FFF3F653  ; XREF OUT: 0xFFF3F653:loc_FFF3F653
loc_FFF3F64C:
  ; XREF IN: 0xFFF3F63F(Code_Near_Jump)
  FFF3F64C  051187FD          bsr.a   sub_FFF17D5D  ; XREF OUT: 0xFFF17D5D:sub_FFF17D5D
  FFF3F650  3F6B06            rtsd    #18h, r6-r11
loc_FFF3F653:
  ; XREF IN: 0xFFF3F63A(Code_Near_Jump), 0xFFF3F64B(Code_Near_Jump)
  FFF3F653  3F6B06            rtsd    #18h, r6-r11
