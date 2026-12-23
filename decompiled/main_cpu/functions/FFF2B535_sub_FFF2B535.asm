; ============================================================================
; Function: sub_FFF2B535
; Address:  0xFFF2B535 - 0xFFF2B7B5 (size=640 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BA01 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF6B46F (sub_FFF6B46F) [Code_Near_Call]
;   -> 0xFFF6B59B (sub_FFF6B59B) [Code_Near_Call]
;   -> 0xFFF6B617 (sub_FFF6B617) [Code_Near_Call]
;   -> 0xFFF6B7AA (sub_FFF6B7AA) [Code_Near_Call]
;   -> 0xFFF4C5D2 (sub_FFF4C5D2) [Code_Near_Call]
;   -> 0xFFF514B7 (sub_FFF514B7) [Code_Near_Call]
;   -> 0xFFF514C1 (sub_FFF514C1) [Code_Near_Call]
;   -> 0xFFF514AE (sub_FFF514AE) [Code_Near_Call]
;   -> 0xFFF53ED0 (sub_FFF53ED0) [Code_Near_Call]
;   -> 0xFFF4C767 (sub_FFF4C767) [Code_Near_Call]
;   -> 0xFFF5149F (sub_FFF5149F) [Code_Near_Call]
;   -> 0xFFF53EC5 (sub_FFF53EC5) [Code_Near_Call]
;   -> 0xFFF559A0 (sub_FFF559A0) [Code_Near_Call]
;   -> 0xFFF559C6 (sub_FFF559C6) [Code_Near_Call]
;   -> 0xFFF2B47F (sub_FFF2B47F) [Code_Near_Call]
; ============================================================================

sub_FFF2B535:
  ; XREF IN: 0xFFF2BA01(Code_Near_Call)
  FFF2B535  6E68              pushm   r6-r8
  FFF2B537  FB82A8360000      mov.l   #byte_36A8, r8  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2B53D  598505            movu.b  5[r8], r5
  FFF2B540  EF16              mov.l   r1, r6
  FFF2B542  6607              mov.l   #0, r7
  FFF2B544  755543            cmp     #43h, r5 ; 'C'
  FFF2B547  2115              bne.b   loc_FFF2B55C  ; XREF OUT: 0xFFF2B55C:loc_FFF2B55C
  FFF2B549  0526FF03          bsr.a   sub_FFF6B46F  ; XREF OUT: 0xFFF6B46F:sub_FFF6B46F
  FFF2B54D  6101              cmp     #0, r1
  FFF2B54F  18                bne.s   loc_FFF2B557  ; XREF OUT: 0xFFF2B557:loc_FFF2B557
  FFF2B550  054B0004          bsr.a   sub_FFF6B59B  ; XREF OUT: 0xFFF6B59B:sub_FFF6B59B
  FFF2B554  6101              cmp     #0, r1
  FFF2B556  1E                bne.s   loc_FFF2B55C  ; XREF OUT: 0xFFF2B55C:loc_FFF2B55C
loc_FFF2B557:
  ; XREF IN: 0xFFF2B54F(Code_Near_Jump)
  FFF2B557  6106              cmp     #0, r6
  FFF2B559  3A5502            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B55C:
  ; XREF IN: 0xFFF2B547(Code_Near_Jump), 0xFFF2B556(Code_Near_Jump)
  FFF2B55C  598505            movu.b  5[r8], r5
  FFF2B55F  755544            cmp     #44h, r5 ; 'D'
  FFF2B562  2115              bne.b   loc_FFF2B577  ; XREF OUT: 0xFFF2B577:loc_FFF2B577
  FFF2B564  05B30004          bsr.a   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF2B568  6101              cmp     #0, r1
  FFF2B56A  18                bne.s   loc_FFF2B572  ; XREF OUT: 0xFFF2B572:loc_FFF2B572
  FFF2B56B  053F0204          bsr.a   sub_FFF6B7AA  ; XREF OUT: 0xFFF6B7AA:sub_FFF6B7AA
  FFF2B56F  6101              cmp     #0, r1
  FFF2B571  1E                bne.s   loc_FFF2B577  ; XREF OUT: 0xFFF2B577:loc_FFF2B577
loc_FFF2B572:
  ; XREF IN: 0xFFF2B56A(Code_Near_Jump)
  FFF2B572  6106              cmp     #0, r6
  FFF2B574  3A3A02            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B577:
  ; XREF IN: 0xFFF2B562(Code_Near_Jump), 0xFFF2B571(Code_Near_Jump)
  FFF2B577  598505            movu.b  5[r8], r5
  FFF2B57A  75553F            cmp     #3Fh, r5 ; '?'
  FFF2B57D  212A              bne.b   loc_FFF2B5A7  ; XREF OUT: 0xFFF2B5A7:loc_FFF2B5A7
  FFF2B57F  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2B585  5C34              movu.w  [r3], r4
  FFF2B587  6104              cmp     #0, r4
  FFF2B589  2119              bne.b   loc_FFF2B5A2  ; XREF OUT: 0xFFF2B5A2:loc_FFF2B5A2
  FFF2B58B  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2B591  EC34              mov.l   [r3], r4
  FFF2B593  6104              cmp     #0, r4
  FFF2B595  290D              blt.b   loc_FFF2B5A2  ; XREF OUT: 0xFFF2B5A2:loc_FFF2B5A2
  FFF2B597  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF2B59D  5834              movu.b  [r3], r4
  FFF2B59F  6104              cmp     #0, r4
  FFF2B5A1  16                beq.s   loc_FFF2B5A7  ; XREF OUT: 0xFFF2B5A7:loc_FFF2B5A7
loc_FFF2B5A2:
  ; XREF IN: 0xFFF2B589(Code_Near_Jump), 0xFFF2B595(Code_Near_Jump)
  FFF2B5A2  6106              cmp     #0, r6
  FFF2B5A4  3A0A02            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B5A7:
  ; XREF IN: 0xFFF2B57D(Code_Near_Jump), 0xFFF2B5A1(Code_Near_Jump)
  FFF2B5A7  755540            cmp     #40h, r5 ; '@'
  FFF2B5AA  2126              bne.b   loc_FFF2B5D0  ; XREF OUT: 0xFFF2B5D0:loc_FFF2B5D0
  FFF2B5AC  056B0004          bsr.a   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF2B5B0  6101              cmp     #0, r1
  FFF2B5B2  2119              bne.b   loc_FFF2B5CB  ; XREF OUT: 0xFFF2B5CB:loc_FFF2B5CB
  FFF2B5B4  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2B5BA  EC35              mov.l   [r3], r5
  FFF2B5BC  6105              cmp     #0, r5
  FFF2B5BE  290D              blt.b   loc_FFF2B5CB  ; XREF OUT: 0xFFF2B5CB:loc_FFF2B5CB
  FFF2B5C0  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF2B5C6  5835              movu.b  [r3], r5
  FFF2B5C8  6105              cmp     #0, r5
  FFF2B5CA  16                beq.s   loc_FFF2B5D0  ; XREF OUT: 0xFFF2B5D0:loc_FFF2B5D0
loc_FFF2B5CB:
  ; XREF IN: 0xFFF2B5B2(Code_Near_Jump), 0xFFF2B5BE(Code_Near_Jump)
  FFF2B5CB  6106              cmp     #0, r6
  FFF2B5CD  3AE101            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B5D0:
  ; XREF IN: 0xFFF2B5AA(Code_Near_Jump), 0xFFF2B5CA(Code_Near_Jump)
  FFF2B5D0  598205            movu.b  5[r8], r2
  FFF2B5D3  755247            cmp     #47h, r2 ; 'G'
  FFF2B5D6  212F              bne.b   loc_FFF2B605  ; XREF OUT: 0xFFF2B605:loc_FFF2B605
  FFF2B5D8  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B5DE  F456              btst    #6, [r5].b
  FFF2B5E0  2120              bne.b   loc_FFF2B600  ; XREF OUT: 0xFFF2B600:loc_FFF2B600
  FFF2B5E2  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF2B5E8  5855              movu.b  [r5], r5
  FFF2B5EA  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2B5F0  751524            mul     #24h, r5 ; '$'
  FFF2B5F3  4B53              add     r5, r3
  FFF2B5F5  B13C              movu.b  5[r3], r4
  FFF2B5F7  6DD4              shll    #1Dh, r4
  FFF2B5F9  69E4              shlr    #1Eh, r4
  FFF2B5FB  5B45              movu.b  r4, r5
  FFF2B5FD  6105              cmp     #0, r5
  FFF2B5FF  1E                bne.s   loc_FFF2B605  ; XREF OUT: 0xFFF2B605:loc_FFF2B605
loc_FFF2B600:
  ; XREF IN: 0xFFF2B5E0(Code_Near_Jump)
  FFF2B600  6116              cmp     #1, r6
  FFF2B602  3AAC01            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B605:
  ; XREF IN: 0xFFF2B5D6(Code_Near_Jump), 0xFFF2B5FF(Code_Near_Jump)
  FFF2B605  755248            cmp     #48h, r2 ; 'H'
  FFF2B608  2124              bne.b   loc_FFF2B62C  ; XREF OUT: 0xFFF2B62C:loc_FFF2B62C
  FFF2B60A  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2B610  5C35              movu.w  [r3], r5
  FFF2B612  6105              cmp     #0, r5
  FFF2B614  200C              beq.b   loc_FFF2B620  ; XREF OUT: 0xFFF2B620:loc_FFF2B620
  FFF2B616  6106              cmp     #0, r6
  FFF2B618  3A9601            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B61B  6116              cmp     #1, r6
  FFF2B61D  3A9101            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B620:
  ; XREF IN: 0xFFF2B614(Code_Near_Jump)
  FFF2B620  05B20F02          bsr.a   sub_FFF4C5D2  ; XREF OUT: 0xFFF4C5D2:sub_FFF4C5D2
  FFF2B624  6101              cmp     #0, r1
  FFF2B626  1E                bne.s   loc_FFF2B62C  ; XREF OUT: 0xFFF2B62C:loc_FFF2B62C
  FFF2B627  6116              cmp     #1, r6
  FFF2B629  3A8501            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B62C:
  ; XREF IN: 0xFFF2B608(Code_Near_Jump), 0xFFF2B626(Code_Near_Jump)
  FFF2B62C  598505            movu.b  5[r8], r5
  FFF2B62F  755554            cmp     #54h, r5 ; 'T'
  FFF2B632  2112              bne.b   loc_FFF2B644  ; XREF OUT: 0xFFF2B644:loc_FFF2B644
  FFF2B634  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2B63A  5C34              movu.w  [r3], r4
  FFF2B63C  6104              cmp     #0, r4
  FFF2B63E  16                beq.s   loc_FFF2B644  ; XREF OUT: 0xFFF2B644:loc_FFF2B644
  FFF2B63F  6106              cmp     #0, r6
  FFF2B641  3A6D01            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B644:
  ; XREF IN: 0xFFF2B632(Code_Near_Jump), 0xFFF2B63E(Code_Near_Jump)
  FFF2B644  755559            cmp     #59h, r5 ; 'Y'
  FFF2B647  2137              bne.b   loc_FFF2B67E  ; XREF OUT: 0xFFF2B67E:loc_FFF2B67E
  FFF2B649  056E5E02          bsr.a   sub_FFF514B7  ; XREF OUT: 0xFFF514B7:sub_FFF514B7
  FFF2B64D  6101              cmp     #0, r1
  FFF2B64F  2111              bne.b   loc_FFF2B660  ; XREF OUT: 0xFFF2B660:loc_FFF2B660
  FFF2B651  6166              cmp     #6, r6
  FFF2B653  3A5B01            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B656  6176              cmp     #7, r6
  FFF2B658  3A5601            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B65B  6186              cmp     #8, r6
  FFF2B65D  3A5101            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B660:
  ; XREF IN: 0xFFF2B64F(Code_Near_Jump)
  FFF2B660  05615E02          bsr.a   sub_FFF514C1  ; XREF OUT: 0xFFF514C1:sub_FFF514C1
  FFF2B664  6101              cmp     #0, r1
  FFF2B666  210C              bne.b   loc_FFF2B672  ; XREF OUT: 0xFFF2B672:loc_FFF2B672
  FFF2B668  61A6              cmp     #0Ah, r6
  FFF2B66A  3A4401            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B66D  61B6              cmp     #0Bh, r6
  FFF2B66F  3A3F01            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B672:
  ; XREF IN: 0xFFF2B666(Code_Near_Jump)
  FFF2B672  053C5E02          bsr.a   sub_FFF514AE  ; XREF OUT: 0xFFF514AE:sub_FFF514AE
  FFF2B676  6101              cmp     #0, r1
  FFF2B678  16                beq.s   loc_FFF2B67E  ; XREF OUT: 0xFFF2B67E:loc_FFF2B67E
  FFF2B679  61E6              cmp     #0Eh, r6
  FFF2B67B  3A3301            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B67E:
  ; XREF IN: 0xFFF2B647(Code_Near_Jump), 0xFFF2B678(Code_Near_Jump)
  FFF2B67E  598505            movu.b  5[r8], r5
  FFF2B681  75555C            cmp     #5Ch, r5 ; '\'
  FFF2B684  212B              bne.b   loc_FFF2B6AF  ; XREF OUT: 0xFFF2B6AF:loc_FFF2B6AF
  FFF2B686  05315E02          bsr.a   sub_FFF514B7  ; XREF OUT: 0xFFF514B7:sub_FFF514B7
  FFF2B68A  6101              cmp     #0, r1
  FFF2B68C  2111              bne.b   loc_FFF2B69D  ; XREF OUT: 0xFFF2B69D:loc_FFF2B69D
  FFF2B68E  6166              cmp     #6, r6
  FFF2B690  3A1E01            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B693  6176              cmp     #7, r6
  FFF2B695  3A1901            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B698  6186              cmp     #8, r6
  FFF2B69A  3A1401            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B69D:
  ; XREF IN: 0xFFF2B68C(Code_Near_Jump)
  FFF2B69D  05245E02          bsr.a   sub_FFF514C1  ; XREF OUT: 0xFFF514C1:sub_FFF514C1
  FFF2B6A1  6101              cmp     #0, r1
  FFF2B6A3  210C              bne.b   loc_FFF2B6AF  ; XREF OUT: 0xFFF2B6AF:loc_FFF2B6AF
  FFF2B6A5  61A6              cmp     #0Ah, r6
  FFF2B6A7  3A0701            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
  FFF2B6AA  61B6              cmp     #0Bh, r6
  FFF2B6AC  3A0201            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B6AF:
  ; XREF IN: 0xFFF2B684(Code_Near_Jump), 0xFFF2B6A3(Code_Near_Jump)
  FFF2B6AF  598505            movu.b  5[r8], r5
  FFF2B6B2  755558            cmp     #58h, r5 ; 'X'
  FFF2B6B5  210E              bne.b   loc_FFF2B6C3  ; XREF OUT: 0xFFF2B6C3:loc_FFF2B6C3
  FFF2B6B7  05198802          bsr.a   sub_FFF53ED0  ; XREF OUT: 0xFFF53ED0:sub_FFF53ED0
  FFF2B6BB  6101              cmp     #0, r1
  FFF2B6BD  16                beq.s   loc_FFF2B6C3  ; XREF OUT: 0xFFF2B6C3:loc_FFF2B6C3
  FFF2B6BE  6136              cmp     #3, r6
  FFF2B6C0  3AEE00            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B6C3:
  ; XREF IN: 0xFFF2B6B5(Code_Near_Jump), 0xFFF2B6BD(Code_Near_Jump)
  FFF2B6C3  598505            movu.b  5[r8], r5
  FFF2B6C6  755552            cmp     #52h, r5 ; 'R'
  FFF2B6C9  210E              bne.b   loc_FFF2B6D7  ; XREF OUT: 0xFFF2B6D7:loc_FFF2B6D7
  FFF2B6CB  059C1002          bsr.a   sub_FFF4C767  ; XREF OUT: 0xFFF4C767:sub_FFF4C767
  FFF2B6CF  6101              cmp     #0, r1
  FFF2B6D1  16                beq.s   loc_FFF2B6D7  ; XREF OUT: 0xFFF2B6D7:loc_FFF2B6D7
  FFF2B6D2  6106              cmp     #0, r6
  FFF2B6D4  3ADA00            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B6D7:
  ; XREF IN: 0xFFF2B6C9(Code_Near_Jump), 0xFFF2B6D1(Code_Near_Jump)
  FFF2B6D7  598505            movu.b  5[r8], r5
  FFF2B6DA  75554F            cmp     #4Fh, r5 ; 'O'
  FFF2B6DD  210E              bne.b   loc_FFF2B6EB  ; XREF OUT: 0xFFF2B6EB:loc_FFF2B6EB
  FFF2B6DF  05C05D02          bsr.a   sub_FFF5149F  ; XREF OUT: 0xFFF5149F:sub_FFF5149F
  FFF2B6E3  6101              cmp     #0, r1
  FFF2B6E5  16                beq.s   loc_FFF2B6EB  ; XREF OUT: 0xFFF2B6EB:loc_FFF2B6EB
  FFF2B6E6  6106              cmp     #0, r6
  FFF2B6E8  3AC600            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B6EB:
  ; XREF IN: 0xFFF2B6DD(Code_Near_Jump), 0xFFF2B6E5(Code_Near_Jump)
  FFF2B6EB  598505            movu.b  5[r8], r5
  FFF2B6EE  75554B            cmp     #4Bh, r5 ; 'K'
  FFF2B6F1  210E              bne.b   loc_FFF2B6FF  ; XREF OUT: 0xFFF2B6FF:loc_FFF2B6FF
  FFF2B6F3  05D28702          bsr.a   sub_FFF53EC5  ; XREF OUT: 0xFFF53EC5:sub_FFF53EC5
  FFF2B6F7  6101              cmp     #0, r1
  FFF2B6F9  16                beq.s   loc_FFF2B6FF  ; XREF OUT: 0xFFF2B6FF:loc_FFF2B6FF
  FFF2B6FA  6106              cmp     #0, r6
  FFF2B6FC  3AB200            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B6FF:
  ; XREF IN: 0xFFF2B6F1(Code_Near_Jump), 0xFFF2B6F9(Code_Near_Jump)
  FFF2B6FF  598505            movu.b  5[r8], r5
  FFF2B702  75555E            cmp     #5Eh, r5 ; '^'
  FFF2B705  2112              bne.b   loc_FFF2B717  ; XREF OUT: 0xFFF2B717:loc_FFF2B717
  FFF2B707  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2B70D  5C34              movu.w  [r3], r4
  FFF2B70F  6104              cmp     #0, r4
  FFF2B711  16                beq.s   loc_FFF2B717  ; XREF OUT: 0xFFF2B717:loc_FFF2B717
  FFF2B712  6106              cmp     #0, r6
  FFF2B714  3A9A00            beq.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B717:
  ; XREF IN: 0xFFF2B705(Code_Near_Jump), 0xFFF2B711(Code_Near_Jump)
  FFF2B717  75555F            cmp     #5Fh, r5 ; '_'
  FFF2B71A  2114              bne.b   loc_FFF2B72E  ; XREF OUT: 0xFFF2B72E:loc_FFF2B72E
  FFF2B71C  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2B722  5C34              movu.w  [r3], r4
  FFF2B724  6104              cmp     #0, r4
  FFF2B726  10                beq.s   loc_FFF2B72E  ; XREF OUT: 0xFFF2B72E:loc_FFF2B72E
  FFF2B727  6126              cmp     #2, r6
  FFF2B729  2805              bge.b   loc_FFF2B72E  ; XREF OUT: 0xFFF2B72E:loc_FFF2B72E
  FFF2B72B  388300            bra.w   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B72E:
  ; XREF IN: 0xFFF2B71A(Code_Near_Jump), 0xFFF2B726(Code_Near_Jump), 0xFFF2B729(Code_Near_Jump)
  FFF2B72E  755560            cmp     #60h, r5 ; '`'
  FFF2B731  210D              bne.b   loc_FFF2B73E  ; XREF OUT: 0xFFF2B73E:loc_FFF2B73E
  FFF2B733  056DA202          bsr.a   sub_FFF559A0  ; XREF OUT: 0xFFF559A0:sub_FFF559A0
  FFF2B737  6101              cmp     #0, r1
  FFF2B739  15                beq.s   loc_FFF2B73E  ; XREF OUT: 0xFFF2B73E:loc_FFF2B73E
  FFF2B73A  6106              cmp     #0, r6
  FFF2B73C  2072              beq.b   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B73E:
  ; XREF IN: 0xFFF2B731(Code_Near_Jump), 0xFFF2B739(Code_Near_Jump)
  FFF2B73E  598205            movu.b  5[r8], r2
  FFF2B741  6336              mul     #3, r6
  FFF2B743  755262            cmp     #62h, r2 ; 'b'
  FFF2B746  2152              bne.b   loc_FFF2B798  ; XREF OUT: 0xFFF2B798:loc_FFF2B798
  FFF2B748  057EA202          bsr.a   sub_FFF559C6  ; XREF OUT: 0xFFF559C6:sub_FFF559C6
  FFF2B74C  6101              cmp     #0, r1
  FFF2B74E  2021              beq.b   loc_FFF2B76F  ; XREF OUT: 0xFFF2B76F:loc_FFF2B76F
  FFF2B750  598405            movu.b  5[r8], r4
  FFF2B753  FB52F855F8FF      mov.l   #byte_FFF855F8, r5; BE32 data -> 0xFFF9C2B2  ; XREF OUT: 0xFFF855F8:byte_FFF855F8
  FFF2B759  63C4              mul     #0Ch, r4
  FFF2B75B  4B45              add     r4, r5
  FFF2B75D  EC54              mov.l   [r5], r4
  FFF2B75F  4B64              add     r6, r4
  FFF2B761  5845              movu.b  [r4], r5
  FFF2B763  6135              cmp     #3, r5
  FFF2B765  1A                bne.s   loc_FFF2B76F  ; XREF OUT: 0xFFF2B76F:loc_FFF2B76F
  FFF2B766  6214              add     #1, r4
  FFF2B768  5C44              movu.w  [r4], r4
  FFF2B76A  75541F            cmp     #1Fh, r4
  FFF2B76D  2041              beq.b   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B76F:
  ; XREF IN: 0xFFF2B74E(Code_Near_Jump), 0xFFF2B765(Code_Near_Jump)
  FFF2B76F  0557A202          bsr.a   sub_FFF559C6  ; XREF OUT: 0xFFF559C6:sub_FFF559C6
  FFF2B773  598205            movu.b  5[r8], r2
  FFF2B776  EF24              mov.l   r2, r4
  FFF2B778  63C4              mul     #0Ch, r4
  FFF2B77A  6101              cmp     #0, r1
  FFF2B77C  211C              bne.b   loc_FFF2B798  ; XREF OUT: 0xFFF2B798:loc_FFF2B798
  FFF2B77E  FB52F855F8FF      mov.l   #byte_FFF855F8, r5; BE32 data -> 0xFFF9C2B2  ; XREF OUT: 0xFFF855F8:byte_FFF855F8
  FFF2B784  4B45              add     r4, r5
  FFF2B786  EC53              mov.l   [r5], r3
  FFF2B788  4B63              add     r6, r3
  FFF2B78A  5835              movu.b  [r3], r5
  FFF2B78C  6135              cmp     #3, r5
  FFF2B78E  1A                bne.s   loc_FFF2B798  ; XREF OUT: 0xFFF2B798:loc_FFF2B798
  FFF2B78F  6213              add     #1, r3
  FFF2B791  5C35              movu.w  [r3], r5
  FFF2B793  75551E            cmp     #1Eh, r5
  FFF2B796  2018              beq.b   loc_FFF2B7AE  ; XREF OUT: 0xFFF2B7AE:loc_FFF2B7AE
loc_FFF2B798:
  ; XREF IN: 0xFFF2B746(Code_Near_Jump), 0xFFF2B77C(Code_Near_Jump), 0xFFF2B78E(Code_Near_Jump)
  FFF2B798  EF24              mov.l   r2, r4
  FFF2B79A  FB52F855F8FF      mov.l   #byte_FFF855F8, r5; BE32 data -> 0xFFF9C2B2  ; XREF OUT: 0xFFF855F8:byte_FFF855F8
  FFF2B7A0  63C4              mul     #0Ch, r4
  FFF2B7A2  4B45              add     r4, r5
  FFF2B7A4  EC51              mov.l   [r5], r1
  FFF2B7A6  4B61              add     r6, r1
  FFF2B7A8  39D7FC            bsr.w   sub_FFF2B47F  ; XREF OUT: 0xFFF2B47F:sub_FFF2B47F
  FFF2B7AB  6111              cmp     #1, r1
  FFF2B7AD  1B                bne.s   loc_FFF2B7B0  ; XREF OUT: 0xFFF2B7B0:loc_FFF2B7B0
loc_FFF2B7AE:
  ; XREF IN: 0xFFF2B559(Code_Near_Jump), 0xFFF2B574(Code_Near_Jump), 0xFFF2B5A4(Code_Near_Jump), 0xFFF2B5CD(Code_Near_Jump), 0xFFF2B602(Code_Near_Jump), 0xFFF2B618(Code_Near_Jump), 0xFFF2B61D(Code_Near_Jump), 0xFFF2B629(Code_Near_Jump), ... (+21)
  FFF2B7AE  6617              mov.l   #1, r7
loc_FFF2B7B0:
  ; XREF IN: 0xFFF2B7AD(Code_Near_Jump)
  FFF2B7B0  EF71              mov.l   r7, r1
  FFF2B7B2  3F6803            rtsd    #0Ch, r6-r8
