; ============================================================================
; Function: sub_FFF6760A
; Address:  0xFFF6760A - 0xFFF67752 (size=328 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E19 (sub_FFF64DFE) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF677BA (sub_FFF677BA) [Code_Near_Call]
;   -> 0xFFF67782 (sub_FFF67782) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Call]
;   -> 0xFFF36ED6 (sub_FFF36ED6) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF35924 (sub_FFF35924) [Code_Near_Call]
;   -> 0xFFF68590 (sub_FFF68590) [Code_Near_Call]
;   -> 0xFFF665E6 (sub_FFF665E6) [Code_Near_Call]
;   -> 0xFFF630F5 (sub_FFF630F5) [Code_Near_Call]
;   -> 0xFFF67535 (sub_FFF67535) [Code_Near_Call]
;   -> 0xFFF66E20 (sub_FFF66E20) [Code_Near_Call]
;   -> 0xFFF67380 (sub_FFF67380) [Code_Near_Call]
;   -> 0xFFF68590 (sub_FFF68590) [Code_Near_Jump]
; ============================================================================

sub_FFF6760A:
  ; XREF IN: 0xFFF64E19(Code_Near_Call)
  FFF6760A  6E68              pushm   r6-r8
  FFF6760C  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF67612  5845              movu.b  [r4], r5
  FFF67614  6145              cmp     #4, r5
  FFF67616  17                beq.s   loc_FFF6761D  ; XREF OUT: 0xFFF6761D:loc_FFF6761D
  FFF67617  6135              cmp     #3, r5
  FFF67619  14                beq.s   loc_FFF6761D  ; XREF OUT: 0xFFF6761D:loc_FFF6761D
  FFF6761A  6615              mov.l   #1, r5
  FFF6761C  0B                bra.s   loc_FFF6761F  ; XREF OUT: 0xFFF6761F:loc_FFF6761F
loc_FFF6761D:
  ; XREF IN: 0xFFF67616(Code_Near_Jump), 0xFFF67619(Code_Near_Jump)
  FFF6761D  6605              mov.l   #0, r5
loc_FFF6761F:
  ; XREF IN: 0xFFF6761C(Code_Near_Jump)
  FFF6761F  EF58              mov.l   r5, r8
  FFF67621  399901            bsr.w   sub_FFF677BA  ; XREF OUT: 0xFFF677BA:sub_FFF677BA
  FFF67624  EF17              mov.l   r1, r7
  FFF67626  395C01            bsr.w   sub_FFF67782  ; XREF OUT: 0xFFF67782:sub_FFF67782
  FFF67629  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF6762F  5845              movu.b  [r4], r5
  FFF67631  EF16              mov.l   r1, r6
  FFF67633  6105              cmp     #0, r5
  FFF67635  205B              beq.b   loc_FFF67690  ; XREF OUT: 0xFFF67690:loc_FFF67690
  FFF67637  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF6763D  5845              movu.b  [r4], r5
  FFF6763F  6155              cmp     #5, r5
  FFF67641  214F              bne.b   loc_FFF67690  ; XREF OUT: 0xFFF67690:loc_FFF67690
  FFF67643  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF67649  5845              movu.b  [r4], r5
  FFF6764B  6105              cmp     #0, r5
  FFF6764D  1D                bne.s   loc_FFF67652  ; XREF OUT: 0xFFF67652:loc_FFF67652
  FFF6764E  6147              cmp     #4, r7
  FFF67650  2340              bltu.b  loc_FFF67690  ; XREF OUT: 0xFFF67690:loc_FFF67690
loc_FFF67652:
  ; XREF IN: 0xFFF6764D(Code_Near_Jump)
  FFF67652  05D7BAFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF67656  6161              cmp     #6, r1
  FFF67658  2038              beq.b   loc_FFF67690  ; XREF OUT: 0xFFF67690:loc_FFF67690
  FFF6765A  FB32411C0100      mov.l   #byte_11C41, r3  ; XREF OUT: 0x00011C41:byte_11C41
  FFF67660  B03D              movu.b  1[r3], r5
  FFF67662  6105              cmp     #0, r5
  FFF67664  2138              bne.b   loc_FFF6769C  ; XREF OUT: 0xFFF6769C:loc_FFF6769C
  FFF67666  B0B5              movu.b  2[r3], r5
  FFF67668  6105              cmp     #0, r5
  FFF6766A  2132              bne.b   loc_FFF6769C  ; XREF OUT: 0xFFF6769C:loc_FFF6769C
  FFF6766C  6126              cmp     #2, r6
  FFF6766E  2215              bgeu.b  loc_FFF67683  ; XREF OUT: 0xFFF67683:loc_FFF67683
  FFF67670  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67676  5845              movu.b  [r4], r5
  FFF67678  6105              cmp     #0, r5
  FFF6767A  19                bne.s   loc_FFF67683  ; XREF OUT: 0xFFF67683:loc_FFF67683
  FFF6767B  F83501            mov.w   #1, [r3]
  FFF6767E  3C3205            mov.b   #5, 2[r3]
  FFF67681  2E1B              bra.b   loc_FFF6769C  ; XREF OUT: 0xFFF6769C:loc_FFF6769C
loc_FFF67683:
  ; XREF IN: 0xFFF6766E(Code_Near_Jump), 0xFFF6767A(Code_Near_Jump)
  FFF67683  6147              cmp     #4, r7
  FFF67685  2317              bltu.b  loc_FFF6769C  ; XREF OUT: 0xFFF6769C:loc_FFF6769C
  FFF67687  F8390201          mov.w   #102h, [r3]
  FFF6768B  3C3201            mov.b   #1, 2[r3]
  FFF6768E  2E0E              bra.b   loc_FFF6769C  ; XREF OUT: 0xFFF6769C:loc_FFF6769C
loc_FFF67690:
  ; XREF IN: 0xFFF67635(Code_Near_Jump), 0xFFF67641(Code_Near_Jump), 0xFFF67650(Code_Near_Jump), 0xFFF67658(Code_Near_Jump)
  FFF67690  6605              mov.l   #0, r5
  FFF67692  FB32411C0100      mov.l   #byte_11C41, r3  ; XREF OUT: 0x00011C41:byte_11C41
  FFF67698  803D              mov.b   r5, 1[r3]
  FFF6769A  80B5              mov.b   r5, 2[r3]
loc_FFF6769C:
  ; XREF IN: 0xFFF67664(Code_Near_Jump), 0xFFF6766A(Code_Near_Jump), 0xFFF67681(Code_Near_Jump), 0xFFF67685(Code_Near_Jump), 0xFFF6768E(Code_Near_Jump)
  FFF6769C  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF676A2  5845              movu.b  [r4], r5
  FFF676A4  6105              cmp     #0, r5
  FFF676A6  2060              beq.b   loc_FFF67706  ; XREF OUT: 0xFFF67706:loc_FFF67706
  FFF676A8  6606              mov.l   #0, r6
  FFF676AA  EF67              mov.l   r6, r7
  FFF676AC  6115              cmp     #1, r5
  FFF676AE  2014              beq.b   loc_FFF676C2  ; XREF OUT: 0xFFF676C2:loc_FFF676C2
  FFF676B0  6125              cmp     #2, r5
  FFF676B2  2016              beq.b   loc_FFF676C8  ; XREF OUT: 0xFFF676C8:loc_FFF676C8
  FFF676B4  6135              cmp     #3, r5
  FFF676B6  2017              beq.b   loc_FFF676CD  ; XREF OUT: 0xFFF676CD:loc_FFF676CD
  FFF676B8  6155              cmp     #5, r5
  FFF676BA  2018              beq.b   loc_FFF676D2  ; XREF OUT: 0xFFF676D2:loc_FFF676D2
  FFF676BC  6145              cmp     #4, r5
  FFF676BE  2019              beq.b   loc_FFF676D7  ; XREF OUT: 0xFFF676D7:loc_FFF676D7
  FFF676C0  2E1F              bra.b   loc_FFF676DF  ; XREF OUT: 0xFFF676DF:loc_FFF676DF
loc_FFF676C2:
  ; XREF IN: 0xFFF676AE(Code_Near_Jump)
  FFF676C2  6616              mov.l   #1, r6
  FFF676C4  6651              mov.l   #5, r1
  FFF676C6  2E15              bra.b   loc_FFF676DB  ; XREF OUT: 0xFFF676DB:loc_FFF676DB
loc_FFF676C8:
  ; XREF IN: 0xFFF676B2(Code_Near_Jump)
  FFF676C8  75473C            mov.l   #3Ch, r7 ; '<'
  FFF676CB  2E14              bra.b   loc_FFF676DF  ; XREF OUT: 0xFFF676DF:loc_FFF676DF
loc_FFF676CD:
  ; XREF IN: 0xFFF676B6(Code_Near_Jump)
  FFF676CD  75473D            mov.l   #3Dh, r7 ; '='
  FFF676D0  2E0F              bra.b   loc_FFF676DF  ; XREF OUT: 0xFFF676DF:loc_FFF676DF
loc_FFF676D2:
  ; XREF IN: 0xFFF676BA(Code_Near_Jump)
  FFF676D2  6616              mov.l   #1, r6
  FFF676D4  6691              mov.l   #9, r1
  FFF676D6  0D                bra.s   loc_FFF676DB  ; XREF OUT: 0xFFF676DB:loc_FFF676DB
loc_FFF676D7:
  ; XREF IN: 0xFFF676BE(Code_Near_Jump)
  FFF676D7  6616              mov.l   #1, r6
  FFF676D9  EF61              mov.l   r6, r1
loc_FFF676DB:
  ; XREF IN: 0xFFF676C6(Code_Near_Jump), 0xFFF676D6(Code_Near_Jump)
  FFF676DB  0561E2FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
loc_FFF676DF:
  ; XREF IN: 0xFFF676C0(Code_Near_Jump), 0xFFF676CB(Code_Near_Jump), 0xFFF676D0(Code_Near_Jump)
  FFF676DF  6106              cmp     #0, r6
  FFF676E1  2125              bne.b   loc_FFF67706  ; XREF OUT: 0xFFF67706:loc_FFF67706
  FFF676E3  05F3F7FC          bsr.a   sub_FFF36ED6  ; XREF OUT: 0xFFF36ED6:sub_FFF36ED6
  FFF676E7  6101              cmp     #0, r1
  FFF676E9  2126              bne.b   loc_FFF6770F  ; XREF OUT: 0xFFF6770F:loc_FFF6770F
  FFF676EB  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF676F1  F454              btst    #4, [r5].b
  FFF676F3  211C              bne.b   loc_FFF6770F  ; XREF OUT: 0xFFF6770F:loc_FFF6770F
  FFF676F5  6603              mov.l   #0, r3
  FFF676F7  EF32              mov.l   r3, r2
  FFF676F9  EF71              mov.l   r7, r1
  FFF676FB  05B398FA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF676FF  754110            mov.l   #10h, r1
  FFF67702  05CEE4F9          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF67706:
  ; XREF IN: 0xFFF676A6(Code_Near_Jump), 0xFFF676E1(Code_Near_Jump)
  FFF67706  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF6770C  F84400            mov.b   #0, [r4]
loc_FFF6770F:
  ; XREF IN: 0xFFF676E9(Code_Near_Jump), 0xFFF676F3(Code_Near_Jump)
  FFF6770F  0515E2FC          bsr.a   sub_FFF35924  ; XREF OUT: 0xFFF35924:sub_FFF35924
  FFF67713  397D0E            bsr.w   sub_FFF68590  ; XREF OUT: 0xFFF68590:sub_FFF68590
  FFF67716  EF81              mov.l   r8, r1
  FFF67718  39CEEE            bsr.w   sub_FFF665E6  ; XREF OUT: 0xFFF665E6:sub_FFF665E6
  FFF6771B  FB621F1C0100      mov.l   #byte_11C1F, r6  ; XREF OUT: 0x00011C1F:byte_11C1F
  FFF67721  5865              movu.b  [r6], r5
  FFF67723  6115              cmp     #1, r5
  FFF67725  2119              bne.b   loc_FFF6773E  ; XREF OUT: 0xFFF6773E:loc_FFF6773E
  FFF67727  0502BAFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6772B  6101              cmp     #0, r1
  FFF6772D  2A11              bgt.b   loc_FFF6773E  ; XREF OUT: 0xFFF6773E:loc_FFF6773E
  FFF6772F  B069              movu.b  1[r6], r1
  FFF67731  FB22211C0100      mov.l   #byte_11C21, r2  ; XREF OUT: 0x00011C21:byte_11C21
  FFF67737  05BEB9FF          bsr.a   sub_FFF630F5  ; XREF OUT: 0xFFF630F5:sub_FFF630F5
  FFF6773B  F86400            mov.b   #0, [r6]
loc_FFF6773E:
  ; XREF IN: 0xFFF67725(Code_Near_Jump), 0xFFF6772D(Code_Near_Jump)
  FFF6773E  EF81              mov.l   r8, r1
  FFF67740  39F5FD            bsr.w   sub_FFF67535  ; XREF OUT: 0xFFF67535:sub_FFF67535
  FFF67743  EF81              mov.l   r8, r1
  FFF67745  39DBF6            bsr.w   sub_FFF66E20  ; XREF OUT: 0xFFF66E20:sub_FFF66E20
  FFF67748  EF81              mov.l   r8, r1
  FFF6774A  3936FC            bsr.w   sub_FFF67380  ; XREF OUT: 0xFFF67380:sub_FFF67380
  FFF6774D  6F68              popm    r6-r8
  FFF6774F  38410E            bra.w   sub_FFF68590  ; XREF OUT: 0xFFF68590:sub_FFF68590
