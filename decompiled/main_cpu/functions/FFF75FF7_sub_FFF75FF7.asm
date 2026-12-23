; ============================================================================
; Function: sub_FFF75FF7
; Address:  0xFFF75FF7 - 0xFFF76129 (size=306 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF763E6 (sub_FFF763C8) [Code_Near_Call]
;   <- 0xFFF7641F (sub_FFF763C8) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF87E14: 'GR-FILE '
;   0xFFF9F814: 'FAT12   '
;   0xFFF9F826: 'FAT32   '
;   0xFFF9F81D: 'FAT16   '
; ============================================================================

sub_FFF75FF7:
  ; XREF IN: 0xFFF763E6(Code_Near_Call), 0xFFF7641F(Code_Near_Call)
  FFF75FF7  6E6A              pushm   r6-r10
  FFF75FF9  582A              movu.b  [r2], r10
  FFF75FFB  F814EB            mov.b   #-15h, [r1]
  FFF75FFE  5825              movu.b  [r2], r5
  FFF76000  EF39              mov.l   r3, r9
  FFF76002  EF28              mov.l   r2, r8
  FFF76004  EF17              mov.l   r1, r7
  FFF76006  6135              cmp     #3, r5
  FFF76008  1D                bne.s   loc_FFF7600D  ; XREF OUT: 0xFFF7600D:loc_FFF7600D
  FFF76009  754558            mov.l   #58h, r5 ; 'X'
  FFF7600C  0C                bra.s   loc_FFF76010  ; XREF OUT: 0xFFF76010:loc_FFF76010
loc_FFF7600D:
  ; XREF IN: 0xFFF76008(Code_Near_Jump)
  FFF7600D  75453C            mov.l   #3Ch, r5 ; '<'
loc_FFF76010:
  ; XREF IN: 0xFFF7600C(Code_Near_Jump)
  FFF76010  807D              mov.b   r5, 1[r7]
  FFF76012  3C7290            mov.b   #-70h, 2[r7]
  FFF76015  717103            add     #3, r7, r1
  FFF76018  FB22147EF8FF      mov.l   #aGrFile, r2; "GR-FILE "  ; XREF OUT: 0xFFF87E14:aGrFile
  FFF7601E  6683              mov.l   #8, r3
  FFF76020  7F8F              smovf
  FFF76022  6613              mov.l   #1, r3
  FFF76024  ED9503            mov.l   0Ch[r9], r5
  FFF76027  FD6253            shll    r5, r3
  FFF7602A  82FB              mov.b   r3, 0Bh[r7]
  FFF7602C  6883              shlr    #8, r3
  FFF7602E  8373              mov.b   r3, 0Ch[r7]
  FFF76030  ED8503            mov.l   0Ch[r8], r5
  FFF76033  837D              mov.b   r5, 0Dh[r7]
  FFF76035  ED8505            mov.l   14h[r8], r5
  FFF76038  83F5              mov.b   r5, 0Eh[r7]
  FFF7603A  6885              shlr    #8, r5
  FFF7603C  83FD              mov.b   r5, 0Fh[r7]
  FFF7603E  3CF002            mov.b   #2, 10h[r7]
  FFF76041  613A              cmp     #3, r10
  FFF76043  2014              beq.b   loc_FFF76057  ; XREF OUT: 0xFFF76057:loc_FFF76057
  FFF76045  ED8504            mov.l   10h[r8], r5
  FFF76048  847D              mov.b   r5, 11h[r7]
  FFF7604A  6885              shlr    #8, r5
  FFF7604C  84F5              mov.b   r5, 12h[r7]
  FFF7604E  ED8509            mov.l   24h[r8], r5
  FFF76051  85F5              mov.b   r5, 16h[r7]
  FFF76053  6885              shlr    #8, r5
  FFF76055  85FD              mov.b   r5, 17h[r7]
loc_FFF76057:
  ; XREF IN: 0xFFF76043(Code_Near_Jump)
  FFF76057  ED9401            mov.l   4[r9], r4
  FFF7605A  0681840B          sub     2Ch[r8].l, r4
  FFF7605E  FD8845            shlr    #8, r4, r5
  FFF76061  7704000001        cmp     #10000h, r4
  FFF76066  2208              bgeu.b  loc_FFF7606E  ; XREF OUT: 0xFFF7606E:loc_FFF7606E
  FFF76068  84FC              mov.b   r4, 13h[r7]
  FFF7606A  8575              mov.b   r5, 14h[r7]
  FFF7606C  2E13              bra.b   loc_FFF7607F  ; XREF OUT: 0xFFF7607F:loc_FFF7607F
loc_FFF7606E:
  ; XREF IN: 0xFFF76066(Code_Near_Jump)
  FFF7606E  C77420            mov.b   r4, 20h[r7]
  FFF76071  C77521            mov.b   r5, 21h[r7]
  FFF76074  FD9045            shlr    #10h, r4, r5
  FFF76077  6984              shlr    #18h, r4
  FFF76079  C77522            mov.b   r5, 22h[r7]
  FFF7607C  C77423            mov.b   r4, 23h[r7]
loc_FFF7607F:
  ; XREF IN: 0xFFF7606C(Code_Near_Jump)
  FFF7607F  C5971015          mov.b   10h[r9], 15h[r7]
  FFF76083  5D9504            movu.w  8[r9], r5
  FFF76086  717624            add     #24h, r7, r6 ; '$'
  FFF76089  8675              mov.b   r5, 18h[r7]
  FFF7608B  6885              shlr    #8, r5
  FFF7608D  867D              mov.b   r5, 19h[r7]
  FFF7608F  5D9505            movu.w  0Ah[r9], r5
  FFF76092  86F5              mov.b   r5, 1Ah[r7]
  FFF76094  6885              shlr    #8, r5
  FFF76096  86FD              mov.b   r5, 1Bh[r7]
  FFF76098  EC93              mov.l   [r9], r3
  FFF7609A  8773              mov.b   r3, 1Ch[r7]
  FFF7609C  FD8835            shlr    #8, r3, r5
  FFF7609F  FD9034            shlr    #10h, r3, r4
  FFF760A2  6983              shlr    #18h, r3
  FFF760A4  877D              mov.b   r5, 1Dh[r7]
  FFF760A6  87F4              mov.b   r4, 1Eh[r7]
  FFF760A8  87FB              mov.b   r3, 1Fh[r7]
  FFF760AA  613A              cmp     #3, r10
  FFF760AC  2126              bne.b   loc_FFF760D2  ; XREF OUT: 0xFFF760D2:loc_FFF760D2
  FFF760AE  ED8309            mov.l   24h[r8], r3
  FFF760B1  C363              mov.b   r3, [r6]
  FFF760B3  FD8834            shlr    #8, r3, r4
  FFF760B6  FD9035            shlr    #10h, r3, r5
  FFF760B9  6983              shlr    #18h, r3
  FFF760BB  806C              mov.b   r4, 1[r6]
  FFF760BD  80E5              mov.b   r5, 2[r6]
  FFF760BF  80EB              mov.b   r3, 3[r6]
  FFF760C1  F9620200000002    mov.l   #2000000h, 8[r6]
  FFF760C8  F9620300060001    mov.l   #1000600h, 0Ch[r6]
  FFF760CF  71661C            add     #1Ch, r6, r6
loc_FFF760D2:
  ; XREF IN: 0xFFF760AC(Code_Near_Jump)
  FFF760D2  ED9503            mov.l   0Ch[r9], r5
  FFF760D5  6195              cmp     #9, r5
  FFF760D7  2112              bne.b   loc_FFF760E9  ; XREF OUT: 0xFFF760E9:loc_FFF760E9
  FFF760D9  ED9501            mov.l   4[r9], r5
  FFF760DC  7605400B          cmp     #0B40h, r5
  FFF760E0  16                beq.s   loc_FFF760E6  ; XREF OUT: 0xFFF760E6:loc_FFF760E6
  FFF760E1  7605A005          cmp     #5A0h, r5
  FFF760E5  1C                bne.s   loc_FFF760E9  ; XREF OUT: 0xFFF760E9:loc_FFF760E9
loc_FFF760E6:
  ; XREF IN: 0xFFF760E0(Code_Near_Jump)
  FFF760E6  6605              mov.l   #0, r5
  FFF760E8  0C                bra.s   loc_FFF760EC  ; XREF OUT: 0xFFF760EC:loc_FFF760EC
loc_FFF760E9:
  ; XREF IN: 0xFFF760D7(Code_Near_Jump), 0xFFF760E5(Code_Near_Jump)
  FFF760E9  754580            mov.l   #-80h, r5
loc_FFF760EC:
  ; XREF IN: 0xFFF760E8(Code_Near_Jump)
  FFF760EC  C365              mov.b   r5, [r6]
  FFF760EE  3C6229            mov.b   #29h, 2[r6] ; ')'
  FFF760F1  716107            add     #7, r6, r1
  FFF760F4  718201            add     #1, r8, r2
  FFF760F7  66B3              mov.l   #0Bh, r3
  FFF760F9  7F8F              smovf
  FFF760FB  716303            add     #3, r6, r3
  FFF760FE  E1830A            mov.l   28h[r8], [r3]
  FFF76101  FB2214F8F9FF      mov.l   #aFat12, r2; "FAT12   "  ; XREF OUT: 0xFFF9F814:aFat12
  FFF76107  611A              cmp     #1, r10
  FFF76109  2011              beq.b   loc_FFF7611A  ; XREF OUT: 0xFFF7611A:loc_FFF7611A
  FFF7610B  FB2226F8F9FF      mov.l   #aFat32, r2; "FAT32   "  ; XREF OUT: 0xFFF9F826:aFat32
  FFF76111  612A              cmp     #2, r10
  FFF76113  1F                bne.s   loc_FFF7611A  ; XREF OUT: 0xFFF7611A:loc_FFF7611A
  FFF76114  FB221DF8F9FF      mov.l   #aFat16, r2; "FAT16   "  ; XREF OUT: 0xFFF9F81D:aFat16
loc_FFF7611A:
  ; XREF IN: 0xFFF76109(Code_Near_Jump), 0xFFF76113(Code_Near_Jump)
  FFF7611A  716112            add     #12h, r6, r1
  FFF7611D  6683              mov.l   #8, r3
  FFF7611F  7F8F              smovf
  FFF76121  F979FFAA55        mov.w   #55AAh, 1FEh[r7]
  FFF76126  3F6A05            rtsd    #14h, r6-r10
