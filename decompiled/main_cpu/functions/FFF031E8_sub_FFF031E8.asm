; ============================================================================
; Function: sub_FFF031E8
; Address:  0xFFF031E8 - 0xFFF0345A (size=626 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28559 (sub_FFF284F7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9D648: 'ALC START           '
;   0xFFF9D65D: 'DRIVE START         '
; ============================================================================

sub_FFF031E8:
  ; XREF IN: 0xFFF28559(Code_Near_Call)
  FFF031E8  6E68              pushm   r6-r8
  FFF031EA  7100E8            add     #-18h, sp, sp
  FFF031ED  FB82102C0000      mov.l   #byte_2C10, r8  ; XREF OUT: 0x00002C10:byte_2C10
  FFF031F3  5D8F02            movu.w  4[r8], r15
  FFF031F6  6604              mov.l   #0, r4
  FFF031F8  EF43              mov.l   r4, r3
  FFF031FA  EFF2              mov.l   r15, r2
  FFF031FC  612F              cmp     #2, r15
  FFF031FE  2974              blt.b   loc_FFF03272  ; XREF OUT: 0xFFF03272:loc_FFF03272
  FFF03200  6142              cmp     #4, r2
  FFF03202  2A70              bgt.b   loc_FFF03272  ; XREF OUT: 0xFFF03272:loc_FFF03272
  FFF03204  FB22F8DBF9FF      mov.l   #unk_FFF9DBF8, r2  ; XREF OUT: 0xFFF9DBF8:unk_FFF9DBF8
  FFF0320A  EF01              mov.l   sp, r1
  FFF0320C  754318            mov.l   #18h, r3
  FFF0320F  7F8F              smovf
  FFF03211  FB5244CCF7FF      mov.l   #byte_FFF7CC44, r5; BE32 data -> 0xFFF9D672  ; XREF OUT: 0xFFF7CC44:byte_FFF7CC44
  FFF03217  5D8302            movu.w  4[r8], r3
  FFF0321A  FB62FC880000      mov.l   #byte_88FC, r6  ; XREF OUT: 0x000088FC:byte_88FC
  FFF03220  6C33              shll    #3, r3
  FFF03222  4B35              add     r3, r5
  FFF03224  EC52              mov.l   [r5], r2
  FFF03226  EF61              mov.l   r6, r1
  FFF03228  754315            mov.l   #15h, r3
  FFF0322B  EF67              mov.l   r6, r7
  FFF0322D  7F8F              smovf
  FFF0322F  5D8F02            movu.w  4[r8], r15
  FFF03232  71F5FE            add     #-2, r15, r5
  FFF03235  FDC354            shll    #3, r5, r4
  FFF03238  4B04              add     sp, r4
  FFF0323A  A84B              mov.l   4[r4], r3
  FFF0323C  EFF2              mov.l   r15, r2
  FFF0323E  5835              movu.b  [r3], r5
  FFF03240  FD74850A          div     #0Ah, r5
  FFF03244  4846              add     [r4], r6
  FFF03246  715530            add     #30h, r5, r5 ; '0'
  FFF03249  C365              mov.b   r5, [r6]
  FFF0324B  5B55              movu.b  r5, r5
  FFF0324D  755530            cmp     #30h, r5 ; '0'
  FFF03250  1C                bne.s   loc_FFF03254  ; XREF OUT: 0xFFF03254:loc_FFF03254
  FFF03251  F8644F            mov.b   #4Fh, [r6] ; 'O'
loc_FFF03254:
  ; XREF IN: 0xFFF03250(Code_Near_Jump)
  FFF03254  5835              movu.b  [r3], r5
  FFF03256  EF54              mov.l   r5, r4
  FFF03258  FD74840A          div     #0Ah, r4
  FFF0325C  63A4              mul     #0Ah, r4
  FFF0325E  4345              sub     r4, r5
  FFF03260  715530            add     #30h, r5, r5 ; '0'
  FFF03263  80E5              mov.b   r5, 2[r6]
  FFF03265  5B55              movu.b  r5, r5
  FFF03267  755530            cmp     #30h, r5 ; '0'
  FFF0326A  1C                bne.s   loc_FFF0326E  ; XREF OUT: 0xFFF0326E:loc_FFF0326E
  FFF0326B  3C624F            mov.b   #4Fh, 2[r6] ; 'O'
loc_FFF0326E:
  ; XREF IN: 0xFFF0326A(Code_Near_Jump)
  FFF0326E  EF74              mov.l   r7, r4
  FFF03270  6613              mov.l   #1, r3
loc_FFF03272:
  ; XREF IN: 0xFFF031FE(Code_Near_Jump), 0xFFF03202(Code_Near_Jump)
  FFF03272  61D2              cmp     #0Dh, r2
  FFF03274  295C              blt.b   loc_FFF032D0  ; XREF OUT: 0xFFF032D0:loc_FFF032D0
  FFF03276  755210            cmp     #10h, r2
  FFF03279  2A57              bgt.b   loc_FFF032D0  ; XREF OUT: 0xFFF032D0:loc_FFF032D0
  FFF0327B  FB5244CCF7FF      mov.l   #byte_FFF7CC44, r5; BE32 data -> 0xFFF9D672  ; XREF OUT: 0xFFF7CC44:byte_FFF7CC44
  FFF03281  6C3F              shll    #3, r15
  FFF03283  4BF5              add     r15, r5
  FFF03285  EC52              mov.l   [r5], r2
  FFF03287  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF0328D  754315            mov.l   #15h, r3
  FFF03290  7F8F              smovf
  FFF03292  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF03298  5853              movu.b  [r5], r3
  FFF0329A  5D8202            movu.w  4[r8], r2
  FFF0329D  EF34              mov.l   r3, r4
  FFF0329F  FD74840A          div     #0Ah, r4
  FFF032A3  714530            add     #30h, r4, r5 ; '0'
  FFF032A6  6104              cmp     #0, r4
  FFF032A8  1C                bne.s   loc_FFF032AC  ; XREF OUT: 0xFFF032AC:loc_FFF032AC
  FFF032A9  754520            mov.l   #20h, r5 ; ' '
loc_FFF032AC:
  ; XREF IN: 0xFFF032A8(Code_Near_Jump)
  FFF032AC  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF032B2  831D              mov.b   r5, 0Dh[r1]
  FFF032B4  EF35              mov.l   r3, r5
  FFF032B6  FD74850A          div     #0Ah, r5
  FFF032BA  63A5              mul     #0Ah, r5
  FFF032BC  4353              sub     r5, r3
  FFF032BE  713530            add     #30h, r3, r5 ; '0'
  FFF032C1  8395              mov.b   r5, 0Eh[r1]
  FFF032C3  5B55              movu.b  r5, r5
  FFF032C5  755530            cmp     #30h, r5 ; '0'
  FFF032C8  1C                bne.s   loc_FFF032CC  ; XREF OUT: 0xFFF032CC:loc_FFF032CC
  FFF032C9  3C1E4F            mov.b   #4Fh, 0Eh[r1] ; 'O'
loc_FFF032CC:
  ; XREF IN: 0xFFF032C8(Code_Near_Jump)
  FFF032CC  EF14              mov.l   r1, r4
  FFF032CE  6613              mov.l   #1, r3
loc_FFF032D0:
  ; XREF IN: 0xFFF03274(Code_Near_Jump), 0xFFF03279(Code_Near_Jump)
  FFF032D0  75524D            cmp     #4Dh, r2 ; 'M'
  FFF032D3  2805              bge.b   loc_FFF032D8  ; XREF OUT: 0xFFF032D8:loc_FFF032D8
  FFF032D5  388600            bra.w   loc_FFF0335B  ; XREF OUT: 0xFFF0335B:loc_FFF0335B
loc_FFF032D8:
  ; XREF IN: 0xFFF032D3(Code_Near_Jump)
  FFF032D8  75524E            cmp     #4Eh, r2 ; 'N'
  FFF032DB  2B05              ble.b   loc_FFF032E0  ; XREF OUT: 0xFFF032E0:loc_FFF032E0
  FFF032DD  387E00            bra.w   loc_FFF0335B  ; XREF OUT: 0xFFF0335B:loc_FFF0335B
loc_FFF032E0:
  ; XREF IN: 0xFFF032DB(Code_Near_Jump)
  FFF032E0  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF032E6  B8D1              movu.w  4[r5], r1
  FFF032E8  391006            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF032EB  5D8302            movu.w  4[r8], r3
  FFF032EE  FB5244CCF7FF      mov.l   #byte_FFF7CC44, r5; BE32 data -> 0xFFF9D672  ; XREF OUT: 0xFFF7CC44:byte_FFF7CC44
  FFF032F4  6C33              shll    #3, r3
  FFF032F6  4B35              add     r3, r5
  FFF032F8  5816              movu.b  [r1], r6
  FFF032FA  EC52              mov.l   [r5], r2
  FFF032FC  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF03302  754315            mov.l   #15h, r3
  FFF03305  7F8F              smovf
  FFF03307  EF64              mov.l   r6, r4
  FFF03309  FD748464          div     #64h, r4 ; 'd'
  FFF0330D  5D8202            movu.w  4[r8], r2
  FFF03310  714530            add     #30h, r4, r5 ; '0'
  FFF03313  6104              cmp     #0, r4
  FFF03315  1C                bne.s   loc_FFF03319  ; XREF OUT: 0xFFF03319:loc_FFF03319
  FFF03316  754520            mov.l   #20h, r5 ; ' '
loc_FFF03319:
  ; XREF IN: 0xFFF03315(Code_Near_Jump)
  FFF03319  EF64              mov.l   r6, r4
  FFF0331B  FD748464          div     #64h, r4 ; 'd'
  FFF0331F  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF03325  751464            mul     #64h, r4 ; 'd'
  FFF03328  8395              mov.b   r5, 0Eh[r1]
  FFF0332A  FF0546            sub     r4, r6, r5
  FFF0332D  66A3              mov.l   #0Ah, r3
  FFF0332F  FC2335            div     r3, r5
  FFF03332  715430            add     #30h, r5, r4 ; '0'
  FFF03335  EF65              mov.l   r6, r5
  FFF03337  FC2335            div     r3, r5
  FFF0333A  4F35              mul     r3, r5
  FFF0333C  4356              sub     r5, r6
  FFF0333E  839C              mov.b   r4, 0Fh[r1]
  FFF03340  716530            add     #30h, r6, r5 ; '0'
  FFF03343  5B44              movu.b  r4, r4
  FFF03345  841D              mov.b   r5, 11h[r1]
  FFF03347  755430            cmp     #30h, r4 ; '0'
  FFF0334A  1C                bne.s   loc_FFF0334E  ; XREF OUT: 0xFFF0334E:loc_FFF0334E
  FFF0334B  3C1F4F            mov.b   #4Fh, 0Fh[r1] ; 'O'
loc_FFF0334E:
  ; XREF IN: 0xFFF0334A(Code_Near_Jump)
  FFF0334E  B41D              movu.b  11h[r1], r5
  FFF03350  755530            cmp     #30h, r5 ; '0'
  FFF03353  1C                bne.s   loc_FFF03357  ; XREF OUT: 0xFFF03357:loc_FFF03357
  FFF03354  3C914F            mov.b   #4Fh, 11h[r1] ; 'O'
loc_FFF03357:
  ; XREF IN: 0xFFF03353(Code_Near_Jump)
  FFF03357  EF14              mov.l   r1, r4
  FFF03359  6613              mov.l   #1, r3
loc_FFF0335B:
  ; XREF IN: 0xFFF032D5(Code_Near_Jump), 0xFFF032DD(Code_Near_Jump)
  FFF0335B  755250            cmp     #50h, r2 ; 'P'
  FFF0335E  2805              bge.b   loc_FFF03363  ; XREF OUT: 0xFFF03363:loc_FFF03363
  FFF03360  389C00            bra.w   loc_FFF033FC  ; XREF OUT: 0xFFF033FC:loc_FFF033FC
loc_FFF03363:
  ; XREF IN: 0xFFF0335E(Code_Near_Jump)
  FFF03363  755254            cmp     #54h, r2 ; 'T'
  FFF03366  2B05              ble.b   loc_FFF0336B  ; XREF OUT: 0xFFF0336B:loc_FFF0336B
  FFF03368  389400            bra.w   loc_FFF033FC  ; XREF OUT: 0xFFF033FC:loc_FFF033FC
loc_FFF0336B:
  ; XREF IN: 0xFFF03366(Code_Near_Jump)
  FFF0336B  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03371  B8D1              movu.w  4[r5], r1
  FFF03373  398505            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03376  5815              movu.b  [r1], r5
  FFF03378  5D8302            movu.w  4[r8], r3
  FFF0337B  751564            mul     #64h, r5 ; 'd'
  FFF0337E  FD7885FF00        div     #0FFh, r5
  FFF03383  EF56              mov.l   r5, r6
  FFF03385  FB5244CCF7FF      mov.l   #byte_FFF7CC44, r5; BE32 data -> 0xFFF9D672  ; XREF OUT: 0xFFF7CC44:byte_FFF7CC44
  FFF0338B  6C33              shll    #3, r3
  FFF0338D  4B35              add     r3, r5
  FFF0338F  EC52              mov.l   [r5], r2
  FFF03391  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF03397  754315            mov.l   #15h, r3
  FFF0339A  7F8F              smovf
  FFF0339C  5B66              movu.b  r6, r6
  FFF0339E  EF64              mov.l   r6, r4
  FFF033A0  FD748464          div     #64h, r4 ; 'd'
  FFF033A4  714530            add     #30h, r4, r5 ; '0'
  FFF033A7  6104              cmp     #0, r4
  FFF033A9  1C                bne.s   loc_FFF033AD  ; XREF OUT: 0xFFF033AD:loc_FFF033AD
  FFF033AA  754520            mov.l   #20h, r5 ; ' '
loc_FFF033AD:
  ; XREF IN: 0xFFF033A9(Code_Near_Jump)
  FFF033AD  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF033B3  839D              mov.b   r5, 0Fh[r1]
  FFF033B5  EF65              mov.l   r6, r5
  FFF033B7  FD74850A          div     #0Ah, r5
  FFF033BB  754420            mov.l   #20h, r4 ; ' '
  FFF033BE  6105              cmp     #0, r5
  FFF033C0  2015              beq.b   loc_FFF033D5  ; XREF OUT: 0xFFF033D5:loc_FFF033D5
  FFF033C2  EF65              mov.l   r6, r5
  FFF033C4  FD748564          div     #64h, r5 ; 'd'
  FFF033C8  751564            mul     #64h, r5 ; 'd'
  FFF033CB  FF0456            sub     r5, r6, r4
  FFF033CE  FD74840A          div     #0Ah, r4
  FFF033D2  714430            add     #30h, r4, r4 ; '0'
loc_FFF033D5:
  ; XREF IN: 0xFFF033C0(Code_Near_Jump)
  FFF033D5  EF65              mov.l   r6, r5
  FFF033D7  FD74850A          div     #0Ah, r5
  FFF033DB  63A5              mul     #0Ah, r5
  FFF033DD  4356              sub     r5, r6
  FFF033DF  8414              mov.b   r4, 10h[r1]
  FFF033E1  716530            add     #30h, r6, r5 ; '0'
  FFF033E4  5B44              movu.b  r4, r4
  FFF033E6  841D              mov.b   r5, 11h[r1]
  FFF033E8  755430            cmp     #30h, r4 ; '0'
  FFF033EB  1C                bne.s   loc_FFF033EF  ; XREF OUT: 0xFFF033EF:loc_FFF033EF
  FFF033EC  3C904F            mov.b   #4Fh, 10h[r1] ; 'O'
loc_FFF033EF:
  ; XREF IN: 0xFFF033EB(Code_Near_Jump)
  FFF033EF  B41D              movu.b  11h[r1], r5
  FFF033F1  755530            cmp     #30h, r5 ; '0'
  FFF033F4  1C                bne.s   loc_FFF033F8  ; XREF OUT: 0xFFF033F8:loc_FFF033F8
  FFF033F5  3C914F            mov.b   #4Fh, 11h[r1] ; 'O'
loc_FFF033F8:
  ; XREF IN: 0xFFF033F4(Code_Near_Jump)
  FFF033F8  EF14              mov.l   r1, r4
  FFF033FA  6613              mov.l   #1, r3
loc_FFF033FC:
  ; XREF IN: 0xFFF03360(Code_Near_Jump), 0xFFF03368(Code_Near_Jump)
  FFF033FC  598506            movu.b  6[r8], r5
  FFF033FF  61F5              cmp     #0Fh, r5
  FFF03401  211E              bne.b   loc_FFF0341F  ; XREF OUT: 0xFFF0341F:loc_FFF0341F
  FFF03403  598207            movu.b  7[r8], r2
  FFF03406  6102              cmp     #0, r2
  FFF03408  2017              beq.b   loc_FFF0341F  ; XREF OUT: 0xFFF0341F:loc_FFF0341F
  FFF0340A  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF03410  FB2248D6F9FF      mov.l   #aAlcStart, r2; "ALC START           "  ; XREF OUT: 0xFFF9D648:aAlcStart
  FFF03416  754315            mov.l   #15h, r3
  FFF03419  EF16              mov.l   r1, r6
  FFF0341B  7F8F              smovf
  FFF0341D  2E21              bra.b   loc_FFF0343E  ; XREF OUT: 0xFFF0343E:loc_FFF0343E
loc_FFF0341F:
  ; XREF IN: 0xFFF03401(Code_Near_Jump), 0xFFF03408(Code_Near_Jump)
  FFF0341F  755510            cmp     #10h, r5
  FFF03422  2120              bne.b   loc_FFF03442  ; XREF OUT: 0xFFF03442:loc_FFF03442
  FFF03424  598507            movu.b  7[r8], r5
  FFF03427  6105              cmp     #0, r5
  FFF03429  2019              beq.b   loc_FFF03442  ; XREF OUT: 0xFFF03442:loc_FFF03442
  FFF0342B  FB12FC880000      mov.l   #byte_88FC, r1  ; XREF OUT: 0x000088FC:byte_88FC
  FFF03431  FB225DD6F9FF      mov.l   #aDriveStart, r2; "DRIVE START         "  ; XREF OUT: 0xFFF9D65D:aDriveStart
  FFF03437  754315            mov.l   #15h, r3
  FFF0343A  EF16              mov.l   r1, r6
  FFF0343C  7F8F              smovf
loc_FFF0343E:
  ; XREF IN: 0xFFF0341D(Code_Near_Jump)
  FFF0343E  EF64              mov.l   r6, r4
  FFF03440  2E15              bra.b   loc_FFF03455  ; XREF OUT: 0xFFF03455:loc_FFF03455
loc_FFF03442:
  ; XREF IN: 0xFFF03422(Code_Near_Jump), 0xFFF03429(Code_Near_Jump)
  FFF03442  6103              cmp     #0, r3
  FFF03444  2111              bne.b   loc_FFF03455  ; XREF OUT: 0xFFF03455:loc_FFF03455
  FFF03446  5D8302            movu.w  4[r8], r3
  FFF03449  FB5244CCF7FF      mov.l   #byte_FFF7CC44, r5; BE32 data -> 0xFFF9D672  ; XREF OUT: 0xFFF7CC44:byte_FFF7CC44
  FFF0344F  6C33              shll    #3, r3
  FFF03451  4B35              add     r3, r5
  FFF03453  EC54              mov.l   [r5], r4
loc_FFF03455:
  ; XREF IN: 0xFFF03440(Code_Near_Jump), 0xFFF03444(Code_Near_Jump)
  FFF03455  EF41              mov.l   r4, r1
  FFF03457  3F6809            rtsd    #24h, r6-r8
