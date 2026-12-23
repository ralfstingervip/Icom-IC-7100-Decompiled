; ============================================================================
; Function: sub_FFF41339
; Address:  0xFFF41339 - 0xFFF416F9 (size=960 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D3D (sub_FFF28C7C) [Code_Near_Call]
; Callees (16):
;   -> 0xFFF44643 (sub_FFF44643) [Code_Near_Call]
;   -> 0xFFF505AE (sub_FFF505AE) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF68827 (sub_FFF68827) [Code_Near_Call]
;   -> 0xFFF1860C (sub_FFF1860C) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF68830 (sub_FFF68830) [Code_Near_Call]
;   -> 0xFFF4325D (sub_FFF4325D) [Code_Near_Call]
;   -> 0xFFF4DD34 (sub_FFF4DD34) [Code_Near_Call]
;   -> 0xFFF4DD08 (sub_FFF4DD08) [Code_Near_Call]
;   -> 0xFFF411F8 (sub_FFF411F8) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF429AC (sub_FFF429AC) [Code_Near_Call]
; ============================================================================

sub_FFF41339:
  ; XREF IN: 0xFFF28D3D(Code_Near_Call)
  FFF41339  6E6C              pushm   r6-r12
  FFF4133B  6080              sub     #8, sp
  FFF4133D  05063300          bsr.a   sub_FFF44643  ; XREF OUT: 0xFFF44643:sub_FFF44643
  FFF41341  056DF200          bsr.a   sub_FFF505AE  ; XREF OUT: 0xFFF505AE:sub_FFF505AE
  FFF41345  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF4134B  F457              btst    #7, [r5].b
  FFF4134D  FCDB52            scgeu.l r5
  FFF41350  FB4292DA0000      mov.l   #byte_DA92, r4  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF41356  EF52              mov.l   r5, r2
  FFF41358  F447              btst    #7, [r4].b
  FFF4135A  FCDB52            scgeu.l r5
  FFF4135D  6608              mov.l   #0, r8
  FFF4135F  FBF290DA0000      mov.l   #byte_DA90, r15  ; XREF OUT: 0x0000DA90:byte_DA90
  FFF41365  5752              or      r5, r2
  FFF41367  F446              btst    #6, [r4].b
  FFF41369  FCDB52            scgeu.l r5
  FFF4136C  EF8A              mov.l   r8, r10
  FFF4136E  EF89              mov.l   r8, r9
  FFF41370  EF1B              mov.l   r1, r11
  FFF41372  F8F401            mov.b   #1, [r15]
  FFF41375  FF5325            or      r2, r5, r3
  FFF41378  3B7E03            bne.w   loc_FFF416F6  ; XREF OUT: 0xFFF416F6:loc_FFF416F6
  FFF4137B  FB62EAD50000      mov.l   #byte_D5EA, r6  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF41381  B3E9              movu.b  0Fh[r6], r1
  FFF41383  FB528EDA0000      mov.l   #byte_DA8E, r5  ; XREF OUT: 0x0000DA8E:byte_DA8E
  FFF41389  64F1              and     #0Fh, r1
  FFF4138B  D050              mov.w   [r5], 8+var_8[sp]
  FFF4138D  3D0200            mov.w   #0, 8+var_4[sp]
  FFF41390  05E9D0FC          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF41394  FB32A8D50000      mov.l   #byte_D5A8, r3  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4139A  EF17              mov.l   r1, r7
  FFF4139C  F435              btst    #5, [r3].b
  FFF4139E  FCFD0204          bmgeu   #7, 8+var_4[sp].b
  FFF413A2  05857402          bsr.a   sub_FFF68827  ; XREF OUT: 0xFFF68827:sub_FFF68827
  FFF413A6  6101              cmp     #0, r1
  FFF413A8  201F              beq.b   loc_FFF413C7  ; XREF OUT: 0xFFF413C7:loc_FFF413C7
  FFF413AA  6107              cmp     #0, r7
  FFF413AC  200C              beq.b   loc_FFF413B8  ; XREF OUT: 0xFFF413B8:loc_FFF413B8
  FFF413AE  6137              cmp     #3, r7
  FFF413B0  10                beq.s   loc_FFF413B8  ; XREF OUT: 0xFFF413B8:loc_FFF413B8
  FFF413B1  6147              cmp     #4, r7
  FFF413B3  15                beq.s   loc_FFF413B8  ; XREF OUT: 0xFFF413B8:loc_FFF413B8
  FFF413B4  6157              cmp     #5, r7
  FFF413B6  2111              bne.b   loc_FFF413C7  ; XREF OUT: 0xFFF413C7:loc_FFF413C7
loc_FFF413B8:
  ; XREF IN: 0xFFF413AC(Code_Near_Jump), 0xFFF413B0(Code_Near_Jump), 0xFFF413B3(Code_Near_Jump)
  FFF413B8  F56710            btst    #7, 10h[r6].b
  FFF413BB  210C              bne.b   loc_FFF413C7  ; XREF OUT: 0xFFF413C7:loc_FFF413C7
  FFF413BD  054F72FD          bsr.a   sub_FFF1860C  ; XREF OUT: 0xFFF1860C:sub_FFF1860C
  FFF413C1  6101              cmp     #0, r1
  FFF413C3  14                beq.s   loc_FFF413C7  ; XREF OUT: 0xFFF413C7:loc_FFF413C7
  FFF413C4  F10205            bset    #2, 8+var_3[sp].b
loc_FFF413C7:
  ; XREF IN: 0xFFF413A8(Code_Near_Jump), 0xFFF413B6(Code_Near_Jump), 0xFFF413BB(Code_Near_Jump), 0xFFF413C3(Code_Near_Jump)
  FFF413C7  F5670E            btst    #7, 0Eh[r6].b
  FFF413CA  3B6A01            bne.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF413CD  FBC2B3C20000      mov.l   #byte_C2B3, r12  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF413D3  59C40D            movu.b  0Dh[r12], r4
  FFF413D6  6104              cmp     #0, r4
  FFF413D8  3B5C01            bne.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF413DB  05CF2100          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF413DF  6101              cmp     #0, r1
  FFF413E1  3B5301            bne.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF413E4  05CCE2FF          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF413E8  05EDE0FF          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF413EC  6117              cmp     #1, r7
  FFF413EE  216D              bne.b   loc_FFF4145B  ; XREF OUT: 0xFFF4145B:loc_FFF4145B
  FFF413F0  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF413F6  B1B4              movu.b  6[r3], r4
  FFF413F8  6104              cmp     #0, r4
  FFF413FA  3A3A01            beq.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF413FD  05D959FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF41401  6101              cmp     #0, r1
  FFF41403  3B3101            bne.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF41406  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4140C  F454              btst    #4, [r5].b
  FFF4140E  213E              bne.b   loc_FFF4144C  ; XREF OUT: 0xFFF4144C:loc_FFF4144C
  FFF41410  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF41416  F455              btst    #5, [r5].b
  FFF41418  2134              bne.b   loc_FFF4144C  ; XREF OUT: 0xFFF4144C:loc_FFF4144C
  FFF4141A  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF41420  F452              btst    #2, [r5].b
  FFF41422  212A              bne.b   loc_FFF4144C  ; XREF OUT: 0xFFF4144C:loc_FFF4144C
  FFF41424  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4142A  B1B5              movu.b  6[r3], r5
  FFF4142C  6125              cmp     #2, r5
  FFF4142E  3A0601            beq.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF41431  F405              btst    #5, [sp].b
  FFF41433  3A0101            beq.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF41436  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF4143C  5C45              movu.w  [r4], r5
  FFF4143E  FB32CC2C0000      mov.l   #byte_2CCC, r3  ; XREF OUT: 0x00002CCC:byte_2CCC
  FFF41444  06C435            cmp     [r3].uw, r5
  FFF41447  290E              blt.b   loc_FFF41455  ; XREF OUT: 0xFFF41455:loc_FFF41455
  FFF41449  38EB00            bra.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
loc_FFF4144C:
  ; XREF IN: 0xFFF4140E(Code_Near_Jump), 0xFFF41418(Code_Near_Jump), 0xFFF41422(Code_Near_Jump)
  FFF4144C  FB52EA360000      mov.l   #byte_36EA, r5  ; XREF OUT: 0x000036EA:byte_36EA
  FFF41452  F85500            mov.w   #0, [r5]
loc_FFF41455:
  ; XREF IN: 0xFFF41447(Code_Near_Jump)
  FFF41455  F10504            bset    #5, 8+var_4[sp].b
  FFF41458  38DC00            bra.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
loc_FFF4145B:
  ; XREF IN: 0xFFF413EE(Code_Near_Jump)
  FFF4145B  6147              cmp     #4, r7
  FFF4145D  15                beq.s   loc_FFF41462  ; XREF OUT: 0xFFF41462:loc_FFF41462
  FFF4145E  6157              cmp     #5, r7
  FFF41460  2111              bne.b   loc_FFF41471  ; XREF OUT: 0xFFF41471:loc_FFF41471
loc_FFF41462:
  ; XREF IN: 0xFFF4145D(Code_Near_Jump)
  FFF41462  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF41468  F456              btst    #6, [r5].b
  FFF4146A  17                beq.s   loc_FFF41471  ; XREF OUT: 0xFFF41471:loc_FFF41471
  FFF4146B  F10105            bset    #1, 8+var_3[sp].b
  FFF4146E  38C600            bra.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
loc_FFF41471:
  ; XREF IN: 0xFFF41460(Code_Near_Jump), 0xFFF4146A(Code_Near_Jump)
  FFF41471  6127              cmp     #2, r7
  FFF41473  3AAF00            beq.w   loc_FFF41522  ; XREF OUT: 0xFFF41522:loc_FFF41522
  FFF41476  6167              cmp     #6, r7
  FFF41478  3AAA00            beq.w   loc_FFF41522  ; XREF OUT: 0xFFF41522:loc_FFF41522
  FFF4147B  6111              cmp     #1, r1
  FFF4147D  14                beq.s   loc_FFF41481  ; XREF OUT: 0xFFF41481:loc_FFF41481
  FFF4147E  6121              cmp     #2, r1
  FFF41480  1E                bne.s   loc_FFF41486  ; XREF OUT: 0xFFF41486:loc_FFF41486
loc_FFF41481:
  ; XREF IN: 0xFFF4147D(Code_Near_Jump)
  FFF41481  6137              cmp     #3, r7
  FFF41483  3A9F00            beq.w   loc_FFF41522  ; XREF OUT: 0xFFF41522:loc_FFF41522
loc_FFF41486:
  ; XREF IN: 0xFFF41480(Code_Near_Jump)
  FFF41486  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4148C  B93D              movu.w  0Ah[r3], r5
  FFF4148E  755538            cmp     #38h, r5 ; '8'
  FFF41491  3AA300            beq.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF41494  75553C            cmp     #3Ch, r5 ; '<'
  FFF41497  3A9D00            beq.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF4149A  755536            cmp     #36h, r5 ; '6'
  FFF4149D  3A9700            beq.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF414A0  05907302          bsr.a   sub_FFF68830  ; XREF OUT: 0xFFF68830:sub_FFF68830
  FFF414A4  6101              cmp     #0, r1
  FFF414A6  12                beq.s   loc_FFF414B0  ; XREF OUT: 0xFFF414B0:loc_FFF414B0
  FFF414A7  05807302          bsr.a   sub_FFF68827  ; XREF OUT: 0xFFF68827:sub_FFF68827
  FFF414AB  6101              cmp     #0, r1
  FFF414AD  3B8700            bne.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
loc_FFF414B0:
  ; XREF IN: 0xFFF414A6(Code_Near_Jump)
  FFF414B0  F56710            btst    #7, 10h[r6].b
  FFF414B3  3B8100            bne.w   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF414B6  055671FD          bsr.a   sub_FFF1860C  ; XREF OUT: 0xFFF1860C:sub_FFF1860C
  FFF414BA  6101              cmp     #0, r1
  FFF414BC  2078              beq.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF414BE  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF414C4  F55701            btst    #7, 1[r5].b
  FFF414C7  206D              beq.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF414C9  050D59FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF414CD  6101              cmp     #0, r1
  FFF414CF  2165              bne.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF414D1  058C1D00          bsr.a   sub_FFF4325D  ; XREF OUT: 0xFFF4325D:sub_FFF4325D
  FFF414D5  6101              cmp     #0, r1
  FFF414D7  200D              beq.b   loc_FFF414E4  ; XREF OUT: 0xFFF414E4:loc_FFF414E4
  FFF414D9  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF414DF  F85400            mov.b   #0, [r5]
  FFF414E2  2E3B              bra.b   loc_FFF4151D  ; XREF OUT: 0xFFF4151D:loc_FFF4151D
loc_FFF414E4:
  ; XREF IN: 0xFFF414D7(Code_Near_Jump)
  FFF414E4  F406              btst    #6, [sp].b
  FFF414E6  204E              beq.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF414E8  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF414EE  5A556801          movu.b  168h[r5], r5
  FFF414F2  FB4282DA0000      mov.l   #byte_DA82, r4  ; XREF OUT: 0x0000DA82:byte_DA82
  FFF414F8  63A5              mul     #0Ah, r5
  FFF414FA  6225              add     #2, r5
  FFF414FC  F446              btst    #6, [r4].b
  FFF414FE  2011              beq.b   loc_FFF4150F  ; XREF OUT: 0xFFF4150F:loc_FFF4150F
  FFF41500  5AC26B01          movu.b  16Bh[r12], r2
  FFF41504  FB324BCCF9FF      mov.l   #unk_FFF9CC4B, r3  ; XREF OUT: 0xFFF9CC4B:unk_FFF9CC4B
  FFF4150A  FEC234            movu.b  [r2, r3], r4
  FFF4150D  4B45              add     r4, r5
loc_FFF4150F:
  ; XREF IN: 0xFFF414FE(Code_Near_Jump)
  FFF4150F  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF41515  5834              movu.b  [r3], r4
  FFF41517  5B55              movu.b  r5, r5
  FFF41519  4754              cmp     r5, r4
  FFF4151B  2819              bge.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
loc_FFF4151D:
  ; XREF IN: 0xFFF414E2(Code_Near_Jump)
  FFF4151D  F10604            bset    #6, 8+var_4[sp].b
  FFF41520  2E14              bra.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
loc_FFF41522:
  ; XREF IN: 0xFFF41473(Code_Near_Jump), 0xFFF41478(Code_Near_Jump), 0xFFF41483(Code_Near_Jump)
  FFF41522  6127              cmp     #2, r7
  FFF41524  2110              bne.b   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF41526  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF4152C  B04D              movu.b  1[r4], r5
  FFF4152E  6105              cmp     #0, r5
  FFF41530  14                beq.s   loc_FFF41534  ; XREF OUT: 0xFFF41534:loc_FFF41534
  FFF41531  F10005            bset    #0, 8+var_3[sp].b
loc_FFF41534:
  ; XREF IN: 0xFFF413CA(Code_Near_Jump), 0xFFF413D8(Code_Near_Jump), 0xFFF413E1(Code_Near_Jump), 0xFFF413FA(Code_Near_Jump), 0xFFF41403(Code_Near_Jump), 0xFFF4142E(Code_Near_Jump), 0xFFF41433(Code_Near_Jump), 0xFFF41449(Code_Near_Jump), ... (+15)
  FFF41534  F5670E            btst    #7, 0Eh[r6].b
  FFF41537  2130              bne.b   loc_FFF41567  ; XREF OUT: 0xFFF41567:loc_FFF41567
  FFF41539  6157              cmp     #5, r7
  FFF4153B  212C              bne.b   loc_FFF41567  ; XREF OUT: 0xFFF41567:loc_FFF41567
  FFF4153D  05F7C700          bsr.a   sub_FFF4DD34  ; XREF OUT: 0xFFF4DD34:sub_FFF4DD34
  FFF41541  6101              cmp     #0, r1
  FFF41543  2024              beq.b   loc_FFF41567  ; XREF OUT: 0xFFF41567:loc_FFF41567
  FFF41545  F50501            btst    #5, 8+var_7[sp].b
  FFF41548  211C              bne.b   loc_FFF41564  ; XREF OUT: 0xFFF41564:loc_FFF41564
  FFF4154A  F50601            btst    #6, 8+var_7[sp].b
  FFF4154D  211A              bne.b   loc_FFF41567  ; XREF OUT: 0xFFF41567:loc_FFF41567
  FFF4154F  F50301            btst    #3, 8+var_7[sp].b
  FFF41552  2115              bne.b   loc_FFF41567  ; XREF OUT: 0xFFF41567:loc_FFF41567
  FFF41554  05B4C700          bsr.a   sub_FFF4DD08  ; XREF OUT: 0xFFF4DD08:sub_FFF4DD08
  FFF41558  6101              cmp     #0, r1
  FFF4155A  12                beq.s   loc_FFF41564  ; XREF OUT: 0xFFF41564:loc_FFF41564
  FFF4155B  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41561  F454              btst    #4, [r5].b
  FFF41563  1C                bne.s   loc_FFF41567  ; XREF OUT: 0xFFF41567:loc_FFF41567
loc_FFF41564:
  ; XREF IN: 0xFFF41548(Code_Near_Jump), 0xFFF4155A(Code_Near_Jump)
  FFF41564  F10505            bset    #5, 8+var_3[sp].b
loc_FFF41567:
  ; XREF IN: 0xFFF41537(Code_Near_Jump), 0xFFF4153B(Code_Near_Jump), 0xFFF41543(Code_Near_Jump), 0xFFF4154D(Code_Near_Jump), 0xFFF41552(Code_Near_Jump), 0xFFF41563(Code_Near_Jump)
  FFF41567  FBC2B3C20000      mov.l   #byte_C2B3, r12  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4156D  59C50D            movu.b  0Dh[r12], r5
  FFF41570  6105              cmp     #0, r5
  FFF41572  212C              bne.b   loc_FFF4159E  ; XREF OUT: 0xFFF4159E:loc_FFF4159E
  FFF41574  05362000          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF41578  6101              cmp     #0, r1
  FFF4157A  2124              bne.b   loc_FFF4159E  ; XREF OUT: 0xFFF4159E:loc_FFF4159E
  FFF4157C  FB5215DA0000      mov.l   #byte_DA15, r5  ; XREF OUT: 0x0000DA15:byte_DA15
  FFF41582  5855              movu.b  [r5], r5
  FFF41584  6105              cmp     #0, r5
  FFF41586  210F              bne.b   loc_FFF41595  ; XREF OUT: 0xFFF41595:loc_FFF41595
  FFF41588  FB52B9B50000      mov.l   #byte_B5B9, r5  ; XREF OUT: 0x0000B5B9:byte_B5B9
  FFF4158E  F451              btst    #1, [r5].b
  FFF41590  FCF10205          bmgeu   #4, 8+var_3[sp].b
  FFF41594  0A                bra.s   loc_FFF4159E  ; XREF OUT: 0xFFF4159E:loc_FFF4159E
loc_FFF41595:
  ; XREF IN: 0xFFF41586(Code_Near_Jump)
  FFF41595  FBF290DA0000      mov.l   #byte_DA90, r15  ; XREF OUT: 0x0000DA90:byte_DA90
  FFF4159B  F8F400            mov.b   #0, [r15]
loc_FFF4159E:
  ; XREF IN: 0xFFF41572(Code_Near_Jump), 0xFFF4157A(Code_Near_Jump), 0xFFF41594(Code_Near_Jump)
  FFF4159E  F50205            btst    #2, 8+var_3[sp].b
  FFF415A1  2141              bne.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415A3  F50105            btst    #1, 8+var_3[sp].b
  FFF415A6  213C              bne.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415A8  F5670E            btst    #7, 0Eh[r6].b
  FFF415AB  2137              bne.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415AD  6107              cmp     #0, r7
  FFF415AF  10                beq.s   loc_FFF415B7  ; XREF OUT: 0xFFF415B7:loc_FFF415B7
  FFF415B0  6137              cmp     #3, r7
  FFF415B2  15                beq.s   loc_FFF415B7  ; XREF OUT: 0xFFF415B7:loc_FFF415B7
  FFF415B3  6147              cmp     #4, r7
  FFF415B5  212D              bne.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
loc_FFF415B7:
  ; XREF IN: 0xFFF415AF(Code_Near_Jump), 0xFFF415B2(Code_Near_Jump)
  FFF415B7  F56710            btst    #7, 10h[r6].b
  FFF415BA  2028              beq.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415BC  FB4E608008        mov.l   #byte_88060, r4  ; XREF OUT: 0x00088060:byte_88060
  FFF415C1  B8CD              movu.w  6[r4], r5
  FFF415C3  76053601          cmp     #136h, r5
  FFF415C7  2A1B              bgt.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415C9  59C50D            movu.b  0Dh[r12], r5
  FFF415CC  6105              cmp     #0, r5
  FFF415CE  2114              bne.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415D0  05DA1F00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF415D4  6101              cmp     #0, r1
  FFF415D6  210C              bne.b   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415D8  05FE57FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF415DC  6101              cmp     #0, r1
  FFF415DE  1C                bne.s   loc_FFF415E2  ; XREF OUT: 0xFFF415E2:loc_FFF415E2
  FFF415DF  F10404            bset    #4, 8+var_4[sp].b
loc_FFF415E2:
  ; XREF IN: 0xFFF415A1(Code_Near_Jump), 0xFFF415A6(Code_Near_Jump), 0xFFF415AB(Code_Near_Jump), 0xFFF415B5(Code_Near_Jump), 0xFFF415BA(Code_Near_Jump), 0xFFF415C7(Code_Near_Jump), 0xFFF415CE(Code_Near_Jump), 0xFFF415D6(Code_Near_Jump), ... (+1)
  FFF415E2  5C03              movu.w  8+var_8[sp], r3
  FFF415E4  6103              cmp     #0, r3
  FFF415E6  2068              beq.b   loc_FFF4164E  ; XREF OUT: 0xFFF4164E:loc_FFF4164E
  FFF415E8  F400              btst    #0, [sp].b
  FFF415EA  2164              bne.b   loc_FFF4164E  ; XREF OUT: 0xFFF4164E:loc_FFF4164E
  FFF415EC  F404              btst    #4, [sp].b
  FFF415EE  200C              beq.b   loc_FFF415FA  ; XREF OUT: 0xFFF415FA:loc_FFF415FA
  FFF415F0  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF415F6  F454              btst    #4, [r5].b
  FFF415F8  2156              bne.b   loc_FFF4164E  ; XREF OUT: 0xFFF4164E:loc_FFF4164E
loc_FFF415FA:
  ; XREF IN: 0xFFF415EE(Code_Near_Jump)
  FFF415FA  F5670E            btst    #7, 0Eh[r6].b
  FFF415FD  212F              bne.b   loc_FFF4162C  ; XREF OUT: 0xFFF4162C:loc_FFF4162C
  FFF415FF  6147              cmp     #4, r7
  FFF41601  212B              bne.b   loc_FFF4162C  ; XREF OUT: 0xFFF4162C:loc_FFF4162C
  FFF41603  B464              movu.b  10h[r6], r4
  FFF41605  6D94              shll    #19h, r4
  FFF41607  69E4              shlr    #1Eh, r4
  FFF41609  5B45              movu.b  r4, r5
  FFF4160B  6135              cmp     #3, r5
  FFF4160D  211F              bne.b   loc_FFF4162C  ; XREF OUT: 0xFFF4162C:loc_FFF4162C
  FFF4160F  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41615  F452              btst    #2, [r5].b
  FFF41617  2015              beq.b   loc_FFF4162C  ; XREF OUT: 0xFFF4162C:loc_FFF4162C
  FFF41619  F401              btst    #1, [sp].b
  FFF4161B  200F              beq.b   loc_FFF4162A  ; XREF OUT: 0xFFF4162A:loc_FFF4162A
  FFF4161D  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF41623  B1C5              movu.b  6[r4], r5
  FFF41625  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF41628  2204              bgeu.b  loc_FFF4162C  ; XREF OUT: 0xFFF4162C:loc_FFF4162C
loc_FFF4162A:
  ; XREF IN: 0xFFF4161B(Code_Near_Jump)
  FFF4162A  6618              mov.l   #1, r8
loc_FFF4162C:
  ; XREF IN: 0xFFF415FD(Code_Near_Jump), 0xFFF41601(Code_Near_Jump), 0xFFF4160D(Code_Near_Jump), 0xFFF41617(Code_Near_Jump), 0xFFF41628(Code_Near_Jump)
  FFF4162C  F5670E            btst    #7, 0Eh[r6].b
  FFF4162F  2113              bne.b   loc_FFF41642  ; XREF OUT: 0xFFF41642:loc_FFF41642
  FFF41631  6157              cmp     #5, r7
  FFF41633  210F              bne.b   loc_FFF41642  ; XREF OUT: 0xFFF41642:loc_FFF41642
  FFF41635  F50601            btst    #6, 8+var_7[sp].b
  FFF41638  1A                bne.s   loc_FFF41642  ; XREF OUT: 0xFFF41642:loc_FFF41642
  FFF41639  05FBC600          bsr.a   sub_FFF4DD34  ; XREF OUT: 0xFFF4DD34:sub_FFF4DD34
  FFF4163D  6101              cmp     #0, r1
  FFF4163F  13                beq.s   loc_FFF41642  ; XREF OUT: 0xFFF41642:loc_FFF41642
  FFF41640  6619              mov.l   #1, r9
loc_FFF41642:
  ; XREF IN: 0xFFF4162F(Code_Near_Jump), 0xFFF41633(Code_Near_Jump), 0xFFF41638(Code_Near_Jump), 0xFFF4163F(Code_Near_Jump)
  FFF41642  F5670E            btst    #7, 0Eh[r6].b
  FFF41645  19                bne.s   loc_FFF4164E  ; XREF OUT: 0xFFF4164E:loc_FFF4164E
  FFF41646  6157              cmp     #5, r7
  FFF41648  1E                bne.s   loc_FFF4164E  ; XREF OUT: 0xFFF4164E:loc_FFF4164E
  FFF41649  611B              cmp     #1, r11
  FFF4164B  1B                bne.s   loc_FFF4164E  ; XREF OUT: 0xFFF4164E:loc_FFF4164E
  FFF4164C  661A              mov.l   #1, r10
loc_FFF4164E:
  ; XREF IN: 0xFFF415E6(Code_Near_Jump), 0xFFF415EA(Code_Near_Jump), 0xFFF415F8(Code_Near_Jump), 0xFFF41645(Code_Near_Jump), 0xFFF41648(Code_Near_Jump), 0xFFF4164B(Code_Near_Jump)
  FFF4164E  B886              movu.w  8+var_4[sp], r6
  FFF41650  6106              cmp     #0, r6
  FFF41652  2150              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF41654  F50601            btst    #6, 8+var_7[sp].b
  FFF41657  214B              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF41659  F401              btst    #1, [sp].b
  FFF4165B  2147              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF4165D  F400              btst    #0, [sp].b
  FFF4165F  2143              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF41661  F50301            btst    #3, 8+var_7[sp].b
  FFF41664  213E              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF41666  59C50D            movu.b  0Dh[r12], r5
  FFF41669  6105              cmp     #0, r5
  FFF4166B  2137              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF4166D  053D1F00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF41671  6101              cmp     #0, r1
  FFF41673  212F              bne.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
  FFF41675  6611              mov.l   #1, r1
  FFF41677  6108              cmp     #0, r8
  FFF41679  19                bne.s   loc_FFF41682  ; XREF OUT: 0xFFF41682:loc_FFF41682
  FFF4167A  610A              cmp     #0, r10
  FFF4167C  1E                bne.s   loc_FFF41682  ; XREF OUT: 0xFFF41682:loc_FFF41682
  FFF4167D  6109              cmp     #0, r9
  FFF4167F  1B                bne.s   loc_FFF41682  ; XREF OUT: 0xFFF41682:loc_FFF41682
  FFF41680  6601              mov.l   #0, r1
loc_FFF41682:
  ; XREF IN: 0xFFF41679(Code_Near_Jump), 0xFFF4167C(Code_Near_Jump), 0xFFF4167F(Code_Near_Jump)
  FFF41682  3976FB            bsr.w   sub_FFF411F8  ; XREF OUT: 0xFFF411F8:sub_FFF411F8
  FFF41685  F402              btst    #2, [sp].b
  FFF41687  200C              beq.b   loc_FFF41693  ; XREF OUT: 0xFFF41693:loc_FFF41693
  FFF41689  7C11              btst    #1, r1
  FFF4168B  210E              bne.b   loc_FFF41699  ; XREF OUT: 0xFFF41699:loc_FFF41699
  FFF4168D  7C01              btst    #0, r1
  FFF4168F  210E              bne.b   loc_FFF4169D  ; XREF OUT: 0xFFF4169D:loc_FFF4169D
  FFF41691  2E11              bra.b   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
loc_FFF41693:
  ; XREF IN: 0xFFF41687(Code_Near_Jump)
  FFF41693  7C01              btst    #0, r1
  FFF41695  18                bne.s   loc_FFF4169D  ; XREF OUT: 0xFFF4169D:loc_FFF4169D
  FFF41696  7C11              btst    #1, r1
  FFF41698  12                beq.s   loc_FFF416A2  ; XREF OUT: 0xFFF416A2:loc_FFF416A2
loc_FFF41699:
  ; XREF IN: 0xFFF4168B(Code_Near_Jump)
  FFF41699  F10204            bset    #2, 8+var_4[sp].b
  FFF4169C  0C                bra.s   loc_FFF416A0  ; XREF OUT: 0xFFF416A0:loc_FFF416A0
loc_FFF4169D:
  ; XREF IN: 0xFFF4168F(Code_Near_Jump), 0xFFF41695(Code_Near_Jump)
  FFF4169D  F10304            bset    #3, 8+var_4[sp].b
loc_FFF416A0:
  ; XREF IN: 0xFFF4169C(Code_Near_Jump)
  FFF416A0  B886              movu.w  8+var_4[sp], r6
loc_FFF416A2:
  ; XREF IN: 0xFFF41652(Code_Near_Jump), 0xFFF41657(Code_Near_Jump), 0xFFF4165B(Code_Near_Jump), 0xFFF4165F(Code_Near_Jump), 0xFFF41664(Code_Near_Jump), 0xFFF4166B(Code_Near_Jump), 0xFFF41673(Code_Near_Jump), 0xFFF41691(Code_Near_Jump), ... (+1)
  FFF416A2  6106              cmp     #0, r6
  FFF416A4  2117              bne.b   loc_FFF416BB  ; XREF OUT: 0xFFF416BB:loc_FFF416BB
  FFF416A6  6118              cmp     #1, r8
  FFF416A8  2113              bne.b   loc_FFF416BB  ; XREF OUT: 0xFFF416BB:loc_FFF416BB
  FFF416AA  F10104            bset    #1, 8+var_4[sp].b
  FFF416AD  B886              movu.w  8+var_4[sp], r6
  FFF416AF  F401              btst    #1, [sp].b
  FFF416B1  1A                bne.s   loc_FFF416BB  ; XREF OUT: 0xFFF416BB:loc_FFF416BB
  FFF416B2  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF416B8  3C5600            mov.b   #0, 6[r5]
loc_FFF416BB:
  ; XREF IN: 0xFFF416A4(Code_Near_Jump), 0xFFF416A8(Code_Near_Jump), 0xFFF416B1(Code_Near_Jump)
  FFF416BB  6106              cmp     #0, r6
  FFF416BD  2111              bne.b   loc_FFF416CE  ; XREF OUT: 0xFFF416CE:loc_FFF416CE
  FFF416BF  6109              cmp     #0, r9
  FFF416C1  15                beq.s   loc_FFF416C6  ; XREF OUT: 0xFFF416C6:loc_FFF416C6
  FFF416C2  F10305            bset    #3, 8+var_3[sp].b
  FFF416C5  0F                bra.s   loc_FFF416CC  ; XREF OUT: 0xFFF416CC:loc_FFF416CC
loc_FFF416C6:
  ; XREF IN: 0xFFF416C1(Code_Near_Jump)
  FFF416C6  610A              cmp     #0, r10
  FFF416C8  16                beq.s   loc_FFF416CE  ; XREF OUT: 0xFFF416CE:loc_FFF416CE
  FFF416C9  F10605            bset    #6, 8+var_3[sp].b
loc_FFF416CC:
  ; XREF IN: 0xFFF416C5(Code_Near_Jump)
  FFF416CC  B886              movu.w  8+var_4[sp], r6
loc_FFF416CE:
  ; XREF IN: 0xFFF416BD(Code_Near_Jump), 0xFFF416C8(Code_Near_Jump)
  FFF416CE  5C03              movu.w  8+var_8[sp], r3
  FFF416D0  4736              cmp     r3, r6
  FFF416D2  2024              beq.b   loc_FFF416F6  ; XREF OUT: 0xFFF416F6:loc_FFF416F6
  FFF416D4  B882              movu.w  8+var_4[sp], r2
  FFF416D6  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF416DC  D10502            mov.w   8+var_4[sp], [r5]
  FFF416DF  6102              cmp     #0, r2
  FFF416E1  2015              beq.b   loc_FFF416F6  ; XREF OUT: 0xFFF416F6:loc_FFF416F6
  FFF416E3  6103              cmp     #0, r3
  FFF416E5  2111              bne.b   loc_FFF416F6  ; XREF OUT: 0xFFF416F6:loc_FFF416F6
  FFF416E7  05DECDFF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF416EB  6101              cmp     #0, r1
  FFF416ED  19                bne.s   loc_FFF416F6  ; XREF OUT: 0xFFF416F6:loc_FFF416F6
  FFF416EE  F50505            btst    #5, 8+var_3[sp].b
  FFF416F1  1D                bne.s   loc_FFF416F6  ; XREF OUT: 0xFFF416F6:loc_FFF416F6
  FFF416F2  05BA1200          bsr.a   sub_FFF429AC  ; XREF OUT: 0xFFF429AC:sub_FFF429AC
loc_FFF416F6:
  ; XREF IN: 0xFFF41378(Code_Near_Jump), 0xFFF416D2(Code_Near_Jump), 0xFFF416E1(Code_Near_Jump), 0xFFF416E5(Code_Near_Jump), 0xFFF416ED(Code_Near_Jump), 0xFFF416F1(Code_Near_Jump)
  FFF416F6  3F6C09            rtsd    #24h, r6-r12
