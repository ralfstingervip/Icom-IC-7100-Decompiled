; ============================================================================
; Function: sub_FFF3A59C
; Address:  0xFFF3A59C - 0xFFF3A690 (size=244 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A581 (sub_FFF3A52A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0FABC (sub_FFF0FABC) [Code_Near_Call]
;   -> 0xFFF0FAA4 (sub_FFF0FAA4) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
;   -> 0xFFF3A7FA (sub_FFF3A7FA) [Code_Near_Call]
; ============================================================================

sub_FFF3A59C:
  ; XREF IN: 0xFFF3A581(Code_Near_Call)
  FFF3A59C  6E6D              pushm   r6-r13
  FFF3A59E  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3A5A4  F84400            mov.b   #0, [r4]
  FFF3A5A7  056B4400          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3A5AB  FBC2CFC00000      mov.l   #byte_C0CF, r12  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A5B1  59C532            movu.b  32h[r12], r5
  FFF3A5B4  6D95              shll    #19h, r5
  FFF3A5B6  69C5              shlr    #1Ch, r5
  FFF3A5B8  6445              and     #4, r5
  FFF3A5BA  2014              beq.b   loc_FFF3A5CE  ; XREF OUT: 0xFFF3A5CE:loc_FFF3A5CE
  FFF3A5BC  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF3A5C2  5845              movu.b  [r4], r5
  FFF3A5C4  665B              mov.l   #5, r11
  FFF3A5C6  6105              cmp     #0, r5
  FFF3A5C8  2015              beq.b   loc_FFF3A5DD  ; XREF OUT: 0xFFF3A5DD:loc_FFF3A5DD
  FFF3A5CA  663B              mov.l   #3, r11
  FFF3A5CC  2E11              bra.b   loc_FFF3A5DD  ; XREF OUT: 0xFFF3A5DD:loc_FFF3A5DD
loc_FFF3A5CE:
  ; XREF IN: 0xFFF3A5BA(Code_Near_Jump)
  FFF3A5CE  6611              mov.l   #1, r1
  FFF3A5D0  05EC54FD          bsr.a   sub_FFF0FABC  ; XREF OUT: 0xFFF0FABC:sub_FFF0FABC
  FFF3A5D4  FB5223CAF9FF      mov.l   #unk_FFF9CA23, r5  ; XREF OUT: 0xFFF9CA23:unk_FFF9CA23
  FFF3A5DA  FEC15B            movu.b  [r1, r5], r11
loc_FFF3A5DD:
  ; XREF IN: 0xFFF3A5C8(Code_Near_Jump), 0xFFF3A5CC(Code_Near_Jump)
  FFF3A5DD  FBD288080000      mov.l   #byte_888, r13  ; XREF OUT: 0x00000888:byte_888
  FFF3A5E3  59D50E            movu.b  0Eh[r13], r5
  FFF3A5E6  6606              mov.l   #0, r6
  FFF3A5E8  EF67              mov.l   r6, r7
  FFF3A5EA  EF68              mov.l   r6, r8
  FFF3A5EC  EF69              mov.l   r6, r9
  FFF3A5EE  6105              cmp     #0, r5
  FFF3A5F0  2165              bne.b   loc_FFF3A655  ; XREF OUT: 0xFFF3A655:loc_FFF3A655
  FFF3A5F2  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3A5F8  F5C431            btst    #4, 31h[r12].b
  FFF3A5FB  FCDB32            scgeu.l r3
  FFF3A5FE  6612              mov.l   #1, r2
  FFF3A600  EFB1              mov.l   r11, r1
  FFF3A602  ECFA              mov.l   [r15], r10
  FFF3A604  05A054FD          bsr.a   sub_FFF0FAA4  ; XREF OUT: 0xFFF0FAA4:sub_FFF0FAA4
  FFF3A608  FB5288080000      mov.l   #byte_888, r5  ; XREF OUT: 0x00000888:byte_888
  FFF3A60E  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3A614  EC53              mov.l   [r5], r3
  FFF3A616  ECF2              mov.l   [r15], r2
  FFF3A618  EF16              mov.l   r1, r6
  FFF3A61A  A85C              mov.l   4[r5], r4
  FFF3A61C  4732              cmp     r3, r2
  FFF3A61E  2211              bgeu.b  loc_FFF3A62F  ; XREF OUT: 0xFFF3A62F:loc_FFF3A62F
  FFF3A620  F5C431            btst    #4, 31h[r12].b
  FFF3A623  1A                bne.s   loc_FFF3A62D  ; XREF OUT: 0xFFF3A62D:loc_FFF3A62D
  FFF3A624  474A              cmp     r4, r10
  FFF3A626  1C                bne.s   loc_FFF3A62A  ; XREF OUT: 0xFFF3A62A:loc_FFF3A62A
  FFF3A627  6619              mov.l   #1, r9
  FFF3A629  0E                bra.s   loc_FFF3A62F  ; XREF OUT: 0xFFF3A62F:loc_FFF3A62F
loc_FFF3A62A:
  ; XREF IN: 0xFFF3A626(Code_Near_Jump)
  FFF3A62A  6618              mov.l   #1, r8
  FFF3A62C  0B                bra.s   loc_FFF3A62F  ; XREF OUT: 0xFFF3A62F:loc_FFF3A62F
loc_FFF3A62D:
  ; XREF IN: 0xFFF3A623(Code_Near_Jump)
  FFF3A62D  6617              mov.l   #1, r7
loc_FFF3A62F:
  ; XREF IN: 0xFFF3A61E(Code_Near_Jump), 0xFFF3A629(Code_Near_Jump), 0xFFF3A62C(Code_Near_Jump)
  FFF3A62F  4742              cmp     r4, r2
  FFF3A631  2511              bleu.b  loc_FFF3A642  ; XREF OUT: 0xFFF3A642:loc_FFF3A642
  FFF3A633  F5C431            btst    #4, 31h[r12].b
  FFF3A636  12                beq.s   loc_FFF3A640  ; XREF OUT: 0xFFF3A640:loc_FFF3A640
  FFF3A637  473A              cmp     r3, r10
  FFF3A639  1C                bne.s   loc_FFF3A63D  ; XREF OUT: 0xFFF3A63D:loc_FFF3A63D
  FFF3A63A  6619              mov.l   #1, r9
  FFF3A63C  0E                bra.s   loc_FFF3A642  ; XREF OUT: 0xFFF3A642:loc_FFF3A642
loc_FFF3A63D:
  ; XREF IN: 0xFFF3A639(Code_Near_Jump)
  FFF3A63D  6617              mov.l   #1, r7
  FFF3A63F  0B                bra.s   loc_FFF3A642  ; XREF OUT: 0xFFF3A642:loc_FFF3A642
loc_FFF3A640:
  ; XREF IN: 0xFFF3A636(Code_Near_Jump)
  FFF3A640  6618              mov.l   #1, r8
loc_FFF3A642:
  ; XREF IN: 0xFFF3A631(Code_Near_Jump), 0xFFF3A63C(Code_Near_Jump), 0xFFF3A63F(Code_Near_Jump)
  FFF3A642  472A              cmp     r2, r10
  FFF3A644  1B                bne.s   loc_FFF3A647  ; XREF OUT: 0xFFF3A647:loc_FFF3A647
  FFF3A645  6619              mov.l   #1, r9
loc_FFF3A647:
  ; XREF IN: 0xFFF3A644(Code_Near_Jump)
  FFF3A647  6107              cmp     #0, r7
  FFF3A649  15                beq.s   loc_FFF3A64E  ; XREF OUT: 0xFFF3A64E:loc_FFF3A64E
  FFF3A64A  E3F3              mov.l   r3, [r15]
  FFF3A64C  6616              mov.l   #1, r6
loc_FFF3A64E:
  ; XREF IN: 0xFFF3A649(Code_Near_Jump)
  FFF3A64E  6108              cmp     #0, r8
  FFF3A650  15                beq.s   loc_FFF3A655  ; XREF OUT: 0xFFF3A655:loc_FFF3A655
  FFF3A651  E3F4              mov.l   r4, [r15]
  FFF3A653  6616              mov.l   #1, r6
loc_FFF3A655:
  ; XREF IN: 0xFFF3A5F0(Code_Near_Jump), 0xFFF3A650(Code_Near_Jump)
  FFF3A655  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF3A65B  F457              btst    #7, [r5].b
  FFF3A65D  13                beq.s   loc_FFF3A660  ; XREF OUT: 0xFFF3A660:loc_FFF3A660
  FFF3A65E  6616              mov.l   #1, r6
loc_FFF3A660:
  ; XREF IN: 0xFFF3A65D(Code_Near_Jump)
  FFF3A660  6109              cmp     #0, r9
  FFF3A662  2129              bne.b   loc_FFF3A68B  ; XREF OUT: 0xFFF3A68B:loc_FFF3A68B
  FFF3A664  59D50E            movu.b  0Eh[r13], r5
  FFF3A667  6105              cmp     #0, r5
  FFF3A669  2122              bne.b   loc_FFF3A68B  ; XREF OUT: 0xFFF3A68B:loc_FFF3A68B
  FFF3A66B  F1C732            bset    #7, 32h[r12].b
  FFF3A66E  05564800          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
  FFF3A672  59C532            movu.b  32h[r12], r5
  FFF3A675  6621              mov.l   #2, r1
  FFF3A677  6D95              shll    #19h, r5
  FFF3A679  69C5              shlr    #1Ch, r5
  FFF3A67B  6445              and     #4, r5
  FFF3A67D  19                bne.s   loc_FFF3A686  ; XREF OUT: 0xFFF3A686:loc_FFF3A686
  FFF3A67E  6601              mov.l   #0, r1
  FFF3A680  61BB              cmp     #0Bh, r11
  FFF3A682  2904              blt.b   loc_FFF3A686  ; XREF OUT: 0xFFF3A686:loc_FFF3A686
  FFF3A684  6611              mov.l   #1, r1
loc_FFF3A686:
  ; XREF IN: 0xFFF3A67D(Code_Near_Jump), 0xFFF3A682(Code_Near_Jump)
  FFF3A686  EF62              mov.l   r6, r2
  FFF3A688  397201            bsr.w   sub_FFF3A7FA  ; XREF OUT: 0xFFF3A7FA:sub_FFF3A7FA
loc_FFF3A68B:
  ; XREF IN: 0xFFF3A662(Code_Near_Jump), 0xFFF3A669(Code_Near_Jump)
  FFF3A68B  5B91              movu.b  r9, r1
  FFF3A68D  3F6D08            rtsd    #20h, r6-r13
