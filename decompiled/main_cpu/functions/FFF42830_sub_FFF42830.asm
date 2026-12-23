; ============================================================================
; Function: sub_FFF42830
; Address:  0xFFF42830 - 0xFFF42956 (size=294 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D61 (sub_FFF28C7C) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF4296E (sub_FFF42956) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF04E30 (sub_FFF04E30) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF426BC (sub_FFF426A9) [Code_Near_Call]
;   -> 0xFFF42747 (sub_FFF42747) [Code_Near_Call]
;   -> 0xFFF42962 (sub_FFF42956) [Code_Near_Call]
; ============================================================================

sub_FFF42830:
  ; XREF IN: 0xFFF28D61(Code_Near_Call)
  FFF42830  6E67              pushm   r6-r7
  FFF42832  FB6292DA0000      mov.l   #byte_DA92, r6  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42838  F463              btst    #3, [r6].b
  FFF4283A  201B              beq.b   loc_FFF42855  ; XREF OUT: 0xFFF42855:loc_FFF42855
  FFF4283C  754412            mov.l   #12h, r4
  FFF4283F  F462              btst    #2, [r6].b
  FFF42841  14                beq.s   loc_FFF42845  ; XREF OUT: 0xFFF42845:loc_FFF42845
  FFF42842  75447D            mov.l   #7Dh, r4 ; '}'
loc_FFF42845:
  ; XREF IN: 0xFFF42841(Code_Near_Jump)
  FFF42845  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF4284B  453405            cmp     5[r3], r4
  FFF4284E  2A1A              bgt.b   loc_FFF42868  ; XREF OUT: 0xFFF42868:loc_FFF42868
  FFF42850  391E01            bsr.w   loc_FFF4296E  ; XREF OUT: 0xFFF4296E:loc_FFF4296E
  FFF42853  2E15              bra.b   loc_FFF42868  ; XREF OUT: 0xFFF42868:loc_FFF42868
loc_FFF42855:
  ; XREF IN: 0xFFF4283A(Code_Near_Jump)
  FFF42855  F461              btst    #1, [r6].b
  FFF42857  2011              beq.b   loc_FFF42868  ; XREF OUT: 0xFFF42868:loc_FFF42868
  FFF42859  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF4285F  B14D              movu.b  5[r4], r5
  FFF42861  7555C8            cmp     #-38h, r5
  FFF42864  2304              bltu.b  loc_FFF42868  ; XREF OUT: 0xFFF42868:loc_FFF42868
  FFF42866  F069              bclr    #1, [r6].b
loc_FFF42868:
  ; XREF IN: 0xFFF4284E(Code_Near_Jump), 0xFFF42853(Code_Near_Jump), 0xFFF42857(Code_Near_Jump), 0xFFF42864(Code_Near_Jump)
  FFF42868  FB4E05C008        mov.l   #byte_8C005, r4  ; XREF OUT: 0x0008C005:byte_8C005
  FFF4286D  F460              btst    #0, [r6].b
  FFF4286F  FCDB52            scgeu.l r5
  FFF42872  F54340            btst    #3, 40h[r4].b
  FFF42875  FCDB42            scgeu.l r4
  FFF42878  4754              cmp     r5, r4
  FFF4287A  2060              beq.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF4287C  7C05              btst    #0, r5
  FFF4287E  FCE063            bmltu   #0, [r6].b
  FFF42881  F460              btst    #0, [r6].b
  FFF42883  2157              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF42885  058B44FF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF42889  3946FD            bsr.w   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF4288C  6101              cmp     #0, r1
  FFF4288E  214C              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF42890  05A025FC          bsr.a   sub_FFF04E30  ; XREF OUT: 0xFFF04E30:sub_FFF04E30
  FFF42894  6101              cmp     #0, r1
  FFF42896  2144              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF42898  FB5293DA0000      mov.l   #byte_DA93, r5  ; XREF OUT: 0x0000DA93:byte_DA93
  FFF4289E  F457              btst    #7, [r5].b
  FFF428A0  203A              beq.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428A2  F467              btst    #7, [r6].b
  FFF428A4  2136              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428A6  F466              btst    #6, [r6].b
  FFF428A8  2132              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428AA  F465              btst    #5, [r6].b
  FFF428AC  212E              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428AE  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF428B4  F457              btst    #7, [r5].b
  FFF428B6  2124              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428B8  050DBCFF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF428BC  6101              cmp     #0, r1
  FFF428BE  211C              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428C0  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF428C6  F457              btst    #7, [r5].b
  FFF428C8  2112              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428CA  F453              btst    #3, [r5].b
  FFF428CC  210E              bne.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428CE  05C9BDFC          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF428D2  6101              cmp     #0, r1
  FFF428D4  1E                bne.s   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
  FFF428D5  39E7FD            bsr.w   loc_FFF426BC  ; XREF OUT: 0xFFF426BC:loc_FFF426BC
  FFF428D8  2E02              bra.b   loc_FFF428DA  ; XREF OUT: 0xFFF428DA:loc_FFF428DA
loc_FFF428DA:
  ; XREF IN: 0xFFF4287A(Code_Near_Jump), 0xFFF42883(Code_Near_Jump), 0xFFF4288E(Code_Near_Jump), 0xFFF42896(Code_Near_Jump), 0xFFF428A0(Code_Near_Jump), 0xFFF428A4(Code_Near_Jump), 0xFFF428A8(Code_Near_Jump), 0xFFF428AC(Code_Near_Jump), ... (+6)
  FFF428DA  F467              btst    #7, [r6].b
  FFF428DC  FCDB52            scgeu.l r5
  FFF428DF  EF54              mov.l   r5, r4
  FFF428E1  F466              btst    #6, [r6].b
  FFF428E3  FCDB52            scgeu.l r5
  FFF428E6  5754              or      r5, r4
  FFF428E8  203A              beq.b   loc_FFF42922  ; XREF OUT: 0xFFF42922:loc_FFF42922
  FFF428EA  FB7296DA0000      mov.l   #byte_DA96, r7  ; XREF OUT: 0x0000DA96:byte_DA96
  FFF428F0  5871              movu.b  [r7], r1
  FFF428F2  FB42F875F8FF      mov.l   #byte_FFF875F8, r4; BE32 fn -> 0xFFF42760  ; XREF OUT: 0xFFF875F8:byte_FFF875F8
  FFF428F8  FE6145            mov.l   [r1, r4], r5
  FFF428FB  7F15              jsr     r5
  FFF428FD  C371              mov.b   r1, [r7]
  FFF428FF  7551F0            cmp     #-10h, r1
  FFF42902  2920              blt.b   loc_FFF42922  ; XREF OUT: 0xFFF42922:loc_FFF42922
  FFF42904  7551F0            cmp     #-10h, r1
  FFF42907  1C                bne.s   loc_FFF4290B  ; XREF OUT: 0xFFF4290B:loc_FFF4290B
  FFF42908  F064              bset    #4, [r6].b
  FFF4290A  0F                bra.s   loc_FFF42911  ; XREF OUT: 0xFFF42911:loc_FFF42911
loc_FFF4290B:
  ; XREF IN: 0xFFF42907(Code_Near_Jump)
  FFF4290B  7551F1            cmp     #-0Fh, r1
  FFF4290E  1B                bne.s   loc_FFF42911  ; XREF OUT: 0xFFF42911:loc_FFF42911
  FFF4290F  F06C              bclr    #4, [r6].b
loc_FFF42911:
  ; XREF IN: 0xFFF4290A(Code_Near_Jump), 0xFFF4290E(Code_Near_Jump)
  FFF42911  F466              btst    #6, [r6].b
  FFF42913  12                beq.s   loc_FFF4291D  ; XREF OUT: 0xFFF4291D:loc_FFF4291D
  FFF42914  F06E              bclr    #6, [r6].b
  FFF42916  F467              btst    #7, [r6].b
  FFF42918  12                beq.s   loc_FFF42922  ; XREF OUT: 0xFFF42922:loc_FFF42922
  FFF42919  F87400            mov.b   #0, [r7]
  FFF4291C  0E                bra.s   loc_FFF42922  ; XREF OUT: 0xFFF42922:loc_FFF42922
loc_FFF4291D:
  ; XREF IN: 0xFFF42913(Code_Near_Jump)
  FFF4291D  F06F              bclr    #7, [r6].b
  FFF4291F  3928FE            bsr.w   sub_FFF42747  ; XREF OUT: 0xFFF42747:sub_FFF42747
loc_FFF42922:
  ; XREF IN: 0xFFF428E8(Code_Near_Jump), 0xFFF42902(Code_Near_Jump), 0xFFF42918(Code_Near_Jump), 0xFFF4291C(Code_Near_Jump)
  FFF42922  F465              btst    #5, [r6].b
  FFF42924  202F              beq.b   loc_FFF42953  ; XREF OUT: 0xFFF42953:loc_FFF42953
  FFF42926  FB7296DA0000      mov.l   #byte_DA96, r7  ; XREF OUT: 0x0000DA96:byte_DA96
  FFF4292C  5875              movu.b  [r7], r5
  FFF4292E  715400            add     #0, r5, r4
  FFF42931  2110              bne.b   loc_FFF42941  ; XREF OUT: 0xFFF42941:loc_FFF42941
  FFF42933  F460              btst    #0, [r6].b
  FFF42935  200F              beq.b   loc_FFF42944  ; XREF OUT: 0xFFF42944:loc_FFF42944
  FFF42937  F461              btst    #1, [r6].b
  FFF42939  210E              bne.b   loc_FFF42947  ; XREF OUT: 0xFFF42947:loc_FFF42947
  FFF4293B  392700            bsr.w   loc_FFF42962  ; XREF OUT: 0xFFF42962:loc_FFF42962
  FFF4293E  6614              mov.l   #1, r4
  FFF42940  0F                bra.s   loc_FFF42947  ; XREF OUT: 0xFFF42947:loc_FFF42947
loc_FFF42941:
  ; XREF IN: 0xFFF42931(Code_Near_Jump)
  FFF42941  F463              btst    #3, [r6].b
  FFF42943  1C                bne.s   loc_FFF42947  ; XREF OUT: 0xFFF42947:loc_FFF42947
loc_FFF42944:
  ; XREF IN: 0xFFF42935(Code_Near_Jump)
  FFF42944  7544FF            mov.l   #-1, r4
loc_FFF42947:
  ; XREF IN: 0xFFF42939(Code_Near_Jump), 0xFFF42940(Code_Near_Jump), 0xFFF42943(Code_Near_Jump)
  FFF42947  C374              mov.b   r4, [r7]
  FFF42949  5B44              movu.b  r4, r4
  FFF4294B  7554FF            cmp     #-1, r4
  FFF4294E  1D                bne.s   loc_FFF42953  ; XREF OUT: 0xFFF42953:loc_FFF42953
  FFF4294F  F06C              bclr    #4, [r6].b
  FFF42951  F06D              bclr    #5, [r6].b
loc_FFF42953:
  ; XREF IN: 0xFFF42924(Code_Near_Jump), 0xFFF4294E(Code_Near_Jump)
  FFF42953  3F6702            rtsd    #8, r6-r7
