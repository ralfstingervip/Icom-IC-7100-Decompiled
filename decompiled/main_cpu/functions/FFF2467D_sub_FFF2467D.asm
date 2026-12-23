; ============================================================================
; Function: sub_FFF2467D
; Address:  0xFFF2467D - 0xFFF246FB (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CB4D (sub_FFF1CB43) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
; ============================================================================

sub_FFF2467D:
  ; XREF IN: 0xFFF1CB4D(Code_Near_Call)
  FFF2467D  6E67              pushm   r6-r7
  FFF2467F  FB6280B90000      mov.l   #byte_B980, r6  ; XREF OUT: 0x0000B980:byte_B980
  FFF24685  F067              bset    #7, [r6].b
  FFF24687  FB722BDA0000      mov.l   #byte_DA2B, r7  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF2468D  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF24693  F065              bset    #5, [r6].b
  FFF24695  3C7100            mov.b   #0, 1[r7]
  FFF24698  3C5105            mov.b   #5, 1[r5]
  FFF2469B  6615              mov.l   #1, r5
  FFF2469D  FB3218AB0000      mov.l   #byte_AB18, r3  ; XREF OUT: 0x0000AB18:byte_AB18
  FFF246A3  FB42F8AE0000      mov.l   #byte_AEF8, r4  ; XREF OUT: 0x0000AEF8:byte_AEF8
  FFF246A9  C335              mov.b   r5, [r3]
  FFF246AB  C345              mov.b   r5, [r4]
  FFF246AD  3CF400            mov.b   #0, 14h[r7]
  FFF246B0  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF246B6  FA447E0100        mov.b   #0, 17Eh[r4]
loc_FFF246BB:
  ; XREF IN: 0xFFF246CA(Code_Near_Jump)
  FFF246BB  394000            bsr.w   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF246BE  F467              btst    #7, [r6].b
  FFF246C0  FCDB52            scgeu.l r5
  FFF246C3  2014              beq.b   loc_FFF246D7  ; XREF OUT: 0xFFF246D7:loc_FFF246D7
  FFF246C5  B07D              movu.b  1[r7], r5
  FFF246C7  75554B            cmp     #4Bh, r5 ; 'K'
  FFF246CA  23F1              bltu.b  loc_FFF246BB  ; XREF OUT: 0xFFF246BB:loc_FFF246BB
  FFF246CC  FB3218AB0000      mov.l   #byte_AB18, r3  ; XREF OUT: 0x0000AB18:byte_AB18
  FFF246D2  F83400            mov.b   #0, [r3]
  FFF246D5  F06F              bclr    #7, [r6].b
loc_FFF246D7:
  ; XREF IN: 0xFFF246C3(Code_Near_Jump)
  FFF246D7  F06A              bclr    #2, [r6].b
  FFF246D9  3C7100            mov.b   #0, 1[r7]
loc_FFF246DC:
  ; XREF IN: 0xFFF246F6(Code_Near_Jump)
  FFF246DC  391F00            bsr.w   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF246DF  F465              btst    #5, [r6].b
  FFF246E1  FCDB52            scgeu.l r5
  FFF246E4  210E              bne.b   loc_FFF246F2  ; XREF OUT: 0xFFF246F2:loc_FFF246F2
  FFF246E6  F461              btst    #1, [r6].b
  FFF246E8  FCDB52            scgeu.l r5
  FFF246EB  1F                bne.s   loc_FFF246F2  ; XREF OUT: 0xFFF246F2:loc_FFF246F2
  FFF246EC  F462              btst    #2, [r6].b
  FFF246EE  FCDB52            scgeu.l r5
  FFF246F1  1F                bne.s   loc_FFF246F8  ; XREF OUT: 0xFFF246F8:loc_FFF246F8
loc_FFF246F2:
  ; XREF IN: 0xFFF246E4(Code_Near_Jump), 0xFFF246EB(Code_Near_Jump)
  FFF246F2  B07D              movu.b  1[r7], r5
  FFF246F4  61C5              cmp     #0Ch, r5
  FFF246F6  23E6              bltu.b  loc_FFF246DC  ; XREF OUT: 0xFFF246DC:loc_FFF246DC
loc_FFF246F8:
  ; XREF IN: 0xFFF246F1(Code_Near_Jump)
  FFF246F8  3F6702            rtsd    #8, r6-r7
