; ============================================================================
; Function: sub_FFF43325
; Address:  0xFFF43325 - 0xFFF4341F (size=250 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF432BB (sub_FFF43283) [Code_Near_Call]
;   <- 0xFFF432F6 (sub_FFF43283) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
;   -> 0xFFF0A053 (sub_FFF0A053) [Code_Near_Call]
;   -> 0xFFF4356F (sub_FFF4356F) [Code_Near_Call]
;   -> 0xFFF43463 (sub_FFF43463) [Code_Near_Call]
; ============================================================================

sub_FFF43325:
  ; XREF IN: 0xFFF432BB(Code_Near_Call), 0xFFF432F6(Code_Near_Call)
  FFF43325  6E68              pushm   r6-r8
  FFF43327  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4332D  F452              btst    #2, [r5].b
  FFF4332F  FCDB42            scgeu.l r4
  FFF43332  5B1F              movu.b  r1, r15
  FFF43334  6618              mov.l   #1, r8
  FFF43336  714600            add     #0, r4, r6
  FFF43339  2127              bne.b   loc_FFF43360  ; XREF OUT: 0xFFF43360:loc_FFF43360
  FFF4333B  F450              btst    #0, [r5].b
  FFF4333D  2123              bne.b   loc_FFF43360  ; XREF OUT: 0xFFF43360:loc_FFF43360
  FFF4333F  610F              cmp     #0, r15
  FFF43341  2014              beq.b   loc_FFF43355  ; XREF OUT: 0xFFF43355:loc_FFF43355
  FFF43343  611F              cmp     #1, r15
  FFF43345  3BD500            bne.w   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
  FFF43348  FB4216D60000      mov.l   #byte_D616, r4  ; XREF OUT: 0x0000D616:byte_D616
  FFF4334E  F446              btst    #6, [r4].b
  FFF43350  2110              bne.b   loc_FFF43360  ; XREF OUT: 0xFFF43360:loc_FFF43360
  FFF43352  38C800            bra.w   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
loc_FFF43355:
  ; XREF IN: 0xFFF43341(Code_Near_Jump)
  FFF43355  FB4216D60000      mov.l   #byte_D616, r4  ; XREF OUT: 0x0000D616:byte_D616
  FFF4335B  F447              btst    #7, [r4].b
  FFF4335D  3ABD00            beq.w   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
loc_FFF43360:
  ; XREF IN: 0xFFF43339(Code_Near_Jump), 0xFFF4333D(Code_Near_Jump), 0xFFF43350(Code_Near_Jump)
  FFF43360  FF0132            sub     r3, r2, r1
  FFF43363  5B22              movu.b  r2, r2
  FFF43365  5B33              movu.b  r3, r3
  FFF43367  6608              mov.l   #0, r8
  FFF43369  4732              cmp     r3, r2
  FFF4336B  2A06              bgt.b   loc_FFF43371  ; XREF OUT: 0xFFF43371:loc_FFF43371
  FFF4336D  FC0714            neg     r1, r4
  FFF43370  0B                bra.s   loc_FFF43373  ; XREF OUT: 0xFFF43373:loc_FFF43373
loc_FFF43371:
  ; XREF IN: 0xFFF4336B(Code_Near_Jump)
  FFF43371  EF14              mov.l   r1, r4
loc_FFF43373:
  ; XREF IN: 0xFFF43370(Code_Near_Jump)
  FFF43373  5B44              movu.b  r4, r4
  FFF43375  61A4              cmp     #0Ah, r4
  FFF43377  2805              bge.b   loc_FFF4337C  ; XREF OUT: 0xFFF4337C:loc_FFF4337C
  FFF43379  38A100            bra.w   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
loc_FFF4337C:
  ; XREF IN: 0xFFF43377(Code_Near_Jump)
  FFF4337C  EFF7              mov.l   r15, r7
  FFF4337E  6106              cmp     #0, r6
  FFF43380  1D                bne.s   loc_FFF43385  ; XREF OUT: 0xFFF43385:loc_FFF43385
  FFF43381  F450              btst    #0, [r5].b
  FFF43383  2046              beq.b   loc_FFF433C9  ; XREF OUT: 0xFFF433C9:loc_FFF433C9
loc_FFF43385:
  ; XREF IN: 0xFFF43380(Code_Near_Jump)
  FFF43385  F05A              bclr    #2, [r5].b
  FFF43387  05FF0FFE          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF4338B  05C86CFC          bsr.a   sub_FFF0A053  ; XREF OUT: 0xFFF0A053:sub_FFF0A053
  FFF4338F  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF43395  F457              btst    #7, [r5].b
  FFF43397  2115              bne.b   loc_FFF433AC  ; XREF OUT: 0xFFF433AC:loc_FFF433AC
  FFF43399  FB42C4B50000      mov.l   #byte_B5C4, r4  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF4339F  5841              movu.b  [r4], r1
  FFF433A1  FB42ECB10000      mov.l   #byte_B1EC, r4  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF433A7  C341              mov.b   r1, [r4]
  FFF433A9  39C601            bsr.w   sub_FFF4356F  ; XREF OUT: 0xFFF4356F:sub_FFF4356F
loc_FFF433AC:
  ; XREF IN: 0xFFF43397(Code_Near_Jump)
  FFF433AC  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF433B2  F456              btst    #6, [r5].b
  FFF433B4  2115              bne.b   loc_FFF433C9  ; XREF OUT: 0xFFF433C9:loc_FFF433C9
  FFF433B6  FB52C4B50000      mov.l   #byte_B5C4, r5  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF433BC  B059              movu.b  1[r5], r1
  FFF433BE  FB52ECB10000      mov.l   #byte_B1EC, r5  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF433C4  8059              mov.b   r1, 1[r5]
  FFF433C6  399D00            bsr.w   sub_FFF43463  ; XREF OUT: 0xFFF43463:sub_FFF43463
loc_FFF433C9:
  ; XREF IN: 0xFFF43383(Code_Near_Jump), 0xFFF433B4(Code_Near_Jump)
  FFF433C9  6107              cmp     #0, r7
  FFF433CB  17                beq.s   loc_FFF433D2  ; XREF OUT: 0xFFF433D2:loc_FFF433D2
  FFF433CC  6117              cmp     #1, r7
  FFF433CE  2029              beq.b   loc_FFF433F7  ; XREF OUT: 0xFFF433F7:loc_FFF433F7
  FFF433D0  2E4A              bra.b   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
loc_FFF433D2:
  ; XREF IN: 0xFFF433CB(Code_Near_Jump)
  FFF433D2  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF433D8  F457              btst    #7, [r5].b
  FFF433DA  2040              beq.b   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
  FFF433DC  F05F              bclr    #7, [r5].b
  FFF433DE  05A80FFE          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF433E2  FB52C4B50000      mov.l   #byte_B5C4, r5  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF433E8  5851              movu.b  [r5], r1
  FFF433EA  FB52ECB10000      mov.l   #byte_B1EC, r5  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF433F0  C351              mov.b   r1, [r5]
  FFF433F2  397D01            bsr.w   sub_FFF4356F  ; XREF OUT: 0xFFF4356F:sub_FFF4356F
  FFF433F5  2E25              bra.b   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
loc_FFF433F7:
  ; XREF IN: 0xFFF433CE(Code_Near_Jump)
  FFF433F7  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF433FD  F456              btst    #6, [r5].b
  FFF433FF  201B              beq.b   loc_FFF4341A  ; XREF OUT: 0xFFF4341A:loc_FFF4341A
  FFF43401  F05E              bclr    #6, [r5].b
  FFF43403  05830FFE          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF43407  FB52C4B50000      mov.l   #byte_B5C4, r5  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF4340D  B059              movu.b  1[r5], r1
  FFF4340F  FB52ECB10000      mov.l   #byte_B1EC, r5  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF43415  8059              mov.b   r1, 1[r5]
  FFF43417  394C00            bsr.w   sub_FFF43463  ; XREF OUT: 0xFFF43463:sub_FFF43463
loc_FFF4341A:
  ; XREF IN: 0xFFF43345(Code_Near_Jump), 0xFFF43352(Code_Near_Jump), 0xFFF4335D(Code_Near_Jump), 0xFFF43379(Code_Near_Jump), 0xFFF433D0(Code_Near_Jump), 0xFFF433DA(Code_Near_Jump), 0xFFF433F5(Code_Near_Jump), 0xFFF433FF(Code_Near_Jump)
  FFF4341A  EF81              mov.l   r8, r1
  FFF4341C  3F6803            rtsd    #0Ch, r6-r8
