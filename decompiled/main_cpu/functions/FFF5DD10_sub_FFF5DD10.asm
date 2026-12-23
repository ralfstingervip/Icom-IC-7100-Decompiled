; ============================================================================
; Function: sub_FFF5DD10
; Address:  0xFFF5DD10 - 0xFFF5DE6D (size=349 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF69284 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69581 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF698A3 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF6A5E7 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A840 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF77F19 (sub_FFF77F19) [Code_Near_Call]
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EFAF: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF5DD10:
  ; XREF IN: 0xFFF69284(Code_Near_Call), 0xFFF69581(Code_Near_Call), 0xFFF698A3(Code_Near_Call), 0xFFF6A5E7(Code_Near_Call), 0xFFF6A840(Code_Near_Call)
  FFF5DD10  6E6C              pushm   r6-r12
  FFF5DD12  7100E8            add     #-18h, sp, sp
  FFF5DD15  EF1A              mov.l   r1, r10
  FFF5DD17  FBC6FF            mov.l   #-1, r12
  FFF5DD1A  EF37              mov.l   r3, r7
  FFF5DD1C  EF26              mov.l   r2, r6
  FFF5DD1E  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DD24  EFA2              mov.l   r10, r2
  FFF5DD26  EFC3              mov.l   r12, r3
  FFF5DD28  EF48              mov.l   r4, r8
  FFF5DD2A  590B38            movu.b  18h+arg_0[sp], r11
  FFF5DD2D  590939            movu.b  18h+arg_1[sp], r9
  FFF5DD30  7F87              smovu
  FFF5DD32  FB5284140000      mov.l   #byte_1484, r5  ; XREF OUT: 0x00001484:byte_1484
  FFF5DD38  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5DD3E  E356              mov.l   r6, [r5]
  FFF5DD40  FB5288140000      mov.l   #byte_1488, r5  ; XREF OUT: 0x00001488:byte_1488
  FFF5DD46  AB8A              mov.l   18h+arg_4[sp], r2
  FFF5DD48  C34B              mov.b   r11, [r4]
  FFF5DD4A  E357              mov.l   r7, [r5]
  FFF5DD4C  FB528C140000      mov.l   #byte_148C, r5  ; XREF OUT: 0x0000148C:byte_148C
  FFF5DD52  FB4226160100      mov.l   #byte_11626, r4  ; XREF OUT: 0x00011626:byte_11626
  FFF5DD58  E358              mov.l   r8, [r5]
  FFF5DD5A  C349              mov.b   r9, [r4]
  FFF5DD5C  6102              cmp     #0, r2
  FFF5DD5E  200D              beq.b   loc_FFF5DD6B  ; XREF OUT: 0xFFF5DD6B:loc_FFF5DD6B
  FFF5DD60  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF5DD66  EFC3              mov.l   r12, r3
  FFF5DD68  7F87              smovu
  FFF5DD6A  0A                bra.s   loc_FFF5DD74  ; XREF OUT: 0xFFF5DD74:loc_FFF5DD74
loc_FFF5DD6B:
  ; XREF IN: 0xFFF5DD5E(Code_Near_Jump)
  FFF5DD6B  FB5227160100      mov.l   #byte_11627, r5  ; XREF OUT: 0x00011627:byte_11627
  FFF5DD71  F85400            mov.b   #0, [r5]
loc_FFF5DD74:
  ; XREF IN: 0xFFF5DD6A(Code_Near_Jump)
  FFF5DD74  AC05              mov.l   18h+arg_8[sp], r5
  FFF5DD76  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5DD7C  E345              mov.l   r5, [r4]
  FFF5DD7E  AC0D              mov.l   18h+arg_C[sp], r5
  FFF5DD80  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5DD86  E345              mov.l   r5, [r4]
  FFF5DD88  E30A              mov.l   r10, 18h+var_18[sp]
loc_FFF5DD8A:
  ; XREF IN: 0xFFF5DD98(Code_Near_Jump)
  FFF5DD8A  754314            mov.l   #14h, r3
  FFF5DD8D  EF01              mov.l   sp, r1
  FFF5DD8F  710204            add     #18h+var_14, sp, r2
  FFF5DD92  0587A101          bsr.a   sub_FFF77F19  ; XREF OUT: 0xFFF77F19:sub_FFF77F19
  FFF5DD96  6111              cmp     #1, r1
  FFF5DD98  2AF2              bgt.b   loc_FFF5DD8A  ; XREF OUT: 0xFFF5DD8A:loc_FFF5DD8A
  FFF5DD9A  FB4272160100      mov.l   #byte_11672, r4  ; XREF OUT: 0x00011672:byte_11672
  FFF5DDA0  F84400            mov.b   #0, [r4]
  FFF5DDA3  7601EEB9          cmp     #-4612h, r1
  FFF5DDA7  1E                bne.s   loc_FFF5DDAD  ; XREF OUT: 0xFFF5DDAD:loc_FFF5DDAD
  FFF5DDA8  3C0400            mov.b   #0, 18h+var_14[sp]
  FFF5DDAB  2E30              bra.b   loc_FFF5DDDB  ; XREF OUT: 0xFFF5DDDB:loc_FFF5DDDB
loc_FFF5DDAD:
  ; XREF IN: 0xFFF5DDA7(Code_Near_Jump)
  FFF5DDAD  FB22AFEFF9FF      mov.l   #aCIc7100Voice_1, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9EFAF:aCIc7100Voice_1
  FFF5DDB3  754310            mov.l   #10h, r3
  FFF5DDB6  EFA1              mov.l   r10, r1
  FFF5DDB8  7F83              scmpu
  FFF5DDBA  2121              bne.b   loc_FFF5DDDB  ; XREF OUT: 0xFFF5DDDB:loc_FFF5DDDB
  FFF5DDBC  EFA1              mov.l   r10, r1
  FFF5DDBE  6602              mov.l   #0, r2
  FFF5DDC0  EFC3              mov.l   r12, r3
  FFF5DDC2  7F80              suntil.b
  FFF5DDC4  FB26FE            mov.l   #-2, r2
  FFF5DDC7  4332              sub     r3, r2
  FFF5DDC9  755210            cmp     #10h, r2
  FFF5DDCC  250F              bleu.b  loc_FFF5DDDB  ; XREF OUT: 0xFFF5DDDB:loc_FFF5DDDB
  FFF5DDCE  FB1272160100      mov.l   #byte_11672, r1  ; XREF OUT: 0x00011672:byte_11672
  FFF5DDD4  710204            add     #18h+var_14, sp, r2
  FFF5DDD7  EFC3              mov.l   r12, r3
  FFF5DDD9  7F87              smovu
loc_FFF5DDDB:
  ; XREF IN: 0xFFF5DDAB(Code_Near_Jump), 0xFFF5DDBA(Code_Near_Jump), 0xFFF5DDCC(Code_Near_Jump)
  FFF5DDDB  710104            add     #18h+var_14, sp, r1
  FFF5DDDE  6602              mov.l   #0, r2
  FFF5DDE0  EFC3              mov.l   r12, r3
  FFF5DDE2  7F80              suntil.b
  FFF5DDE4  FB26FE            mov.l   #-2, r2
  FFF5DDE7  4332              sub     r3, r2
  FFF5DDE9  5B26              movu.b  r2, r6
  FFF5DDEB  6196              cmp     #9, r6
  FFF5DDED  19                bne.s   loc_FFF5DDF6  ; XREF OUT: 0xFFF5DDF6:loc_FFF5DDF6
  FFF5DDEE  B301              movu.b  18h+var_C[sp], r1
  FFF5DDF0  055CD1FB          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF5DDF4  8301              mov.b   r1, 18h+var_C[sp]
loc_FFF5DDF6:
  ; XREF IN: 0xFFF5DDED(Code_Near_Jump)
  FFF5DDF6  611B              cmp     #1, r11
  FFF5DDF8  15                beq.s   loc_FFF5DDFD  ; XREF OUT: 0xFFF5DDFD:loc_FFF5DDFD
  FFF5DDF9  614B              cmp     #4, r11
  FFF5DDFB  215B              bne.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
loc_FFF5DDFD:
  ; XREF IN: 0xFFF5DDF8(Code_Near_Jump)
  FFF5DDFD  6186              cmp     #8, r6
  FFF5DDFF  15                beq.s   loc_FFF5DE04  ; XREF OUT: 0xFFF5DE04:loc_FFF5DE04
  FFF5DE00  6196              cmp     #9, r6
  FFF5DE02  2154              bne.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
loc_FFF5DE04:
  ; XREF IN: 0xFFF5DDFF(Code_Near_Jump)
  FFF5DE04  710104            add     #18h+var_14, sp, r1
  FFF5DE07  6682              mov.l   #8, r2
  FFF5DE09  0567D0FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF5DE0D  6101              cmp     #0, r1
  FFF5DE0F  2047              beq.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
  FFF5DE11  B105              movu.b  18h+var_14[sp], r5
  FFF5DE13  755532            cmp     #32h, r5 ; '2'
  FFF5DE16  2140              bne.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
  FFF5DE18  B10D              movu.b  18h+var_13[sp], r5
  FFF5DE1A  755530            cmp     #30h, r5 ; '0'
  FFF5DE1D  2139              bne.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
  FFF5DE1F  6186              cmp     #8, r6
  FFF5DE21  200E              beq.b   loc_FFF5DE2F  ; XREF OUT: 0xFFF5DE2F:loc_FFF5DE2F
  FFF5DE23  B305              movu.b  18h+var_C[sp], r5
  FFF5DE25  755541            cmp     #41h, r5 ; 'A'
  FFF5DE28  292E              blt.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
  FFF5DE2A  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF5DE2D  2A29              bgt.b   loc_FFF5DE56  ; XREF OUT: 0xFFF5DE56:loc_FFF5DE56
loc_FFF5DE2F:
  ; XREF IN: 0xFFF5DE21(Code_Near_Jump)
  FFF5DE2F  FB120C150000      mov.l   #byte_150C, r1  ; XREF OUT: 0x0000150C:byte_150C
  FFF5DE35  F81600            mov.l   #0, [r1]
  FFF5DE38  710206            add     #18h+var_12, sp, r2
  FFF5DE3B  6663              mov.l   #6, r3
  FFF5DE3D  057DD0FB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF5DE41  6196              cmp     #9, r6
  FFF5DE43  211B              bne.b   loc_FFF5DE5E  ; XREF OUT: 0xFFF5DE5E:loc_FFF5DE5E
  FFF5DE45  B305              movu.b  18h+var_C[sp], r5
  FFF5DE47  FBF20C150000      mov.l   #byte_150C, r15  ; XREF OUT: 0x0000150C:byte_150C
  FFF5DE4D  0688F5            add     [r15].l, r5
  FFF5DE50  7154C0            add     #-40h, r5, r4
  FFF5DE53  E3F4              mov.l   r4, [r15]
  FFF5DE55  09                bra.s   loc_FFF5DE5E  ; XREF OUT: 0xFFF5DE5E:loc_FFF5DE5E
loc_FFF5DE56:
  ; XREF IN: 0xFFF5DDFB(Code_Near_Jump), 0xFFF5DE02(Code_Near_Jump), 0xFFF5DE0F(Code_Near_Jump), 0xFFF5DE16(Code_Near_Jump), 0xFFF5DE1D(Code_Near_Jump), 0xFFF5DE28(Code_Near_Jump), 0xFFF5DE2D(Code_Near_Jump)
  FFF5DE56  FBF20C150000      mov.l   #byte_150C, r15  ; XREF OUT: 0x0000150C:byte_150C
  FFF5DE5C  E3FC              mov.l   r12, [r15]
loc_FFF5DE5E:
  ; XREF IN: 0xFFF5DE43(Code_Near_Jump), 0xFFF5DE55(Code_Near_Jump)
  FFF5DE5E  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DE64  F8441B            mov.b   #1Bh, [r4]
  FFF5DE67  3904FD            bsr.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
  FFF5DE6A  3F6C0D            rtsd    #34h, r6-r12
