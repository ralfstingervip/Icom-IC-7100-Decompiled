; ============================================================================
; Function: sub_FFF3A690
; Address:  0xFFF3A690 - 0xFFF3A786 (size=246 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A56D (sub_FFF3A52A) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2AD77 (sub_FFF2AD77) [Code_Near_Call]
;   -> 0xFFF2AFB2 (sub_FFF2AFB2) [Code_Near_Call]
;   -> 0xFFF2AF85 (sub_FFF2AF85) [Code_Near_Call]
;   -> 0xFFF2ACDD (sub_FFF2ACDD) [Code_Near_Call]
;   -> 0xFFF3A7FA (sub_FFF3A7FA) [Code_Near_Call]
; ============================================================================

sub_FFF3A690:
  ; XREF IN: 0xFFF3A56D(Code_Near_Call)
  FFF3A690  6E6C              pushm   r6-r12
  FFF3A692  FBF209D40000      mov.l   #byte_D409, r15  ; XREF OUT: 0x0000D409:byte_D409
  FFF3A698  58F1              movu.b  [r15], r1
  FFF3A69A  FBA2CFC00000      mov.l   #byte_C0CF, r10  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A6A0  EF18              mov.l   r1, r8
  FFF3A6A2  05B508FF          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF3A6A6  59A432            movu.b  32h[r10], r4
  FFF3A6A9  660B              mov.l   #0, r11
  FFF3A6AB  6D94              shll    #19h, r4
  FFF3A6AD  69C4              shlr    #1Ch, r4
  FFF3A6AF  5B45              movu.b  r4, r5
  FFF3A6B1  EFB9              mov.l   r11, r9
  FFF3A6B3  61A5              cmp     #0Ah, r5
  FFF3A6B5  2130              bne.b   loc_FFF3A6E5  ; XREF OUT: 0xFFF3A6E5:loc_FFF3A6E5
  FFF3A6B7  6101              cmp     #0, r1
  FFF3A6B9  212C              bne.b   loc_FFF3A6E5  ; XREF OUT: 0xFFF3A6E5:loc_FFF3A6E5
  FFF3A6BB  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3A6C1  5855              movu.b  [r5], r5
  FFF3A6C3  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3A6C9  751524            mul     #24h, r5 ; '$'
  FFF3A6CC  4B54              add     r5, r4
  FFF3A6CE  B145              movu.b  4[r4], r5
  FFF3A6D0  FB3219CAF9FF      mov.l   #unk_FFF9CA19, r3  ; XREF OUT: 0xFFF9CA19:unk_FFF9CA19
  FFF3A6D6  64F5              and     #0Fh, r5
  FFF3A6D8  FEC534            movu.b  [r5, r3], r4
  FFF3A6DB  FBC205C10000      mov.l   #byte_C105, r12  ; XREF OUT: 0x0000C105:byte_C105
  FFF3A6E1  C3C4              mov.b   r4, [r12]
  FFF3A6E3  6619              mov.l   #1, r9
loc_FFF3A6E5:
  ; XREF IN: 0xFFF3A6B5(Code_Near_Jump), 0xFFF3A6B9(Code_Near_Jump)
  FFF3A6E5  FBC205C10000      mov.l   #byte_C105, r12  ; XREF OUT: 0x0000C105:byte_C105
loc_FFF3A6EB:
  ; XREF IN: 0xFFF3A735(Code_Near_Jump), 0xFFF3A739(Code_Near_Jump), 0xFFF3A751(Code_Near_Jump), 0xFFF3A76E(Code_Near_Jump)
  FFF3A6EB  F5A431            btst    #4, 31h[r10].b
  FFF3A6EE  FCDB22            scgeu.l r2
  FFF3A6F1  5B81              movu.b  r8, r1
  FFF3A6F3  058406FF          bsr.a   sub_FFF2AD77  ; XREF OUT: 0xFFF2AD77:sub_FFF2AD77
  FFF3A6F7  EF16              mov.l   r1, r6
  FFF3A6F9  EF18              mov.l   r1, r8
  FFF3A6FB  055C08FF          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF3A6FF  59A432            movu.b  32h[r10], r4
  FFF3A702  EF17              mov.l   r1, r7
  FFF3A704  6D94              shll    #19h, r4
  FFF3A706  69C4              shlr    #1Ch, r4
  FFF3A708  5B45              movu.b  r4, r5
  FFF3A70A  61A5              cmp     #0Ah, r5
  FFF3A70C  2119              bne.b   loc_FFF3A725  ; XREF OUT: 0xFFF3A725:loc_FFF3A725
  FFF3A70E  6109              cmp     #0, r9
  FFF3A710  2115              bne.b   loc_FFF3A725  ; XREF OUT: 0xFFF3A725:loc_FFF3A725
  FFF3A712  755664            cmp     #64h, r6 ; 'd'
  FFF3A715  2810              bge.b   loc_FFF3A725  ; XREF OUT: 0xFFF3A725:loc_FFF3A725
  FFF3A717  6107              cmp     #0, r7
  FFF3A719  210C              bne.b   loc_FFF3A725  ; XREF OUT: 0xFFF3A725:loc_FFF3A725
  FFF3A71B  EF81              mov.l   r8, r1
  FFF3A71D  059508FF          bsr.a   sub_FFF2AFB2  ; XREF OUT: 0xFFF2AFB2:sub_FFF2AFB2
  FFF3A721  C3C1              mov.b   r1, [r12]
  FFF3A723  6619              mov.l   #1, r9
loc_FFF3A725:
  ; XREF IN: 0xFFF3A70C(Code_Near_Jump), 0xFFF3A710(Code_Near_Jump), 0xFFF3A715(Code_Near_Jump), 0xFFF3A719(Code_Near_Jump)
  FFF3A725  FBF209D40000      mov.l   #byte_D409, r15  ; XREF OUT: 0x0000D409:byte_D409
  FFF3A72B  44F6              cmp     [r15], r6
  FFF3A72D  1D                bne.s   loc_FFF3A732  ; XREF OUT: 0xFFF3A732:loc_FFF3A732
  FFF3A72E  661B              mov.l   #1, r11
  FFF3A730  2E51              bra.b   loc_FFF3A781  ; XREF OUT: 0xFFF3A781:loc_FFF3A781
loc_FFF3A732:
  ; XREF IN: 0xFFF3A72D(Code_Near_Jump)
  FFF3A732  755664            cmp     #64h, r6 ; 'd'
  FFF3A735  28B6              bge.b   loc_FFF3A6EB  ; XREF OUT: 0xFFF3A6EB:loc_FFF3A6EB
  FFF3A737  6107              cmp     #0, r7
  FFF3A739  21B2              bne.b   loc_FFF3A6EB  ; XREF OUT: 0xFFF3A6EB:loc_FFF3A6EB
  FFF3A73B  59A532            movu.b  32h[r10], r5
  FFF3A73E  FDD954            shll    #19h, r5, r4
  FFF3A741  69C4              shlr    #1Ch, r4
  FFF3A743  6444              and     #4, r4
  FFF3A745  6104              cmp     #0, r4
  FFF3A747  200C              beq.b   loc_FFF3A753  ; XREF OUT: 0xFFF3A753:loc_FFF3A753
  FFF3A749  EF81              mov.l   r8, r1
  FFF3A74B  053A08FF          bsr.a   sub_FFF2AF85  ; XREF OUT: 0xFFF2AF85:sub_FFF2AF85
  FFF3A74F  6101              cmp     #0, r1
  FFF3A751  209A              beq.b   loc_FFF3A6EB  ; XREF OUT: 0xFFF3A6EB:loc_FFF3A6EB
loc_FFF3A753:
  ; XREF IN: 0xFFF3A747(Code_Near_Jump)
  FFF3A753  59A532            movu.b  32h[r10], r5
  FFF3A756  6D95              shll    #19h, r5
  FFF3A758  69C5              shlr    #1Ch, r5
  FFF3A75A  5B54              movu.b  r5, r4
  FFF3A75C  61A4              cmp     #0Ah, r4
  FFF3A75E  2113              bne.b   loc_FFF3A771  ; XREF OUT: 0xFFF3A771:loc_FFF3A771
  FFF3A760  6109              cmp     #0, r9
  FFF3A762  200F              beq.b   loc_FFF3A771  ; XREF OUT: 0xFFF3A771:loc_FFF3A771
  FFF3A764  58C6              movu.b  [r12], r6
  FFF3A766  EF81              mov.l   r8, r1
  FFF3A768  054A08FF          bsr.a   sub_FFF2AFB2  ; XREF OUT: 0xFFF2AFB2:sub_FFF2AFB2
  FFF3A76C  4716              cmp     r1, r6
  FFF3A76E  3B7DFF            bne.w   loc_FFF3A6EB  ; XREF OUT: 0xFFF3A6EB:loc_FFF3A6EB
loc_FFF3A771:
  ; XREF IN: 0xFFF3A75E(Code_Near_Jump), 0xFFF3A762(Code_Near_Jump)
  FFF3A771  F1A732            bset    #7, 32h[r10].b
  FFF3A774  EF81              mov.l   r8, r1
  FFF3A776  056705FF          bsr.a   sub_FFF2ACDD  ; XREF OUT: 0xFFF2ACDD:sub_FFF2ACDD
  FFF3A77A  6602              mov.l   #0, r2
  FFF3A77C  6631              mov.l   #3, r1
  FFF3A77E  397C00            bsr.w   sub_FFF3A7FA  ; XREF OUT: 0xFFF3A7FA:sub_FFF3A7FA
loc_FFF3A781:
  ; XREF IN: 0xFFF3A730(Code_Near_Jump)
  FFF3A781  EFB1              mov.l   r11, r1
  FFF3A783  3F6C07            rtsd    #1Ch, r6-r12
