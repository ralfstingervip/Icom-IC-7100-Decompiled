; ============================================================================
; Function: sub_FFF05171
; Address:  0xFFF05171 - 0xFFF05360 (size=495 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF04EF4 (sub_FFF04EE7) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF42BFE (sub_FFF42BFE) [Code_Near_Call]
; ============================================================================

sub_FFF05171:
  ; XREF IN: 0xFFF04EF4(Code_Near_Call)
  FFF05171  6E6A              pushm   r6-r10
  FFF05173  6040              sub     #4, sp
  FFF05175  FB5297DA0000      mov.l   #byte_DA97, r5  ; XREF OUT: 0x0000DA97:byte_DA97
  FFF0517B  6608              mov.l   #0, r8
  FFF0517D  F457              btst    #7, [r5].b
  FFF0517F  FCDB52            scgeu.l r5
  FFF05182  3BDB01            bne.w   loc_FFF0535D  ; XREF OUT: 0xFFF0535D:loc_FFF0535D
  FFF05185  FBA247890000      mov.l   #byte_8947, r10  ; XREF OUT: 0x00008947:byte_8947
  FFF0518B  58A5              movu.b  [r10], r5
  FFF0518D  6105              cmp     #0, r5
  FFF0518F  3B8C01            bne.w   loc_FFF0531B  ; XREF OUT: 0xFFF0531B:loc_FFF0531B
  FFF05192  FBF250890000      mov.l   #byte_8950, r15  ; XREF OUT: 0x00008950:byte_8950
  FFF05198  58F5              movu.b  [r15], r5
  FFF0519A  6105              cmp     #0, r5
  FFF0519C  3B7F01            bne.w   loc_FFF0531B  ; XREF OUT: 0xFFF0531B:loc_FFF0531B
  FFF0519F  05371C03          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF051A3  6607              mov.l   #0, r7
  FFF051A5  6101              cmp     #0, r1
  FFF051A7  3B7601            bne.w   loc_FFF0531D  ; XREF OUT: 0xFFF0531D:loc_FFF0531D
  FFF051AA  FB9212890000      mov.l   #byte_8912, r9  ; XREF OUT: 0x00008912:byte_8912
  FFF051B0  F491              btst    #1, [r9].b
  FFF051B2  207F              beq.b   loc_FFF05231  ; XREF OUT: 0xFFF05231:loc_FFF05231
  FFF051B4  FB2237890000      mov.l   #byte_8937, r2  ; XREF OUT: 0x00008937:byte_8937
  FFF051BA  5825              movu.b  [r2], r5
  FFF051BC  6105              cmp     #0, r5
  FFF051BE  210E              bne.b   loc_FFF051CC  ; XREF OUT: 0xFFF051CC:loc_FFF051CC
  FFF051C0  FB3251890000      mov.l   #byte_8951, r3  ; XREF OUT: 0x00008951:byte_8951
  FFF051C6  5834              movu.b  [r3], r4
  FFF051C8  6104              cmp     #0, r4
  FFF051CA  2067              beq.b   loc_FFF05231  ; XREF OUT: 0xFFF05231:loc_FFF05231
loc_FFF051CC:
  ; XREF IN: 0xFFF051BE(Code_Near_Jump)
  FFF051CC  6105              cmp     #0, r5
  FFF051CE  2020              beq.b   loc_FFF051EE  ; XREF OUT: 0xFFF051EE:loc_FFF051EE
  FFF051D0  B02D              movu.b  1[r2], r5
  FFF051D2  B0A3              movu.b  2[r2], r3
  FFF051D4  FB424A890000      mov.l   #byte_894A, r4  ; XREF OUT: 0x0000894A:byte_894A
  FFF051DA  7635F000          or      #0F0h, r5
  FFF051DE  7633F000          or      #0F0h, r3
  FFF051E2  804D              mov.b   r5, 1[r4]
  FFF051E4  80C3              mov.b   r3, 2[r4]
  FFF051E6  3C4300            mov.b   #0, 3[r4]
  FFF051E9  3C4400            mov.b   #0, 4[r4]
  FFF051EC  2E1D              bra.b   loc_FFF05209  ; XREF OUT: 0xFFF05209:loc_FFF05209
loc_FFF051EE:
  ; XREF IN: 0xFFF051CE(Code_Near_Jump)
  FFF051EE  FB424A890000      mov.l   #byte_894A, r4  ; XREF OUT: 0x0000894A:byte_894A
  FFF051F4  FB5242890000      mov.l   #byte_8942, r5  ; XREF OUT: 0x00008942:byte_8942
  FFF051FA  3C41F0            mov.b   #-10h, 1[r4]
  FFF051FD  C5540102          mov.b   1[r5], 2[r4]
  FFF05201  C5540203          mov.b   2[r5], 3[r4]
  FFF05205  C5540304          mov.b   3[r5], 4[r4]
loc_FFF05209:
  ; XREF IN: 0xFFF051EC(Code_Near_Jump)
  FFF05209  6605              mov.l   #0, r5
  FFF0520B  FB3251890000      mov.l   #byte_8951, r3  ; XREF OUT: 0x00008951:byte_8951
  FFF05211  C325              mov.b   r5, [r2]
  FFF05213  C335              mov.b   r5, [r3]
  FFF05215  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF0521B  3CD100            mov.b   #0, 11h[r5]
  FFF0521E  B04D              movu.b  1[r4], r5
  FFF05220  FBF250890000      mov.l   #byte_8950, r15  ; XREF OUT: 0x00008950:byte_8950
  FFF05226  64F5              and     #0Fh, r5
  FFF05228  6215              add     #1, r5
  FFF0522A  80AD              mov.b   r5, 3[r2]
  FFF0522C  F8F406            mov.b   #6, [r15]
  FFF0522F  6617              mov.l   #1, r7
loc_FFF05231:
  ; XREF IN: 0xFFF051B2(Code_Near_Jump), 0xFFF051CA(Code_Near_Jump)
  FFF05231  FB4214890000      mov.l   #byte_8914, r4  ; XREF OUT: 0x00008914:byte_8914
  FFF05237  5845              movu.b  [r4], r5
  FFF05239  6105              cmp     #0, r5
  FFF0523B  3AA100            beq.w   loc_FFF052DC  ; XREF OUT: 0xFFF052DC:loc_FFF052DC
  FFF0523E  0572A403          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF05242  FD78911027        divu    #2710h, r1
  FFF05247  EF12              mov.l   r1, r2
  FFF05249  FB623D890000      mov.l   #byte_893D, r6  ; XREF OUT: 0x0000893D:byte_893D
  FFF0524F  716102            add     #2, r6, r1
  FFF05252  5F22              movu.w  r2, r2
  FFF05254  058E5701          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF05258  B0ED              movu.b  3[r6], r5
  FFF0525A  F804B0            mov.b   #-50h, 4+var_4[sp]
  FFF0525D  7625F000          and     #0F0h, r5
  FFF05261  80ED              mov.b   r5, 3[r6]
  FFF05263  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF05269  B3D9              movu.b  0Fh[r5], r1
  FFF0526B  64F1              and     #0Fh, r1
  FFF0526D  050C9200          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF05271  6101              cmp     #0, r1
  FFF05273  13                beq.s   loc_FFF05276  ; XREF OUT: 0xFFF05276:loc_FFF05276
  FFF05274  F000              bset    #0, [sp].b
loc_FFF05276:
  ; XREF IN: 0xFFF05273(Code_Near_Jump)
  FFF05276  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF0527C  5845              movu.b  [r4], r5
  FFF0527E  6105              cmp     #0, r5
  FFF05280  200F              beq.b   loc_FFF0528F  ; XREF OUT: 0xFFF0528F:loc_FFF0528F
  FFF05282  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF05288  5845              movu.b  [r4], r5
  FFF0528A  6125              cmp     #2, r5
  FFF0528C  13                beq.s   loc_FFF0528F  ; XREF OUT: 0xFFF0528F:loc_FFF0528F
  FFF0528D  F001              bset    #1, [sp].b
loc_FFF0528F:
  ; XREF IN: 0xFFF05280(Code_Near_Jump), 0xFFF0528C(Code_Near_Jump)
  FFF0528F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF05295  B545              movu.b  14h[r4], r5
  FFF05297  F496              btst    #6, [r9].b
  FFF05299  FCE802            bmgeu   #2, [sp].b
  FFF0529C  6105              cmp     #0, r5
  FFF0529E  12                beq.s   loc_FFF052A8  ; XREF OUT: 0xFFF052A8:loc_FFF052A8
  FFF0529F  B0E5              movu.b  2[r6], r5
  FFF052A1  755533            cmp     #33h, r5 ; '3'
  FFF052A4  2804              bge.b   loc_FFF052A8  ; XREF OUT: 0xFFF052A8:loc_FFF052A8
  FFF052A6  F003              bset    #3, [sp].b
loc_FFF052A8:
  ; XREF IN: 0xFFF0529E(Code_Near_Jump), 0xFFF052A4(Code_Near_Jump)
  FFF052A8  C006              mov.b   4+var_4[sp], [r6]
  FFF052AA  0506A403          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF052AE  F804F0            mov.b   #-10h, 4+var_4[sp]
  FFF052B1  7701F0A546        cmp     #46A5F0h, r1
  FFF052B6  210E              bne.b   loc_FFF052C4  ; XREF OUT: 0xFFF052C4:loc_FFF052C4
  FFF052B8  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF052BE  F55301            btst    #3, 1[r5].b
  FFF052C1  13                beq.s   loc_FFF052C4  ; XREF OUT: 0xFFF052C4:loc_FFF052C4
  FFF052C2  F003              bset    #3, [sp].b
loc_FFF052C4:
  ; XREF IN: 0xFFF052B6(Code_Near_Jump), 0xFFF052C1(Code_Near_Jump)
  FFF052C4  C40601            mov.b   4+var_4[sp], 1[r6]
  FFF052C7  F495              btst    #5, [r9].b
  FFF052C9  202E              beq.b   loc_FFF052F7  ; XREF OUT: 0xFFF052F7:loc_FFF052F7
  FFF052CB  B0E5              movu.b  2[r6], r5
  FFF052CD  F09D              bclr    #5, [r9].b
  FFF052CF  754415            mov.l   #15h, r4
  FFF052D2  6165              cmp     #6, r5
  FFF052D4  2904              blt.b   loc_FFF052D8  ; XREF OUT: 0xFFF052D8:loc_FFF052D8
  FFF052D6  6614              mov.l   #1, r4
loc_FFF052D8:
  ; XREF IN: 0xFFF052D4(Code_Near_Jump)
  FFF052D8  80E4              mov.b   r4, 2[r6]
  FFF052DA  2E1D              bra.b   loc_FFF052F7  ; XREF OUT: 0xFFF052F7:loc_FFF052F7
loc_FFF052DC:
  ; XREF IN: 0xFFF0523B(Code_Near_Jump)
  FFF052DC  FB623D890000      mov.l   #byte_893D, r6  ; XREF OUT: 0x0000893D:byte_893D
  FFF052E2  FB5242890000      mov.l   #byte_8942, r5  ; XREF OUT: 0x00008942:byte_8942
  FFF052E8  F864B0            mov.b   #-50h, [r6]
  FFF052EB  C5560101          mov.b   1[r5], 1[r6]
  FFF052EF  C5560202          mov.b   2[r5], 2[r6]
  FFF052F3  C5560303          mov.b   3[r5], 3[r6]
loc_FFF052F7:
  ; XREF IN: 0xFFF052C9(Code_Near_Jump), 0xFFF052DA(Code_Near_Jump)
  FFF052F7  FB2242890000      mov.l   #byte_8942, r2  ; XREF OUT: 0x00008942:byte_8942
  FFF052FD  EF61              mov.l   r6, r1
  FFF052FF  6653              mov.l   #5, r3
  FFF05301  05FA6207          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF05305  6101              cmp     #0, r1
  FFF05307  2016              beq.b   loc_FFF0531D  ; XREF OUT: 0xFFF0531D:loc_FFF0531D
  FFF05309  FB1242890000      mov.l   #byte_8942, r1  ; XREF OUT: 0x00008942:byte_8942
  FFF0530F  EF62              mov.l   r6, r2
  FFF05311  6653              mov.l   #5, r3
  FFF05313  7F8F              smovf
  FFF05315  6617              mov.l   #1, r7
  FFF05317  F8A405            mov.b   #5, [r10]
  FFF0531A  0B                bra.s   loc_FFF0531D  ; XREF OUT: 0xFFF0531D:loc_FFF0531D
loc_FFF0531B:
  ; XREF IN: 0xFFF0518F(Code_Near_Jump), 0xFFF0519C(Code_Near_Jump)
  FFF0531B  6617              mov.l   #1, r7
loc_FFF0531D:
  ; XREF IN: 0xFFF051A7(Code_Near_Jump), 0xFFF05307(Code_Near_Jump), 0xFFF0531A(Code_Near_Jump)
  FFF0531D  6107              cmp     #0, r7
  FFF0531F  203E              beq.b   loc_FFF0535D  ; XREF OUT: 0xFFF0535D:loc_FFF0535D
  FFF05321  58A3              movu.b  [r10], r3
  FFF05323  6103              cmp     #0, r3
  FFF05325  2015              beq.b   loc_FFF0533A  ; XREF OUT: 0xFFF0533A:loc_FFF0533A
  FFF05327  6013              sub     #1, r3
  FFF05329  C3A3              mov.b   r3, [r10]
  FFF0532B  5B33              movu.b  r3, r3
  FFF0532D  FB5241890000      mov.l   #byte_8941, r5  ; XREF OUT: 0x00008941:byte_8941
  FFF05333  7E13              neg     r3
  FFF05335  FEC358            movu.b  [r3, r5], r8
  FFF05338  2E1F              bra.b   loc_FFF05357  ; XREF OUT: 0xFFF05357:loc_FFF05357
loc_FFF0533A:
  ; XREF IN: 0xFFF05325(Code_Near_Jump)
  FFF0533A  FBF250890000      mov.l   #byte_8950, r15  ; XREF OUT: 0x00008950:byte_8950
  FFF05340  58F3              movu.b  [r15], r3
  FFF05342  6103              cmp     #0, r3
  FFF05344  2013              beq.b   loc_FFF05357  ; XREF OUT: 0xFFF05357:loc_FFF05357
  FFF05346  6013              sub     #1, r3
  FFF05348  C3F3              mov.b   r3, [r15]
  FFF0534A  5B33              movu.b  r3, r3
  FFF0534C  FB524F890000      mov.l   #byte_894F, r5  ; XREF OUT: 0x0000894F:byte_894F
  FFF05352  7E13              neg     r3
  FFF05354  FEC358            movu.b  [r3, r5], r8
loc_FFF05357:
  ; XREF IN: 0xFFF05338(Code_Near_Jump), 0xFFF05344(Code_Near_Jump)
  FFF05357  EF81              mov.l   r8, r1
  FFF05359  05A5D803          bsr.a   sub_FFF42BFE  ; XREF OUT: 0xFFF42BFE:sub_FFF42BFE
loc_FFF0535D:
  ; XREF IN: 0xFFF05182(Code_Near_Jump), 0xFFF0531F(Code_Near_Jump)
  FFF0535D  3F6A06            rtsd    #18h, r6-r10
