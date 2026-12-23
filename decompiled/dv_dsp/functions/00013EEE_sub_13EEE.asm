; ============================================================================
; Function: sub_13EEE
; Address:  0x00013EEE - 0x0001406C (size=382 bytes, chunks=1)
; Callers (2):
;   <- 0x000156F9 (sub_156C5) [Code_Near_Call]
;   <- 0x00015B05 (sub_15A70) [Code_Near_Call]
; Callees (9):
;   -> 0x00016DBA (sub_16DBA) [Code_Near_Call]
;   -> 0x0001665C (sub_1665C) [Code_Near_Call]
;   -> 0x00016D9E (sub_16D9E) [Code_Near_Call]
;   -> 0x00016CF5 (sub_16CF5) [Code_Near_Call]
;   -> 0x00013D96 (sub_13D96) [Code_Near_Call]
;   -> 0x00013DE1 (sub_13DE1) [Code_Near_Call]
;   -> 0x00016CD0 (sub_16CD0) [Code_Near_Call]
;   -> 0x00013E46 (sub_13E46) [Code_Near_Call]
;   -> 0x00016D19 (sub_16D19) [Code_Near_Call]
; ============================================================================

sub_13EEE:
  ; XREF IN: 0x000156F9(Code_Near_Call), 0x00015B05(Code_Near_Call)
  00013EEE  5066              psh     T2
  00013EF0  5076              psh     T3
  00013EF2  50D5              pshboth XAR5
  00013EF4  50E5              pshboth XAR6
  00013EF6  50F5              pshboth XAR7
  00013EF8  4EEC              aadd    #-14h, SP
  00013EFA  EB2485            mov     XAR0, dbl(AR2)  ; XREF OUT: 0x00000024:MMR_AR2
  00013EFD  A531002D02        mov     *(#word_5A04), T1  ; XREF OUT: 0x00005A04:word_5A04
  00013F02  A931002D07        mov     *(#word_5A0E), AR1  ; XREF OUT: 0x00005A0E:word_5A0E
  00013F07  C918              mov     AR1, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00013F09  DC3160002D01      btst    #6, *(#word_5A02), TC1  ; XREF OUT: 0x00005A02:word_5A02
  00013F0F  3C07              mov     #0, T3
  00013F11  3C87              mov     #8, T3
  00013F13  9EE4              xccpart TC1
  00013F15  EC31FE001924      amar    *(#word_3248), XAR7  ; XREF OUT: 0x00003248:word_3248
  00013F1B  A0ED13DD          mov     *AR7(#13DDh), AC0
  00013F1F  76FFF890          bfxtr   #0FFF8h, AC0, AR1
  00013F23  180499            and     #4, AR1, AR1
  00013F26  2A97              or      AR1, T3
  00013F28  A931004A21        mov     *(#word_9442), AR1  ; XREF OUT: 0x00009442:word_9442
  00013F2D  6409              bcc     loc_13F37, AR1 == #0  ; XREF OUT: 0x00013F37:loc_13F37
  00013F2F  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00013F34  04092A            bcc     loc_13F61, AR1 == #0  ; XREF OUT: 0x00013F61:loc_13F61
loc_13F37:
  ; XREF IN: 0x00013F2D(Code_Near_Jump)
  00013F37  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00013F3C  041922            bcc     loc_13F61, AR1 != #0  ; XREF OUT: 0x00013F61:loc_13F61
  00013F3F  ECE1BE            amar    *AR7, XAR3
  00013F42  ECE1EE            amar    *AR7, XAR6
  00013F45  B46F0BEC          amar    *+AR3(#0BECh)
  00013F49  B4CF1439          amar    *+AR6(#1439h)
  00013F4D  EB20B5            mov     XAR3, dbl(AR0)  ; XREF OUT: 0x00000020:MMR_AR0
  00013F50  ECC19E            amar    *AR6, XAR1
  00013F53  3D04              || mov #0, T0
  00013F55  ECC18E            amar    *AR6, XAR0
  00013F58  237A              || mov T3, AR2
  00013F5A  6C016DBA          call    sub_16DBA  ; XREF OUT: 0x00016DBA:sub_16DBA
  00013F5E  060058            b       loc_13FB9  ; XREF OUT: 0x00013FB9:loc_13FB9
loc_13F61:
  ; XREF IN: 0x00013F34(Code_Near_Jump), 0x00013F3C(Code_Near_Jump)
  00013F61  ECE1EE            amar    *AR7, XAR6
  00013F64  EC31BE0050DE      amar    *(#word_A1BC), XAR3  ; XREF OUT: 0x0000A1BC:word_A1BC
  00013F6A  B4CF1439          amar    *+AR6(#1439h)
  00013F6E  ECC1AE            amar    *AR6, XAR2
  00013F71  4D47              || rpt #47h
  00013F73  806514            mov     *AR3+, *AR2+
  00013F76  ECE1BE            amar    *AR7, XAR3
  00013F79  ECC18E            amar    *AR6, XAR0
  00013F7C  ECC19E            amar    *AR6, XAR1
  00013F7F  3D04              || mov #0, T0
  00013F81  B46F0BEC          amar    *+AR3(#0BECh)
  00013F85  EB20B5            mov     XAR3, dbl(AR0)  ; XREF OUT: 0x00000020:MMR_AR0
  00013F88  237A              || mov T3, AR2
  00013F8A  6C016DBA          call    sub_16DBA  ; XREF OUT: 0x00016DBA:sub_16DBA
  00013F8E  ECE1DE            amar    *AR7, XAR5
  00013F91  B4AF1439          amar    *+AR5(#1439h)
  00013F95  ECE1BE            amar    *AR7, XAR3
  00013F98  B46F14C9          amar    *+AR3(#14C9h)
  00013F9C  EB1CB5            mov     XAR3, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  00013F9F  3C06              mov     #0, T2
loc_13FA1:
  ; XREF IN: 0x00013FB6(Code_Near_Jump)
  00013FA1  ED1C8F            mov     dbl(T3), XAR0  ; XREF OUT: 0x0000001C:word_1C
  00013FA4  2264              mov     T2, T0
  00013FA6  6C01665C          call    sub_1665C  ; XREF OUT: 0x0001665C:sub_1665C
  00013FAA  C4A3              mov     T0, *AR5+
  00013FAC  76003098          mov     #30h, AR1
  00013FB0  4016              add     #1, T2
  00013FB2  126490            cmp     T2 < AR1, TC1
  00013FB5  21                || nop
  00013FB6  0464E8            bcc     loc_13FA1, TC1  ; XREF OUT: 0x00013FA1:loc_13FA1
loc_13FB9:
  ; XREF IN: 0x00013F5E(Code_Near_Jump)
  00013FB9  9048              mov     XSP, XAR0
  00013FBB  ED209F            mov     dbl(AR0), XAR1  ; XREF OUT: 0x00000020:MMR_AR0
  00013FBE  6C016D9E          call    sub_16D9E  ; XREF OUT: 0x00016D9E:sub_16D9E
  00013FC2  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00013FC4  3D4A              || mov #4, AR2
  00013FC6  1294A0            cmp     AR1 < AR2, TC1
  00013FC9  21                || nop
  00013FCA  046414            bcc     loc_13FE1, TC1  ; XREF OUT: 0x00013FE1:loc_13FE1
  00013FCD  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  00013FCF  7606A6A8          mov     #6A6h, AR2
  00013FD3  D60499            add     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00013FD6  1294A0            cmp     AR1 < AR2, TC1
  00013FD9  21                || nop
  00013FDA  E61001            mov     #1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00013FDD  9E74              || xcc !TC1
  00013FDF  61F4              bcc     loc_13FE4, !TC1  ; XREF OUT: 0x00013FE4:loc_13FE4
loc_13FE1:
  ; XREF IN: 0x00013FCA(Code_Near_Jump)
  00013FE1  E61000            mov     #0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
loc_13FE4:
  ; XREF IN: 0x00013FDF(Code_Near_Jump)
  00013FE4  9049              mov     XSP, XAR1
  00013FE6  ECE1DE            amar    *AR7, XAR5
  00013FE9  B4AF0BF6          amar    *+AR5(#0BF6h)
  00013FED  ECA18E            amar    *AR5, XAR0
  00013FF0  6C016CF5          call    sub_16CF5  ; XREF OUT: 0x00016CF5:sub_16CF5
  00013FF4  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  00013FF9  6689              bcc     loc_14008, AR1 == #0  ; XREF OUT: 0x00014008:loc_14008
  00013FFB  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00014000  6319              bcc     loc_14008, AR1 != #0  ; XREF OUT: 0x00014008:loc_14008
  00014002  ED248F            mov     dbl(AR2), XAR0  ; XREF OUT: 0x00000024:MMR_AR2
  00014005  08FD8E            call    sub_13D96  ; XREF OUT: 0x00013D96:sub_13D96
loc_14008:
  ; XREF IN: 0x00013FF9(Code_Near_Jump), 0x00014000(Code_Near_Jump)
  00014008  A404              mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0001400A  08FDD4            call    sub_13DE1  ; XREF OUT: 0x00013DE1:sub_13DE1
  0001400D  B4EF13E5          amar    *+AR7(#13E5h)
  00014011  ECA1CE            amar    *AR5, XAR4
  00014014  ECC19E            amar    *AR6, XAR1
  00014017  3D05              || mov #0, T1
  00014019  ECE18E            amar    *AR7, XAR0
  0001401C  237A              || mov T3, AR2
  0001401E  A418              mov     AC1H, T0  ; XREF OUT: 0x00000018:MMR_AC1H
  00014020  3D0B              || mov #0, AR3
  00014022  6C016CD0          call    sub_16CD0  ; XREF OUT: 0x00016CD0:sub_16CD0
  00014026  2246              mov     T0, T2
  00014028  A418              mov     AC1H, T0  ; XREF OUT: 0x00000018:MMR_AC1H
  0001402A  08FE19            call    sub_13E46  ; XREF OUT: 0x00013E46:sub_13E46
  0001402D  ECC19E            amar    *AR6, XAR1
  00014030  3D05              || mov #0, T1
  00014032  ECA1CE            amar    *AR5, XAR4
  00014035  237A              || mov T3, AR2
  00014037  ECE18E            amar    *AR7, XAR0
  0001403A  3D1B              || mov #1, AR3
  0001403C  6C016CD0          call    sub_16CD0  ; XREF OUT: 0x00016CD0:sub_16CD0
  00014040  A418              mov     AC1H, T0  ; XREF OUT: 0x00000018:MMR_AC1H
  00014042  08FE01            call    sub_13E46  ; XREF OUT: 0x00013E46:sub_13E46
  00014045  EC0A68            btst    @5, T2, TC1
  00014048  046413            bcc     loc_1405E, TC1  ; XREF OUT: 0x0001405E:loc_1405E
  0001404B  7D800096          and     #8000h, T2, AR1
  0001404F  6689              bcc     loc_1405E, AR1 == #0  ; XREF OUT: 0x0001405E:loc_1405E
  00014051  9048              mov     XSP, XAR0
  00014053  ECA19E            amar    *AR5, XAR1
  00014056  B40F000A          amar    *+AR0(#0Ah)
  0001405A  6C016D19          call    sub_16D19  ; XREF OUT: 0x00016D19:sub_16D19
loc_1405E:
  ; XREF IN: 0x00014048(Code_Near_Jump), 0x0001404F(Code_Near_Jump)
  0001405E  4E14              aadd    #14h, SP
  00014060  50F4              popboth XAR7
  00014062  50E4              popboth XAR6
  00014064  50D4              popboth XAR5
  00014066  5072              pop     T3
  00014068  5062              pop     T2
  0001406A  4804              ret
