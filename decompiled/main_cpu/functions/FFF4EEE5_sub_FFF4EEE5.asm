; ============================================================================
; Function: sub_FFF4EEE5
; Address:  0xFFF4EEE5 - 0xFFF4F197 (size=690 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF5A096 (sub_FFF5A085) [Code_Near_Call]
;   <- 0xFFF5A0AF (sub_FFF5A09C) [Code_Near_Call]
;   <- 0xFFF5A0C7 (sub_FFF5A0B5) [Code_Near_Call]
;   <- 0xFFF5A0E7 (sub_FFF5A0CF) [Code_Near_Call]
;   <- 0xFFF5A0FD (sub_FFF5A0ED) [Code_Near_Call]
;   <- 0xFFF5A115 (sub_FFF5A103) [Code_Near_Call]
;   <- 0xFFF5A12B (sub_FFF5A11B) [Code_Near_Call]
;   <- 0xFFF5A143 (sub_FFF5A131) [Code_Near_Call]
;   <- 0xFFF5A15B (sub_FFF5A149) [Code_Near_Call]
;   <- 0xFFF5A173 (sub_FFF5A161) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59D52 (sub_FFF59D52) [Code_Near_Call]
; ============================================================================

sub_FFF4EEE5:
  ; XREF IN: 0xFFF5A096(Code_Near_Call), 0xFFF5A0AF(Code_Near_Call), 0xFFF5A0C7(Code_Near_Call), 0xFFF5A0E7(Code_Near_Call), 0xFFF5A0FD(Code_Near_Call), 0xFFF5A115(Code_Near_Call), 0xFFF5A12B(Code_Near_Call), 0xFFF5A143(Code_Near_Call), ... (+2)
  FFF4EEE5  6E67              pushm   r6-r7
  FFF4EEE7  5815              movu.b  [r1], r5
  FFF4EEE9  EF17              mov.l   r1, r7
  FFF4EEEB  6105              cmp     #0, r5
  FFF4EEED  FCDB20            sceq.l  r2
  FFF4EEF0  B095              movu.b  2[r1], r5
  FFF4EEF2  B116              movu.b  4[r1], r6
  FFF4EEF4  B09C              movu.b  3[r1], r4
  FFF4EEF6  6105              cmp     #0, r5
  FFF4EEF8  3B0001            bne.w   loc_FFF4EFF8  ; XREF OUT: 0xFFF4EFF8:loc_FFF4EFF8
  FFF4EEFB  6104              cmp     #0, r4
  FFF4EEFD  2038              beq.b   loc_FFF4EF35  ; XREF OUT: 0xFFF4EF35:loc_FFF4EF35
  FFF4EEFF  6114              cmp     #1, r4
  FFF4EF01  2042              beq.b   loc_FFF4EF43  ; XREF OUT: 0xFFF4EF43:loc_FFF4EF43
  FFF4EF03  6124              cmp     #2, r4
  FFF4EF05  2059              beq.b   loc_FFF4EF5E  ; XREF OUT: 0xFFF4EF5E:loc_FFF4EF5E
  FFF4EF07  6134              cmp     #3, r4
  FFF4EF09  2063              beq.b   loc_FFF4EF6C  ; XREF OUT: 0xFFF4EF6C:loc_FFF4EF6C
  FFF4EF0B  6144              cmp     #4, r4
  FFF4EF0D  206D              beq.b   loc_FFF4EF7A  ; XREF OUT: 0xFFF4EF7A:loc_FFF4EF7A
  FFF4EF0F  6154              cmp     #5, r4
  FFF4EF11  2077              beq.b   loc_FFF4EF88  ; XREF OUT: 0xFFF4EF88:loc_FFF4EF88
  FFF4EF13  6164              cmp     #6, r4
  FFF4EF15  3A8100            beq.w   loc_FFF4EF96  ; XREF OUT: 0xFFF4EF96:loc_FFF4EF96
  FFF4EF18  6174              cmp     #7, r4
  FFF4EF1A  3A8A00            beq.w   loc_FFF4EFA4  ; XREF OUT: 0xFFF4EFA4:loc_FFF4EFA4
  FFF4EF1D  6194              cmp     #9, r4
  FFF4EF1F  3A9300            beq.w   loc_FFF4EFB2  ; XREF OUT: 0xFFF4EFB2:loc_FFF4EFB2
  FFF4EF22  61A4              cmp     #0Ah, r4
  FFF4EF24  3AAA00            beq.w   loc_FFF4EFCE  ; XREF OUT: 0xFFF4EFCE:loc_FFF4EFCE
  FFF4EF27  61B4              cmp     #0Bh, r4
  FFF4EF29  3AB300            beq.w   loc_FFF4EFDC  ; XREF OUT: 0xFFF4EFDC:loc_FFF4EFDC
  FFF4EF2C  7554FF            cmp     #-1, r4
  FFF4EF2F  3ABB00            beq.w   loc_FFF4EFEA  ; XREF OUT: 0xFFF4EFEA:loc_FFF4EFEA
  FFF4EF32  386002            bra.w   loc_FFF4F192  ; XREF OUT: 0xFFF4F192:loc_FFF4F192
loc_FFF4EF35:
  ; XREF IN: 0xFFF4EEFD(Code_Near_Jump)
  FFF4EF35  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF3B  FE625F            mov.l   [r2, r5], r15
  FFF4EF3E  6603              mov.l   #0, r3
  FFF4EF40  38FA00            bra.w   loc_FFF4F03A  ; XREF OUT: 0xFFF4F03A:loc_FFF4F03A
loc_FFF4EF43:
  ; XREF IN: 0xFFF4EF01(Code_Near_Jump)
  FFF4EF43  6603              mov.l   #0, r3
  FFF4EF45  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF4B  FE625F            mov.l   [r2, r5], r15
  FFF4EF4E  7335019B01        add     #19B01h, r3, r5
  FFF4EF53  7164FF            add     #-1, r6, r4
  FFF4EF56  A8F2              mov.l   8[r7], r2
  FFF4EF58  75142E            mul     #2Eh, r4 ; '.'
  FFF4EF5B  384201            bra.w   loc_FFF4F09D  ; XREF OUT: 0xFFF4F09D:loc_FFF4F09D
loc_FFF4EF5E:
  ; XREF IN: 0xFFF4EF05(Code_Near_Jump)
  FFF4EF5E  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF64  FE625F            mov.l   [r2, r5], r15
  FFF4EF67  6603              mov.l   #0, r3
  FFF4EF69  38F300            bra.w   loc_FFF4F05C  ; XREF OUT: 0xFFF4F05C:loc_FFF4F05C
loc_FFF4EF6C:
  ; XREF IN: 0xFFF4EF09(Code_Near_Jump)
  FFF4EF6C  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF72  FE625F            mov.l   [r2, r5], r15
  FFF4EF75  6603              mov.l   #0, r3
  FFF4EF77  38FF00            bra.w   loc_FFF4F076  ; XREF OUT: 0xFFF4F076:loc_FFF4F076
loc_FFF4EF7A:
  ; XREF IN: 0xFFF4EF0D(Code_Near_Jump)
  FFF4EF7A  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF80  FE625F            mov.l   [r2, r5], r15
  FFF4EF83  6603              mov.l   #0, r3
  FFF4EF85  380B01            bra.w   loc_FFF4F090  ; XREF OUT: 0xFFF4F090:loc_FFF4F090
loc_FFF4EF88:
  ; XREF IN: 0xFFF4EF11(Code_Near_Jump)
  FFF4EF88  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF8E  FE625F            mov.l   [r2, r5], r15
  FFF4EF91  6603              mov.l   #0, r3
  FFF4EF93  381F01            bra.w   loc_FFF4F0B2  ; XREF OUT: 0xFFF4F0B2:loc_FFF4F0B2
loc_FFF4EF96:
  ; XREF IN: 0xFFF4EF15(Code_Near_Jump)
  FFF4EF96  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EF9C  FE625F            mov.l   [r2, r5], r15
  FFF4EF9F  6603              mov.l   #0, r3
  FFF4EFA1  382B01            bra.w   loc_FFF4F0CC  ; XREF OUT: 0xFFF4F0CC:loc_FFF4F0CC
loc_FFF4EFA4:
  ; XREF IN: 0xFFF4EF1A(Code_Near_Jump)
  FFF4EFA4  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EFAA  FE625F            mov.l   [r2, r5], r15
  FFF4EFAD  6603              mov.l   #0, r3
  FFF4EFAF  383F01            bra.w   loc_FFF4F0EE  ; XREF OUT: 0xFFF4F0EE:loc_FFF4F0EE
loc_FFF4EFB2:
  ; XREF IN: 0xFFF4EF1F(Code_Near_Jump)
  FFF4EFB2  6604              mov.l   #0, r4
  FFF4EFB4  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EFBA  FE625F            mov.l   [r2, r5], r15
  FFF4EFBD  7345CE9A01        add     #19ACEh, r4, r5
  FFF4EFC2  FF2156            add     r5, r6, r1
  FFF4EFC5  4341              sub     r4, r1
  FFF4EFC7  A8F2              mov.l   8[r7], r2
  FFF4EFC9  6613              mov.l   #1, r3
  FFF4EFCB  38C501            bra.w   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4EFCE:
  ; XREF IN: 0xFFF4EF24(Code_Near_Jump)
  FFF4EFCE  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EFD4  FE625F            mov.l   [r2, r5], r15
  FFF4EFD7  6603              mov.l   #0, r3
  FFF4EFD9  385E01            bra.w   loc_FFF4F137  ; XREF OUT: 0xFFF4F137:loc_FFF4F137
loc_FFF4EFDC:
  ; XREF IN: 0xFFF4EF29(Code_Near_Jump)
  FFF4EFDC  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EFE2  FE625F            mov.l   [r2, r5], r15
  FFF4EFE5  6603              mov.l   #0, r3
  FFF4EFE7  387201            bra.w   loc_FFF4F159  ; XREF OUT: 0xFFF4F159:loc_FFF4F159
loc_FFF4EFEA:
  ; XREF IN: 0xFFF4EF2F(Code_Near_Jump)
  FFF4EFEA  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4EFF0  FE625F            mov.l   [r2, r5], r15
  FFF4EFF3  6603              mov.l   #0, r3
  FFF4EFF5  388601            bra.w   loc_FFF4F17B  ; XREF OUT: 0xFFF4F17B:loc_FFF4F17B
loc_FFF4EFF8:
  ; XREF IN: 0xFFF4EEF8(Code_Near_Jump)
  FFF4EFF8  6104              cmp     #0, r4
  FFF4EFFA  2035              beq.b   loc_FFF4F02F  ; XREF OUT: 0xFFF4F02F:loc_FFF4F02F
  FFF4EFFC  6124              cmp     #2, r4
  FFF4EFFE  2053              beq.b   loc_FFF4F051  ; XREF OUT: 0xFFF4F051:loc_FFF4F051
  FFF4F000  6134              cmp     #3, r4
  FFF4F002  2069              beq.b   loc_FFF4F06B  ; XREF OUT: 0xFFF4F06B:loc_FFF4F06B
  FFF4F004  6144              cmp     #4, r4
  FFF4F006  207F              beq.b   loc_FFF4F085  ; XREF OUT: 0xFFF4F085:loc_FFF4F085
  FFF4F008  6154              cmp     #5, r4
  FFF4F00A  3A9D00            beq.w   loc_FFF4F0A7  ; XREF OUT: 0xFFF4F0A7:loc_FFF4F0A7
  FFF4F00D  6164              cmp     #6, r4
  FFF4F00F  3AB200            beq.w   loc_FFF4F0C1  ; XREF OUT: 0xFFF4F0C1:loc_FFF4F0C1
  FFF4F012  6174              cmp     #7, r4
  FFF4F014  3ACF00            beq.w   loc_FFF4F0E3  ; XREF OUT: 0xFFF4F0E3:loc_FFF4F0E3
  FFF4F017  6194              cmp     #9, r4
  FFF4F019  3AEC00            beq.w   loc_FFF4F105  ; XREF OUT: 0xFFF4F105:loc_FFF4F105
  FFF4F01C  61A4              cmp     #0Ah, r4
  FFF4F01E  3A0E01            beq.w   loc_FFF4F12C  ; XREF OUT: 0xFFF4F12C:loc_FFF4F12C
  FFF4F021  61B4              cmp     #0Bh, r4
  FFF4F023  3A2B01            beq.w   loc_FFF4F14E  ; XREF OUT: 0xFFF4F14E:loc_FFF4F14E
  FFF4F026  7554FF            cmp     #-1, r4
  FFF4F029  3A4701            beq.w   loc_FFF4F170  ; XREF OUT: 0xFFF4F170:loc_FFF4F170
  FFF4F02C  386601            bra.w   loc_FFF4F192  ; XREF OUT: 0xFFF4F192:loc_FFF4F192
loc_FFF4F02F:
  ; XREF IN: 0xFFF4EFFA(Code_Near_Jump)
  FFF4F02F  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F035  FE625F            mov.l   [r2, r5], r15
  FFF4F038  6603              mov.l   #0, r3
loc_FFF4F03A:
  ; XREF IN: 0xFFF4EF40(Code_Near_Jump)
  FFF4F03A  7164FF            add     #-1, r6, r4
  FFF4F03D  75142E            mul     #2Eh, r4 ; '.'
  FFF4F040  7335019B01        add     #19B01h, r3, r5
  FFF4F045  FF2154            add     r5, r4, r1
  FFF4F048  4331              sub     r3, r1
  FFF4F04A  66C3              mov.l   #0Ch, r3
  FFF4F04C  A8F2              mov.l   8[r7], r2
  FFF4F04E  384201            bra.w   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4F051:
  ; XREF IN: 0xFFF4EFFE(Code_Near_Jump)
  FFF4F051  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F057  FE625F            mov.l   [r2, r5], r15
  FFF4F05A  6603              mov.l   #0, r3
loc_FFF4F05C:
  ; XREF IN: 0xFFF4EF69(Code_Near_Jump)
  FFF4F05C  7164FF            add     #-1, r6, r4
  FFF4F05F  75142E            mul     #2Eh, r4 ; '.'
  FFF4F062  A8F2              mov.l   8[r7], r2
  FFF4F064  73350D9B01        add     #19B0Dh, r3, r5
  FFF4F069  2E34              bra.b   loc_FFF4F09D  ; XREF OUT: 0xFFF4F09D:loc_FFF4F09D
loc_FFF4F06B:
  ; XREF IN: 0xFFF4F002(Code_Near_Jump)
  FFF4F06B  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F071  FE625F            mov.l   [r2, r5], r15
  FFF4F074  6603              mov.l   #0, r3
loc_FFF4F076:
  ; XREF IN: 0xFFF4EF77(Code_Near_Jump)
  FFF4F076  7164FF            add     #-1, r6, r4
  FFF4F079  75142E            mul     #2Eh, r4 ; '.'
  FFF4F07C  A8F2              mov.l   8[r7], r2
  FFF4F07E  7335159B01        add     #19B15h, r3, r5
  FFF4F083  2E1A              bra.b   loc_FFF4F09D  ; XREF OUT: 0xFFF4F09D:loc_FFF4F09D
loc_FFF4F085:
  ; XREF IN: 0xFFF4F006(Code_Near_Jump)
  FFF4F085  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F08B  FE625F            mov.l   [r2, r5], r15
  FFF4F08E  6603              mov.l   #0, r3
loc_FFF4F090:
  ; XREF IN: 0xFFF4EF85(Code_Near_Jump)
  FFF4F090  7164FF            add     #-1, r6, r4
  FFF4F093  75142E            mul     #2Eh, r4 ; '.'
  FFF4F096  A8F2              mov.l   8[r7], r2
  FFF4F098  73351D9B01        add     #19B1Dh, r3, r5
loc_FFF4F09D:
  ; XREF IN: 0xFFF4EF5B(Code_Near_Jump), 0xFFF4F069(Code_Near_Jump), 0xFFF4F083(Code_Near_Jump)
  FFF4F09D  FF2154            add     r5, r4, r1
  FFF4F0A0  4331              sub     r3, r1
  FFF4F0A2  6683              mov.l   #8, r3
  FFF4F0A4  38EC00            bra.w   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4F0A7:
  ; XREF IN: 0xFFF4F00A(Code_Near_Jump)
  FFF4F0A7  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F0AD  FE625F            mov.l   [r2, r5], r15
  FFF4F0B0  6603              mov.l   #0, r3
loc_FFF4F0B2:
  ; XREF IN: 0xFFF4EF93(Code_Near_Jump)
  FFF4F0B2  7164FF            add     #-1, r6, r4
  FFF4F0B5  75142E            mul     #2Eh, r4 ; '.'
  FFF4F0B8  A8F2              mov.l   8[r7], r2
  FFF4F0BA  7335299B01        add     #19B29h, r3, r5
  FFF4F0BF  2E3C              bra.b   loc_FFF4F0FB  ; XREF OUT: 0xFFF4F0FB:loc_FFF4F0FB
loc_FFF4F0C1:
  ; XREF IN: 0xFFF4F00F(Code_Near_Jump)
  FFF4F0C1  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F0C7  FE625F            mov.l   [r2, r5], r15
  FFF4F0CA  6603              mov.l   #0, r3
loc_FFF4F0CC:
  ; XREF IN: 0xFFF4EFA1(Code_Near_Jump)
  FFF4F0CC  7164FF            add     #-1, r6, r4
  FFF4F0CF  75142E            mul     #2Eh, r4 ; '.'
  FFF4F0D2  7335259B01        add     #19B25h, r3, r5
  FFF4F0D7  FF2154            add     r5, r4, r1
  FFF4F0DA  4331              sub     r3, r1
  FFF4F0DC  6643              mov.l   #4, r3
  FFF4F0DE  A8F2              mov.l   8[r7], r2
  FFF4F0E0  38B000            bra.w   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4F0E3:
  ; XREF IN: 0xFFF4F014(Code_Near_Jump)
  FFF4F0E3  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F0E9  FE625F            mov.l   [r2, r5], r15
  FFF4F0EC  6603              mov.l   #0, r3
loc_FFF4F0EE:
  ; XREF IN: 0xFFF4EFAF(Code_Near_Jump)
  FFF4F0EE  7164FF            add     #-1, r6, r4
  FFF4F0F1  75142E            mul     #2Eh, r4 ; '.'
  FFF4F0F4  A8F2              mov.l   8[r7], r2
  FFF4F0F6  73352C9B01        add     #19B2Ch, r3, r5
loc_FFF4F0FB:
  ; XREF IN: 0xFFF4F0BF(Code_Near_Jump)
  FFF4F0FB  FF2154            add     r5, r4, r1
  FFF4F0FE  4331              sub     r3, r1
  FFF4F100  6633              mov.l   #3, r3
  FFF4F102  388E00            bra.w   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4F105:
  ; XREF IN: 0xFFF4F019(Code_Near_Jump)
  FFF4F105  6604              mov.l   #0, r4
  FFF4F107  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F10D  FE625F            mov.l   [r2, r5], r15
  FFF4F110  7345CE9A01        add     #19ACEh, r4, r5
  FFF4F115  A8F2              mov.l   8[r7], r2
  FFF4F117  FF2156            add     r5, r6, r1
  FFF4F11A  4341              sub     r4, r1
  FFF4F11C  6613              mov.l   #1, r3
  FFF4F11E  7F1F              jsr     r15
  FFF4F120  A8F5              mov.l   8[r7], r5
  FFF4F122  EF62              mov.l   r6, r2
  FFF4F124  5851              movu.b  [r5], r1
  FFF4F126  052CAC00          bsr.a   sub_FFF59D52  ; XREF OUT: 0xFFF59D52:sub_FFF59D52
  FFF4F12A  2E68              bra.b   loc_FFF4F192  ; XREF OUT: 0xFFF4F192:loc_FFF4F192
loc_FFF4F12C:
  ; XREF IN: 0xFFF4F01E(Code_Near_Jump)
  FFF4F12C  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F132  FE625F            mov.l   [r2, r5], r15
  FFF4F135  6603              mov.l   #0, r3
loc_FFF4F137:
  ; XREF IN: 0xFFF4EFD9(Code_Near_Jump)
  FFF4F137  7164FF            add     #-1, r6, r4
  FFF4F13A  751414            mul     #14h, r4
  FFF4F13D  7335FDA301        add     #1A3FDh, r3, r5
  FFF4F142  FF2154            add     r5, r4, r1
  FFF4F145  4331              sub     r3, r1
  FFF4F147  754314            mov.l   #14h, r3
  FFF4F14A  A8F2              mov.l   8[r7], r2
  FFF4F14C  2E44              bra.b   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4F14E:
  ; XREF IN: 0xFFF4F023(Code_Near_Jump)
  FFF4F14E  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F154  FE625F            mov.l   [r2, r5], r15
  FFF4F157  6603              mov.l   #0, r3
loc_FFF4F159:
  ; XREF IN: 0xFFF4EFE7(Code_Near_Jump)
  FFF4F159  7164FF            add     #-1, r6, r4
  FFF4F15C  751442            mul     #42h, r4 ; 'B'
  FFF4F15F  7335E5A701        add     #1A7E5h, r3, r5
  FFF4F164  FF2154            add     r5, r4, r1
  FFF4F167  4331              sub     r3, r1
  FFF4F169  754342            mov.l   #42h, r3 ; 'B'
  FFF4F16C  A8F2              mov.l   8[r7], r2
  FFF4F16E  2E22              bra.b   loc_FFF4F190  ; XREF OUT: 0xFFF4F190:loc_FFF4F190
loc_FFF4F170:
  ; XREF IN: 0xFFF4F029(Code_Near_Jump)
  FFF4F170  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F176  FE625F            mov.l   [r2, r5], r15
  FFF4F179  6603              mov.l   #0, r3
loc_FFF4F17B:
  ; XREF IN: 0xFFF4EFF5(Code_Near_Jump)
  FFF4F17B  7164FF            add     #-1, r6, r4
  FFF4F17E  75142E            mul     #2Eh, r4 ; '.'
  FFF4F181  7335019B01        add     #19B01h, r3, r5
  FFF4F186  FF2154            add     r5, r4, r1
  FFF4F189  4331              sub     r3, r1
  FFF4F18B  75432E            mov.l   #2Eh, r3 ; '.'
  FFF4F18E  A8F2              mov.l   8[r7], r2
loc_FFF4F190:
  ; XREF IN: 0xFFF4EFCB(Code_Near_Jump), 0xFFF4F04E(Code_Near_Jump), 0xFFF4F0A4(Code_Near_Jump), 0xFFF4F0E0(Code_Near_Jump), 0xFFF4F102(Code_Near_Jump), 0xFFF4F14C(Code_Near_Jump), 0xFFF4F16E(Code_Near_Jump)
  FFF4F190  7F1F              jsr     r15
loc_FFF4F192:
  ; XREF IN: 0xFFF4EF32(Code_Near_Jump), 0xFFF4F02C(Code_Near_Jump), 0xFFF4F12A(Code_Near_Jump)
  FFF4F192  B079              movu.b  1[r7], r1
  FFF4F194  3F6702            rtsd    #8, r6-r7
