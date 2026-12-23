; ============================================================================
; Function: sub_FFF70000
; Address:  0xFFF70000 - 0xFFF701FA (size=506 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E2D (sub_FFF64DFE) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF6FF7F (sub_FFF6FF7F) [Code_Near_Call]
;   -> 0xFFF6FD88 (sub_FFF6FD88) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Call]
;   -> 0xFFF6FDDD (sub_FFF6FDDD) [Code_Near_Call]
;   -> 0xFFF6CC97 (sub_FFF6CC97) [Code_Near_Call]
;   -> 0xFFF6FDBC (sub_FFF6FDBC) [Code_Near_Call]
; ============================================================================

sub_FFF70000:
  ; XREF IN: 0xFFF64E2D(Code_Near_Call)
  FFF70000  7100CC            add     #-34h, sp, sp
  FFF70003  FBF2241A0100      mov.l   #byte_11A24, r15  ; XREF OUT: 0x00011A24:byte_11A24
  FFF70009  58F4              movu.b  [r15], r4
  FFF7000B  6144              cmp     #4, r4
  FFF7000D  16                beq.s   loc_FFF70013  ; XREF OUT: 0xFFF70013:loc_FFF70013
  FFF7000E  6605              mov.l   #0, r5
  FFF70010  6134              cmp     #3, r4
  FFF70012  1B                bne.s   loc_FFF70015  ; XREF OUT: 0xFFF70015:loc_FFF70015
loc_FFF70013:
  ; XREF IN: 0xFFF7000D(Code_Near_Jump)
  FFF70013  6615              mov.l   #1, r5
loc_FFF70015:
  ; XREF IN: 0xFFF70012(Code_Near_Jump)
  FFF70015  8105              mov.b   r5, 34h+var_30[sp]
  FFF70017  3968FF            bsr.w   sub_FFF6FF7F  ; XREF OUT: 0xFFF6FF7F:sub_FFF6FF7F
  FFF7001A  EF01              mov.l   sp, r1
  FFF7001C  056CFDFF          bsr.a   sub_FFF6FD88  ; XREF OUT: 0xFFF6FD88:sub_FFF6FD88
  FFF70020  8201              mov.b   r1, 34h+var_2C[sp]
  FFF70022  6101              cmp     #0, r1
  FFF70024  11                beq.s   loc_FFF7002D  ; XREF OUT: 0xFFF7002D:loc_FFF7002D
  FFF70025  7501FF            cmp     #-1, r1
  FFF70028  2018              beq.b   loc_FFF70040  ; XREF OUT: 0xFFF70040:loc_FFF70040
  FFF7002A  389B00            bra.w   loc_FFF700C5  ; XREF OUT: 0xFFF700C5:loc_FFF700C5
loc_FFF7002D:
  ; XREF IN: 0xFFF70024(Code_Near_Jump)
  FFF7002D  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF70033  5825              movu.b  [r2], r5
  FFF70035  6135              cmp     #3, r5
  FFF70037  3B8E00            bne.w   loc_FFF700C5  ; XREF OUT: 0xFFF700C5:loc_FFF700C5
  FFF7003A  F82400            mov.b   #0, [r2]
  FFF7003D  388800            bra.w   loc_FFF700C5  ; XREF OUT: 0xFFF700C5:loc_FFF700C5
loc_FFF70040:
  ; XREF IN: 0xFFF70028(Code_Near_Jump)
  FFF70040  FBF2241A0100      mov.l   #byte_11A24, r15  ; XREF OUT: 0x00011A24:byte_11A24
  FFF70046  58F5              movu.b  [r15], r5
  FFF70048  3C0C00            mov.b   #0, 34h+var_28[sp]
  FFF7004B  6135              cmp     #3, r5
  FFF7004D  200D              beq.b   loc_FFF7005A  ; XREF OUT: 0xFFF7005A:loc_FFF7005A
  FFF7004F  6145              cmp     #4, r5
  FFF70051  11                beq.s   loc_FFF7005A  ; XREF OUT: 0xFFF7005A:loc_FFF7005A
  FFF70052  66D1              mov.l   #0Dh, r1
  FFF70054  05E858FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF70058  2E5B              bra.b   loc_FFF700B3  ; XREF OUT: 0xFFF700B3:loc_FFF700B3
loc_FFF7005A:
  ; XREF IN: 0xFFF7004D(Code_Near_Jump), 0xFFF70051(Code_Near_Jump)
  FFF7005A  5805              movu.b  34h+var_34[sp], r5
  FFF7005C  6115              cmp     #1, r5
  FFF7005E  2010              beq.b   loc_FFF7006E  ; XREF OUT: 0xFFF7006E:loc_FFF7006E
  FFF70060  6125              cmp     #2, r5
  FFF70062  2022              beq.b   loc_FFF70084  ; XREF OUT: 0xFFF70084:loc_FFF70084
  FFF70064  6135              cmp     #3, r5
  FFF70066  2036              beq.b   loc_FFF7009C  ; XREF OUT: 0xFFF7009C:loc_FFF7009C
  FFF70068  6145              cmp     #4, r5
  FFF7006A  2035              beq.b   loc_FFF7009F  ; XREF OUT: 0xFFF7009F:loc_FFF7009F
  FFF7006C  2E44              bra.b   loc_FFF700B0  ; XREF OUT: 0xFFF700B0:loc_FFF700B0
loc_FFF7006E:
  ; XREF IN: 0xFFF7005E(Code_Near_Jump)
  FFF7006E  66D1              mov.l   #0Dh, r1
  FFF70070  05CC58FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF70074  FB32271A0100      mov.l   #byte_11A27, r3  ; XREF OUT: 0x00011A27:byte_11A27
  FFF7007A  5834              movu.b  [r3], r4
  FFF7007C  5805              movu.b  34h+var_34[sp], r5
  FFF7007E  6104              cmp     #0, r4
  FFF70080  2127              bne.b   loc_FFF700A7  ; XREF OUT: 0xFFF700A7:loc_FFF700A7
  FFF70082  2E2E              bra.b   loc_FFF700B0  ; XREF OUT: 0xFFF700B0:loc_FFF700B0
loc_FFF70084:
  ; XREF IN: 0xFFF70062(Code_Near_Jump)
  FFF70084  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF7008A  5824              movu.b  [r2], r4
  FFF7008C  6104              cmp     #0, r4
  FFF7008E  19                bne.s   loc_FFF70097  ; XREF OUT: 0xFFF70097:loc_FFF70097
  FFF7008F  66E1              mov.l   #0Eh, r1
  FFF70091  05AB58FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF70095  5805              movu.b  34h+var_34[sp], r5
loc_FFF70097:
  ; XREF IN: 0xFFF7008E(Code_Near_Jump)
  FFF70097  3C0C01            mov.b   #1, 34h+var_28[sp]
  FFF7009A  2E16              bra.b   loc_FFF700B0  ; XREF OUT: 0xFFF700B0:loc_FFF700B0
loc_FFF7009C:
  ; XREF IN: 0xFFF70066(Code_Near_Jump)
  FFF7009C  66D1              mov.l   #0Dh, r1
  FFF7009E  0B                bra.s   loc_FFF700A1  ; XREF OUT: 0xFFF700A1:loc_FFF700A1
loc_FFF7009F:
  ; XREF IN: 0xFFF7006A(Code_Near_Jump)
  FFF7009F  66F1              mov.l   #0Fh, r1
loc_FFF700A1:
  ; XREF IN: 0xFFF7009E(Code_Near_Jump)
  FFF700A1  059B58FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF700A5  5805              movu.b  34h+var_34[sp], r5
loc_FFF700A7:
  ; XREF IN: 0xFFF70080(Code_Near_Jump)
  FFF700A7  FB329D2B0100      mov.l   #byte_12B9D, r3  ; XREF OUT: 0x00012B9D:byte_12B9D
  FFF700AD  F83401            mov.b   #1, [r3]
loc_FFF700B0:
  ; XREF IN: 0xFFF7006C(Code_Near_Jump), 0xFFF70082(Code_Near_Jump), 0xFFF7009A(Code_Near_Jump)
  FFF700B0  6125              cmp     #2, r5
  FFF700B2  12                beq.s   loc_FFF700BC  ; XREF OUT: 0xFFF700BC:loc_FFF700BC
loc_FFF700B3:
  ; XREF IN: 0xFFF70058(Code_Near_Jump)
  FFF700B3  FBF2A32B0100      mov.l   #byte_12BA3, r15  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF700B9  F8F401            mov.b   #1, [r15]
loc_FFF700BC:
  ; XREF IN: 0xFFF700B2(Code_Near_Jump)
  FFF700BC  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF700C2  C1020C            mov.b   34h+var_28[sp], [r2]
loc_FFF700C5:
  ; XREF IN: 0xFFF7002A(Code_Near_Jump), 0xFFF70037(Code_Near_Jump), 0xFFF7003D(Code_Near_Jump)
  FFF700C5  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF700CB  5A537D01          movu.b  17Dh[r5], r3
  FFF700CF  FB22A12B0100      mov.l   #byte_12BA1, r2  ; XREF OUT: 0x00012BA1:byte_12BA1
  FFF700D5  4423              cmp     [r2], r3
  FFF700D7  2010              beq.b   loc_FFF700E7  ; XREF OUT: 0xFFF700E7:loc_FFF700E7
  FFF700D9  6103              cmp     #0, r3
  FFF700DB  1A                bne.s   loc_FFF700E5  ; XREF OUT: 0xFFF700E5:loc_FFF700E5
  FFF700DC  FBF2A32B0100      mov.l   #byte_12BA3, r15  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF700E2  F8F401            mov.b   #1, [r15]
loc_FFF700E5:
  ; XREF IN: 0xFFF700DB(Code_Near_Jump)
  FFF700E5  C323              mov.b   r3, [r2]
loc_FFF700E7:
  ; XREF IN: 0xFFF700D7(Code_Near_Jump)
  FFF700E7  B102              movu.b  34h+var_30[sp], r2
  FFF700E9  FB32A22B0100      mov.l   #byte_12BA2, r3  ; XREF OUT: 0x00012BA2:byte_12BA2
  FFF700EF  4432              cmp     [r3], r2
  FFF700F1  2010              beq.b   loc_FFF70101  ; XREF OUT: 0xFFF70101:loc_FFF70101
  FFF700F3  6102              cmp     #0, r2
  FFF700F5  1A                bne.s   loc_FFF700FF  ; XREF OUT: 0xFFF700FF:loc_FFF700FF
  FFF700F6  FBF2A32B0100      mov.l   #byte_12BA3, r15  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF700FC  F8F401            mov.b   #1, [r15]
loc_FFF700FF:
  ; XREF IN: 0xFFF700F5(Code_Near_Jump)
  FFF700FF  C332              mov.b   r2, [r3]
loc_FFF70101:
  ; XREF IN: 0xFFF700F1(Code_Near_Jump)
  FFF70101  FBF2A32B0100      mov.l   #byte_12BA3, r15  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF70107  58F5              movu.b  [r15], r5
  FFF70109  6105              cmp     #0, r5
  FFF7010B  2043              beq.b   loc_FFF7014E  ; XREF OUT: 0xFFF7014E:loc_FFF7014E
  FFF7010D  7FB8              clrpsw  i
loc_FFF7010F:
  ; XREF IN: 0xFFF70114(Code_Near_Jump)
  FFF7010F  FD6A05            mvfc    psw, r5
  FFF70112  7D05              btst    #10h, r5
  FFF70114  21FB              bne.b   loc_FFF7010F  ; XREF OUT: 0xFFF7010F:loc_FFF7010F
  FFF70116  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF7011C  C5400110          mov.b   1[r4], 34h+var_24[sp]
  FFF70120  C44014            mov.b   [r4], 34h+var_20[sp]
  FFF70123  C5400318          mov.b   3[r4], 34h+var_1C[sp]
  FFF70127  C540021C          mov.b   2[r4], 34h+var_18[sp]
  FFF7012B  7FA8              setpsw  i
  FFF7012D  B404              movu.b  34h+var_24[sp], r4
  FFF7012F  450418            cmp     34h+var_1C[sp], r4
  FFF70132  211C              bne.b   loc_FFF7014E  ; XREF OUT: 0xFFF7014E:loc_FFF7014E
  FFF70134  B504              movu.b  34h+var_20[sp], r4
  FFF70136  45041C            cmp     34h+var_18[sp], r4
  FFF70139  2115              bne.b   loc_FFF7014E  ; XREF OUT: 0xFFF7014E:loc_FFF7014E
  FFF7013B  05A2FCFF          bsr.a   sub_FFF6FDDD  ; XREF OUT: 0xFFF6FDDD:sub_FFF6FDDD
  FFF7013F  C70120            mov.b   r1, 34h+var_14[sp]
  FFF70142  6101              cmp     #0, r1
  FFF70144  1A                bne.s   loc_FFF7014E  ; XREF OUT: 0xFFF7014E:loc_FFF7014E
  FFF70145  FBF2A32B0100      mov.l   #byte_12BA3, r15  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF7014B  F8F400            mov.b   #0, [r15]
loc_FFF7014E:
  ; XREF IN: 0xFFF7010B(Code_Near_Jump), 0xFFF70132(Code_Near_Jump), 0xFFF70139(Code_Near_Jump), 0xFFF70144(Code_Near_Jump)
  FFF7014E  FB4220160100      mov.l   #byte_11620, r4  ; XREF OUT: 0x00011620:byte_11620
  FFF70154  5845              movu.b  [r4], r5
  FFF70156  6105              cmp     #0, r5
  FFF70158  2013              beq.b   loc_FFF7016B  ; XREF OUT: 0xFFF7016B:loc_FFF7016B
  FFF7015A  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF70160  5825              movu.b  [r2], r5
  FFF70162  F84400            mov.b   #0, [r4]
  FFF70165  6115              cmp     #1, r5
  FFF70167  1C                bne.s   loc_FFF7016B  ; XREF OUT: 0xFFF7016B:loc_FFF7016B
  FFF70168  F82402            mov.b   #2, [r2]
loc_FFF7016B:
  ; XREF IN: 0xFFF70158(Code_Near_Jump), 0xFFF70167(Code_Near_Jump)
  FFF7016B  B103              movu.b  34h+var_30[sp], r3
  FFF7016D  6103              cmp     #0, r3
  FFF7016F  2019              beq.b   loc_FFF70188  ; XREF OUT: 0xFFF70188:loc_FFF70188
  FFF70171  FB329D2B0100      mov.l   #byte_12B9D, r3  ; XREF OUT: 0x00012B9D:byte_12B9D
  FFF70177  5835              movu.b  [r3], r5
  FFF70179  6105              cmp     #0, r5
  FFF7017B  210D              bne.b   loc_FFF70188  ; XREF OUT: 0xFFF70188:loc_FFF70188
  FFF7017D  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF70183  5825              movu.b  [r2], r5
  FFF70185  6115              cmp     #1, r5
  FFF70187  1D                bne.s   loc_FFF7018C  ; XREF OUT: 0xFFF7018C:loc_FFF7018C
loc_FFF70188:
  ; XREF IN: 0xFFF7016F(Code_Near_Jump), 0xFFF7017B(Code_Near_Jump)
  FFF70188  050FCBFF          bsr.a   sub_FFF6CC97  ; XREF OUT: 0xFFF6CC97:sub_FFF6CC97
loc_FFF7018C:
  ; XREF IN: 0xFFF70187(Code_Near_Jump)
  FFF7018C  B103              movu.b  34h+var_30[sp], r3
  FFF7018E  6103              cmp     #0, r3
  FFF70190  2056              beq.b   loc_FFF701E6  ; XREF OUT: 0xFFF701E6:loc_FFF701E6
  FFF70192  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF70198  5845              movu.b  [r4], r5
  FFF7019A  6105              cmp     #0, r5
  FFF7019C  214A              bne.b   loc_FFF701E6  ; XREF OUT: 0xFFF701E6:loc_FFF701E6
  FFF7019E  7FB8              clrpsw  i
loc_FFF701A0:
  ; XREF IN: 0xFFF701A5(Code_Near_Jump)
  FFF701A0  FD6A05            mvfc    psw, r5
  FFF701A3  7D05              btst    #10h, r5
  FFF701A5  21FB              bne.b   loc_FFF701A0  ; XREF OUT: 0xFFF701A0:loc_FFF701A0
  FFF701A7  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF701AD  C5400124          mov.b   1[r4], 34h+var_10[sp]
  FFF701B1  C44028            mov.b   [r4], 34h+var_C[sp]
  FFF701B4  C540032C          mov.b   3[r4], 34h+var_8[sp]
  FFF701B8  C5400230          mov.b   2[r4], 34h+var_4[sp]
  FFF701BC  7FA8              setpsw  i
  FFF701BE  590424            movu.b  34h+var_10[sp], r4
  FFF701C1  45042C            cmp     34h+var_8[sp], r4
  FFF701C4  19                bne.s   loc_FFF701CD  ; XREF OUT: 0xFFF701CD:loc_FFF701CD
  FFF701C5  590428            movu.b  34h+var_C[sp], r4
  FFF701C8  450430            cmp     34h+var_4[sp], r4
  FFF701CB  202D              beq.b   loc_FFF701F8  ; XREF OUT: 0xFFF701F8:loc_FFF701F8
loc_FFF701CD:
  ; XREF IN: 0xFFF701C4(Code_Near_Jump)
  FFF701CD  05EFFBFF          bsr.a   sub_FFF6FDBC  ; XREF OUT: 0xFFF6FDBC:sub_FFF6FDBC
  FFF701D1  6101              cmp     #0, r1
  FFF701D3  2125              bne.b   loc_FFF701F8  ; XREF OUT: 0xFFF701F8:loc_FFF701F8
  FFF701D5  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF701DB  5825              movu.b  [r2], r5
  FFF701DD  6125              cmp     #2, r5
  FFF701DF  2119              bne.b   loc_FFF701F8  ; XREF OUT: 0xFFF701F8:loc_FFF701F8
  FFF701E1  F82403            mov.b   #3, [r2]
  FFF701E4  670D              rtsd    #0Dh
loc_FFF701E6:
  ; XREF IN: 0xFFF70190(Code_Near_Jump), 0xFFF7019C(Code_Near_Jump)
  FFF701E6  6605              mov.l   #0, r5
  FFF701E8  FB329D2B0100      mov.l   #byte_12B9D, r3  ; XREF OUT: 0x00012B9D:byte_12B9D
  FFF701EE  FB22A02B0100      mov.l   #byte_12BA0, r2  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF701F4  C335              mov.b   r5, [r3]
  FFF701F6  C325              mov.b   r5, [r2]
loc_FFF701F8:
  ; XREF IN: 0xFFF701CB(Code_Near_Jump), 0xFFF701D3(Code_Near_Jump), 0xFFF701DF(Code_Near_Jump)
  FFF701F8  670D              rtsd    #0Dh
