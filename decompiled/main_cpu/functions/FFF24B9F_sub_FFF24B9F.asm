; ============================================================================
; Function: sub_FFF24B9F
; Address:  0xFFF24B9F - 0xFFF24D3D (size=414 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28E5E (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F90 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290ED (sub_FFF28FBC) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF24D59 (sub_FFF24D59) [Code_Near_Call]
;   -> 0xFFF24E4C (sub_FFF24E4C) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF45434 (sub_FFF45434) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF2616C (sub_FFF2616C) [Code_Near_Call]
;   -> 0xFFF28A97 (sub_FFF28A97) [Code_Near_Call]
;   -> 0xFFF56933 (sub_FFF56933) [Code_Near_Jump]
; ============================================================================

sub_FFF24B9F:
  ; XREF IN: 0xFFF28E5E(Code_Near_Call), 0xFFF28F90(Code_Near_Call), 0xFFF290ED(Code_Near_Call)
  FFF24B9F  7EA6              push.l  r6
  FFF24BA1  FB42F9AE0000      mov.l   #byte_AEF9, r4  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF24BA7  F447              btst    #7, [r4].b
  FFF24BA9  FCDB52            scgeu.l r5
  FFF24BAC  754342            mov.l   #42h, r3 ; 'B'
  FFF24BAF  6105              cmp     #0, r5
  FFF24BB1  1C                bne.s   loc_FFF24BB5  ; XREF OUT: 0xFFF24BB5:loc_FFF24BB5
  FFF24BB2  754322            mov.l   #22h, r3 ; '"'
loc_FFF24BB5:
  ; XREF IN: 0xFFF24BB1(Code_Near_Jump)
  FFF24BB5  FB6243DA0000      mov.l   #byte_DA43, r6  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF24BBB  456303            cmp     3[r6], r3
  FFF24BBE  2A18              bgt.b   loc_FFF24BD6  ; XREF OUT: 0xFFF24BD6:loc_FFF24BD6
  FFF24BC0  7C05              btst    #0, r5
  FFF24BC2  FCFC43            bmltu   #7, [r4].b
  FFF24BC5  3C6300            mov.b   #0, 3[r6]
  FFF24BC8  399101            bsr.w   sub_FFF24D59  ; XREF OUT: 0xFFF24D59:sub_FFF24D59
  FFF24BCB  6101              cmp     #0, r1
  FFF24BCD  11                beq.s   loc_FFF24BD6  ; XREF OUT: 0xFFF24BD6:loc_FFF24BD6
  FFF24BCE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24BD4  F054              bset    #4, [r5].b
loc_FFF24BD6:
  ; XREF IN: 0xFFF24BBE(Code_Near_Jump), 0xFFF24BCD(Code_Near_Jump)
  FFF24BD6  FB521BA80000      mov.l   #byte_A81B, r5  ; XREF OUT: 0x0000A81B:byte_A81B
  FFF24BDC  754332            mov.l   #32h, r3 ; '2'
  FFF24BDF  F456              btst    #6, [r5].b
  FFF24BE1  14                beq.s   loc_FFF24BE5  ; XREF OUT: 0xFFF24BE5:loc_FFF24BE5
  FFF24BE2  754355            mov.l   #55h, r3 ; 'U'
loc_FFF24BE5:
  ; XREF IN: 0xFFF24BE1(Code_Near_Jump)
  FFF24BE5  456305            cmp     5[r6], r3
  FFF24BE8  2A35              bgt.b   loc_FFF24C1D  ; XREF OUT: 0xFFF24C1D:loc_FFF24C1D
  FFF24BEA  FCFC5F            bnot    #7, [r5].b
  FFF24BED  F05E              bclr    #6, [r5].b
  FFF24BEF  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF24BF5  3C6500            mov.b   #0, 5[r6]
  FFF24BF8  F456              btst    #6, [r5].b
  FFF24BFA  211B              bne.b   loc_FFF24C15  ; XREF OUT: 0xFFF24C15:loc_FFF24C15
  FFF24BFC  FB4229D90000      mov.l   #byte_D929, r4  ; XREF OUT: 0x0000D929:byte_D929
  FFF24C02  5845              movu.b  [r4], r5
  FFF24C04  6105              cmp     #0, r5
  FFF24C06  210F              bne.b   loc_FFF24C15  ; XREF OUT: 0xFFF24C15:loc_FFF24C15
  FFF24C08  394402            bsr.w   sub_FFF24E4C  ; XREF OUT: 0xFFF24E4C:sub_FFF24E4C
  FFF24C0B  6101              cmp     #0, r1
  FFF24C0D  18                bne.s   loc_FFF24C15  ; XREF OUT: 0xFFF24C15:loc_FFF24C15
  FFF24C0E  051B0FFE          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF24C12  6101              cmp     #0, r1
  FFF24C14  11                beq.s   loc_FFF24C1D  ; XREF OUT: 0xFFF24C1D:loc_FFF24C1D
loc_FFF24C15:
  ; XREF IN: 0xFFF24BFA(Code_Near_Jump), 0xFFF24C06(Code_Near_Jump), 0xFFF24C0D(Code_Near_Jump)
  FFF24C15  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24C1B  F054              bset    #4, [r5].b
loc_FFF24C1D:
  ; XREF IN: 0xFFF24BE8(Code_Near_Jump), 0xFFF24C14(Code_Near_Jump)
  FFF24C1D  05849002          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF24C21  6181              cmp     #8, r1
  FFF24C23  2161              bne.b   loc_FFF24C84  ; XREF OUT: 0xFFF24C84:loc_FFF24C84
  FFF24C25  FB3204AF0000      mov.l   #byte_AF04, r3  ; XREF OUT: 0x0000AF04:byte_AF04
  FFF24C2B  5835              movu.b  [r3], r5
  FFF24C2D  6105              cmp     #0, r5
  FFF24C2F  201A              beq.b   loc_FFF24C49  ; XREF OUT: 0xFFF24C49:loc_FFF24C49
  FFF24C31  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF24C37  B445              movu.b  10h[r4], r5
  FFF24C39  75557D            cmp     #7Dh, r5 ; '}'
  FFF24C3C  230D              bltu.b  loc_FFF24C49  ; XREF OUT: 0xFFF24C49:loc_FFF24C49
  FFF24C3E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24C44  F054              bset    #4, [r5].b
  FFF24C46  F83400            mov.b   #0, [r3]
loc_FFF24C49:
  ; XREF IN: 0xFFF24C2F(Code_Near_Jump), 0xFFF24C3C(Code_Near_Jump)
  FFF24C49  05EB0702          bsr.a   sub_FFF45434  ; XREF OUT: 0xFFF45434:sub_FFF45434
  FFF24C4D  FB4203AF0000      mov.l   #byte_AF03, r4  ; XREF OUT: 0x0000AF03:byte_AF03
  FFF24C53  5845              movu.b  [r4], r5
  FFF24C55  6101              cmp     #0, r1
  FFF24C57  1A                bne.s   loc_FFF24C61  ; XREF OUT: 0xFFF24C61:loc_FFF24C61
  FFF24C58  6105              cmp     #0, r5
  FFF24C5A  203C              beq.b   loc_FFF24C96  ; XREF OUT: 0xFFF24C96:loc_FFF24C96
  FFF24C5C  F84400            mov.b   #0, [r4]
  FFF24C5F  2E1B              bra.b   loc_FFF24C7A  ; XREF OUT: 0xFFF24C7A:loc_FFF24C7A
loc_FFF24C61:
  ; XREF IN: 0xFFF24C57(Code_Near_Jump)
  FFF24C61  6105              cmp     #0, r5
  FFF24C63  2133              bne.b   loc_FFF24C96  ; XREF OUT: 0xFFF24C96:loc_FFF24C96
  FFF24C65  FB3204AF0000      mov.l   #byte_AF04, r3  ; XREF OUT: 0x0000AF04:byte_AF04
  FFF24C6B  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF24C71  F83401            mov.b   #1, [r3]
  FFF24C74  3CD000            mov.b   #0, 10h[r5]
  FFF24C77  F84401            mov.b   #1, [r4]
loc_FFF24C7A:
  ; XREF IN: 0xFFF24C5F(Code_Near_Jump)
  FFF24C7A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24C80  F054              bset    #4, [r5].b
  FFF24C82  2E14              bra.b   loc_FFF24C96  ; XREF OUT: 0xFFF24C96:loc_FFF24C96
loc_FFF24C84:
  ; XREF IN: 0xFFF24C23(Code_Near_Jump)
  FFF24C84  6605              mov.l   #0, r5
  FFF24C86  FB4203AF0000      mov.l   #byte_AF03, r4  ; XREF OUT: 0x0000AF03:byte_AF03
  FFF24C8C  FB3204AF0000      mov.l   #byte_AF04, r3  ; XREF OUT: 0x0000AF04:byte_AF04
  FFF24C92  C345              mov.b   r5, [r4]
  FFF24C94  C335              mov.b   r5, [r3]
loc_FFF24C96:
  ; XREF IN: 0xFFF24C5A(Code_Near_Jump), 0xFFF24C63(Code_Near_Jump), 0xFFF24C82(Code_Near_Jump)
  FFF24C96  05E774FE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF24C9A  6101              cmp     #0, r1
  FFF24C9C  2029              beq.b   loc_FFF24CC5  ; XREF OUT: 0xFFF24CC5:loc_FFF24CC5
  FFF24C9E  B165              movu.b  4[r6], r5
  FFF24CA0  755532            cmp     #32h, r5 ; '2'
  FFF24CA3  2322              bltu.b  loc_FFF24CC5  ; XREF OUT: 0xFFF24CC5:loc_FFF24CC5
  FFF24CA5  FB42C78A0000      mov.l   #byte_8AC7, r4  ; XREF OUT: 0x00008AC7:byte_8AC7
  FFF24CAB  5845              movu.b  [r4], r5
  FFF24CAD  3C6400            mov.b   #0, 4[r6]
  FFF24CB0  6215              add     #1, r5
  FFF24CB2  C345              mov.b   r5, [r4]
  FFF24CB4  5B55              movu.b  r5, r5
  FFF24CB6  6135              cmp     #3, r5
  FFF24CB8  2B05              ble.b   loc_FFF24CBD  ; XREF OUT: 0xFFF24CBD:loc_FFF24CBD
  FFF24CBA  F84400            mov.b   #0, [r4]
loc_FFF24CBD:
  ; XREF IN: 0xFFF24CB8(Code_Near_Jump)
  FFF24CBD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24CC3  F054              bset    #4, [r5].b
loc_FFF24CC5:
  ; XREF IN: 0xFFF24C9C(Code_Near_Jump), 0xFFF24CA3(Code_Near_Jump)
  FFF24CC5  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF24CCB  594599            movu.b  99h[r4], r5
  FFF24CCE  6115              cmp     #1, r5
  FFF24CD0  2146              bne.b   loc_FFF24D16  ; XREF OUT: 0xFFF24D16:loc_FFF24D16
  FFF24CD2  FB4229DD0000      mov.l   #byte_DD29, r4  ; XREF OUT: 0x0000DD29:byte_DD29
  FFF24CD8  5845              movu.b  [r4], r5
  FFF24CDA  6115              cmp     #1, r5
  FFF24CDC  213A              bne.b   loc_FFF24D16  ; XREF OUT: 0xFFF24D16:loc_FFF24D16
  FFF24CDE  FB5227DD0000      mov.l   #byte_DD27, r5  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF24CE4  B05D              movu.b  1[r5], r5
  FFF24CE6  6105              cmp     #0, r5
  FFF24CE8  212E              bne.b   loc_FFF24D16  ; XREF OUT: 0xFFF24D16:loc_FFF24D16
  FFF24CEA  FB3242DA0000      mov.l   #byte_DA42, r3  ; XREF OUT: 0x0000DA42:byte_DA42
  FFF24CF0  5835              movu.b  [r3], r5
  FFF24CF2  6105              cmp     #0, r5
  FFF24CF4  2122              bne.b   loc_FFF24D16  ; XREF OUT: 0xFFF24D16:loc_FFF24D16
  FFF24CF6  FB4201AF0000      mov.l   #byte_AF01, r4  ; XREF OUT: 0x0000AF01:byte_AF01
  FFF24CFC  5845              movu.b  [r4], r5
  FFF24CFE  F834AF            mov.b   #-51h, [r3]
  FFF24D01  6215              add     #1, r5
  FFF24D03  C345              mov.b   r5, [r4]
  FFF24D05  5B55              movu.b  r5, r5
  FFF24D07  6135              cmp     #3, r5
  FFF24D09  2B05              ble.b   loc_FFF24D0E  ; XREF OUT: 0xFFF24D0E:loc_FFF24D0E
  FFF24D0B  F84400            mov.b   #0, [r4]
loc_FFF24D0E:
  ; XREF IN: 0xFFF24D09(Code_Near_Jump)
  FFF24D0E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24D14  F054              bset    #4, [r5].b
loc_FFF24D16:
  ; XREF IN: 0xFFF24CD0(Code_Near_Jump), 0xFFF24CDC(Code_Near_Jump), 0xFFF24CE8(Code_Near_Jump), 0xFFF24CF4(Code_Near_Jump)
  FFF24D16  395614            bsr.w   sub_FFF2616C  ; XREF OUT: 0xFFF2616C:sub_FFF2616C
  FFF24D19  6101              cmp     #0, r1
  FFF24D1B  11                beq.s   loc_FFF24D24  ; XREF OUT: 0xFFF24D24:loc_FFF24D24
  FFF24D1C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24D22  F054              bset    #4, [r5].b
loc_FFF24D24:
  ; XREF IN: 0xFFF24D1B(Code_Near_Jump)
  FFF24D24  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24D2A  B94D              movu.w  0Ah[r4], r5
  FFF24D2C  75558B            cmp     #-75h, r5
  FFF24D2F  15                beq.s   loc_FFF24D34  ; XREF OUT: 0xFFF24D34:loc_FFF24D34
  FFF24D30  75558C            cmp     #-74h, r5
  FFF24D33  1C                bne.s   loc_FFF24D37  ; XREF OUT: 0xFFF24D37:loc_FFF24D37
loc_FFF24D34:
  ; XREF IN: 0xFFF24D2F(Code_Near_Jump)
  FFF24D34  39633D            bsr.w   sub_FFF28A97  ; XREF OUT: 0xFFF28A97:sub_FFF28A97
loc_FFF24D37:
  ; XREF IN: 0xFFF24D33(Code_Near_Jump)
  FFF24D37  7EB6              pop     r6
  FFF24D39  04FA1B03          bra.a   sub_FFF56933  ; XREF OUT: 0xFFF56933:sub_FFF56933
