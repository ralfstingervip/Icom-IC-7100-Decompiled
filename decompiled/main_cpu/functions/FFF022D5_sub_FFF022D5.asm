; ============================================================================
; Function: sub_FFF022D5
; Address:  0xFFF022D5 - 0xFFF02407 (size=306 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF17541 (sub_FFF1753A) [Code_Near_Call]
;   <- 0xFFF17567 (sub_FFF1754D) [Code_Near_Call]
;   <- 0xFFF1757C (sub_FFF1754D) [Code_Near_Call]
;   <- 0xFFF175C8 (sub_FFF175AE) [Code_Near_Call]
;   <- 0xFFF175E7 (sub_FFF175AE) [Code_Near_Call]
;   <- 0xFFF17614 (sub_FFF1760E) [Code_Near_Call]
;   <- 0xFFF1761F (sub_FFF1760E) [Code_Near_Jump]
; ============================================================================

sub_FFF022D5:
  ; XREF IN: 0xFFF17541(Code_Near_Call), 0xFFF17567(Code_Near_Call), 0xFFF1757C(Code_Near_Call), 0xFFF175C8(Code_Near_Call), 0xFFF175E7(Code_Near_Call), 0xFFF17614(Code_Near_Call), 0xFFF1761F(Code_Near_Jump)
  FFF022D5  6E28              pushm   r2-r8
  FFF022D7  FB6E50C008        mov.l   #byte_8C050, r6  ; XREF OUT: 0x0008C050:byte_8C050
  FFF022DC  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF022E1  5845              movu.b  [r4], r5
  FFF022E3  FB2E10C008        mov.l   #byte_8C010, r2  ; XREF OUT: 0x0008C010:byte_8C010
  FFF022E8  5823              movu.b  [r2], r3
  FFF022EA  6688              mov.l   #8, r8
loc_FFF022EC:
  ; XREF IN: 0xFFF0237F(Code_Near_Jump)
  FFF022EC  6C11              shll    #1, r1
  FFF022EE  7C81              btst    #8, r1
  FFF022F0  2312              bltu.b  loc_FFF02302  ; XREF OUT: 0xFFF02302:loc_FFF02302
  FFF022F2  7A73              bclr    #7, r3
  FFF022F4  C323              mov.b   r3, [r2]
  FFF022F6  03                nop
  FFF022F7  03                nop
  FFF022F8  03                nop
  FFF022F9  03                nop
  FFF022FA  03                nop
  FFF022FB  03                nop
  FFF022FC  03                nop
  FFF022FD  03                nop
  FFF022FE  03                nop
  FFF022FF  03                nop
  FFF02300  2E13              bra.b   loc_FFF02313  ; XREF OUT: 0xFFF02313:loc_FFF02313
loc_FFF02302:
  ; XREF IN: 0xFFF022F0(Code_Near_Jump)
  FFF02302  7A75              bclr    #7, r5
  FFF02304  C345              mov.b   r5, [r4]
  FFF02306  7873              bset    #7, r3
  FFF02308  C323              mov.b   r3, [r2]
  FFF0230A  03                nop
  FFF0230B  03                nop
  FFF0230C  03                nop
  FFF0230D  03                nop
  FFF0230E  03                nop
  FFF0230F  03                nop
  FFF02310  03                nop
  FFF02311  03                nop
  FFF02312  03                nop
loc_FFF02313:
  ; XREF IN: 0xFFF02300(Code_Near_Jump)
  FFF02313  03                nop
  FFF02314  03                nop
  FFF02315  03                nop
  FFF02316  03                nop
  FFF02317  03                nop
  FFF02318  03                nop
  FFF02319  03                nop
  FFF0231A  03                nop
  FFF0231B  03                nop
  FFF0231C  03                nop
  FFF0231D  03                nop
  FFF0231E  03                nop
  FFF0231F  03                nop
  FFF02320  03                nop
  FFF02321  03                nop
  FFF02322  03                nop
  FFF02323  03                nop
  FFF02324  03                nop
  FFF02325  03                nop
  FFF02326  03                nop
  FFF02327  03                nop
  FFF02328  03                nop
  FFF02329  03                nop
  FFF0232A  03                nop
  FFF0232B  03                nop
  FFF0232C  03                nop
  FFF0232D  03                nop
  FFF0232E  03                nop
  FFF0232F  03                nop
  FFF02330  03                nop
  FFF02331  03                nop
  FFF02332  03                nop
  FFF02333  03                nop
  FFF02334  03                nop
  FFF02335  03                nop
  FFF02336  03                nop
  FFF02337  03                nop
  FFF02338  03                nop
  FFF02339  03                nop
  FFF0233A  03                nop
  FFF0233B  03                nop
  FFF0233C  03                nop
  FFF0233D  03                nop
  FFF0233E  03                nop
  FFF0233F  03                nop
  FFF02340  03                nop
  FFF02341  7865              bset    #6, r5
  FFF02343  C345              mov.b   r5, [r4]
  FFF02345  03                nop
  FFF02346  03                nop
  FFF02347  03                nop
  FFF02348  03                nop
  FFF02349  03                nop
  FFF0234A  03                nop
  FFF0234B  03                nop
  FFF0234C  03                nop
  FFF0234D  03                nop
  FFF0234E  03                nop
  FFF0234F  03                nop
  FFF02350  03                nop
  FFF02351  03                nop
  FFF02352  03                nop
  FFF02353  03                nop
  FFF02354  03                nop
  FFF02355  03                nop
  FFF02356  03                nop
  FFF02357  03                nop
  FFF02358  03                nop
  FFF02359  03                nop
  FFF0235A  03                nop
  FFF0235B  03                nop
  FFF0235C  03                nop
  FFF0235D  03                nop
  FFF0235E  03                nop
  FFF0235F  03                nop
  FFF02360  03                nop
  FFF02361  03                nop
  FFF02362  03                nop
  FFF02363  03                nop
  FFF02364  03                nop
  FFF02365  03                nop
  FFF02366  03                nop
  FFF02367  03                nop
  FFF02368  03                nop
  FFF02369  03                nop
  FFF0236A  03                nop
  FFF0236B  03                nop
  FFF0236C  03                nop
  FFF0236D  03                nop
  FFF0236E  03                nop
  FFF0236F  03                nop
  FFF02370  03                nop
  FFF02371  03                nop
  FFF02372  03                nop
  FFF02373  03                nop
  FFF02374  03                nop
  FFF02375  03                nop
  FFF02376  03                nop
  FFF02377  03                nop
  FFF02378  03                nop
  FFF02379  7A65              bclr    #6, r5
  FFF0237B  C345              mov.b   r5, [r4]
  FFF0237D  6018              sub     #1, r8
  FFF0237F  3B6DFF            bne.w   loc_FFF022EC  ; XREF OUT: 0xFFF022EC:loc_FFF022EC
  FFF02382  7A73              bclr    #7, r3
  FFF02384  C323              mov.b   r3, [r2]
  FFF02386  03                nop
  FFF02387  03                nop
  FFF02388  03                nop
  FFF02389  03                nop
  FFF0238A  03                nop
  FFF0238B  03                nop
  FFF0238C  03                nop
  FFF0238D  03                nop
  FFF0238E  03                nop
  FFF0238F  03                nop
  FFF02390  03                nop
  FFF02391  03                nop
  FFF02392  03                nop
  FFF02393  03                nop
  FFF02394  03                nop
  FFF02395  03                nop
  FFF02396  03                nop
  FFF02397  03                nop
  FFF02398  03                nop
  FFF02399  03                nop
  FFF0239A  03                nop
  FFF0239B  03                nop
  FFF0239C  03                nop
  FFF0239D  03                nop
  FFF0239E  03                nop
  FFF0239F  03                nop
  FFF023A0  03                nop
  FFF023A1  03                nop
  FFF023A2  03                nop
  FFF023A3  03                nop
  FFF023A4  03                nop
  FFF023A5  03                nop
  FFF023A6  03                nop
  FFF023A7  03                nop
  FFF023A8  03                nop
  FFF023A9  03                nop
  FFF023AA  03                nop
  FFF023AB  03                nop
  FFF023AC  03                nop
  FFF023AD  03                nop
  FFF023AE  03                nop
  FFF023AF  03                nop
  FFF023B0  03                nop
  FFF023B1  03                nop
  FFF023B2  03                nop
  FFF023B3  03                nop
  FFF023B4  03                nop
  FFF023B5  03                nop
  FFF023B6  03                nop
  FFF023B7  03                nop
  FFF023B8  03                nop
  FFF023B9  03                nop
  FFF023BA  03                nop
  FFF023BB  03                nop
  FFF023BC  03                nop
  FFF023BD  03                nop
  FFF023BE  03                nop
  FFF023BF  03                nop
  FFF023C0  03                nop
  FFF023C1  03                nop
  FFF023C2  03                nop
  FFF023C3  03                nop
  FFF023C4  03                nop
  FFF023C5  03                nop
  FFF023C6  7865              bset    #6, r5
  FFF023C8  C345              mov.b   r5, [r4]
  FFF023CA  03                nop
  FFF023CB  03                nop
  FFF023CC  03                nop
  FFF023CD  03                nop
  FFF023CE  03                nop
  FFF023CF  03                nop
  FFF023D0  03                nop
  FFF023D1  03                nop
  FFF023D2  03                nop
  FFF023D3  03                nop
  FFF023D4  03                nop
  FFF023D5  03                nop
  FFF023D6  03                nop
  FFF023D7  03                nop
  FFF023D8  03                nop
  FFF023D9  03                nop
  FFF023DA  03                nop
  FFF023DB  03                nop
  FFF023DC  03                nop
  FFF023DD  03                nop
  FFF023DE  03                nop
  FFF023DF  03                nop
  FFF023E0  03                nop
  FFF023E1  03                nop
  FFF023E2  03                nop
  FFF023E3  03                nop
  FFF023E4  03                nop
  FFF023E5  03                nop
  FFF023E6  03                nop
  FFF023E7  03                nop
  FFF023E8  03                nop
  FFF023E9  03                nop
  FFF023EA  03                nop
  FFF023EB  03                nop
  FFF023EC  03                nop
  FFF023ED  03                nop
  FFF023EE  03                nop
  FFF023EF  5867              movu.b  [r6], r7
  FFF023F1  7C77              btst    #7, r7
  FFF023F3  6601              mov.l   #0, r1
  FFF023F5  FDE021            bmgeu   #0, r1
  FFF023F8  03                nop
  FFF023F9  03                nop
  FFF023FA  03                nop
  FFF023FB  03                nop
  FFF023FC  03                nop
  FFF023FD  03                nop
  FFF023FE  03                nop
  FFF023FF  03                nop
  FFF02400  7A65              bclr    #6, r5
  FFF02402  C345              mov.b   r5, [r4]
  FFF02404  6F28              popm    r2-r8
  FFF02406  02                rts
