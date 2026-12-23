; ============================================================================
; Function: sub_FFF16D86
; Address:  0xFFF16D86 - 0xFFF16EA9 (size=291 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23D26 (sub_FFF23CCC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF16D86:
  ; XREF IN: 0xFFF23D26(Code_Near_Call)
  FFF16D86  FB224C060000      mov.l   #byte_64C, r2  ; XREF OUT: 0x0000064C:byte_64C
  FFF16D8C  B12C              movu.b  5[r2], r4
  FFF16D8E  5B11              movu.b  r1, r1
  FFF16D90  6605              mov.l   #0, r5
  FFF16D92  6154              cmp     #5, r4
  FFF16D94  2505              bleu.b  loc_FFF16D99  ; XREF OUT: 0xFFF16D99:loc_FFF16D99
  FFF16D96  38AF00            bra.w   loc_FFF16E45  ; XREF OUT: 0xFFF16E45:loc_FFF16E45
loc_FFF16D99:
  ; XREF IN: 0xFFF16D94(Code_Near_Jump)
  FFF16D99  6114              cmp     #1, r4
  FFF16D9B  18                bne.s   loc_FFF16DA3  ; XREF OUT: 0xFFF16DA3:loc_FFF16DA3
  FFF16D9C  B125              movu.b  4[r2], r5
  FFF16D9E  6105              cmp     #0, r5
  FFF16DA0  13                beq.s   loc_FFF16DA3  ; XREF OUT: 0xFFF16DA3:loc_FFF16DA3
  FFF16DA1  60D1              sub     #0Dh, r1
loc_FFF16DA3:
  ; XREF IN: 0xFFF16D9B(Code_Near_Jump), 0xFFF16DA0(Code_Near_Jump)
  FFF16DA3  6124              cmp     #2, r4
  FFF16DA5  241B              bgtu.b  loc_FFF16DC0  ; XREF OUT: 0xFFF16DC0:loc_FFF16DC0
  FFF16DA7  5B11              movu.b  r1, r1
  FFF16DA9  FD74510A          min     #0Ah, r1
  FFF16DAD  5B11              movu.b  r1, r1
  FFF16DAF  6121              cmp     #2, r1
  FFF16DB1  2405              bgtu.b  loc_FFF16DB6  ; XREF OUT: 0xFFF16DB6:loc_FFF16DB6
  FFF16DB3  38E500            bra.w   loc_FFF16E98  ; XREF OUT: 0xFFF16E98:loc_FFF16E98
loc_FFF16DB6:
  ; XREF IN: 0xFFF16DB1(Code_Near_Jump)
  FFF16DB6  6171              cmp     #7, r1
  FFF16DB8  2A42              bgt.b   loc_FFF16DFA  ; XREF OUT: 0xFFF16DFA:loc_FFF16DFA
  FFF16DBA  6131              cmp     #3, r1
  FFF16DBC  246F              bgtu.b  loc_FFF16E2B  ; XREF OUT: 0xFFF16E2B:loc_FFF16E2B
  FFF16DBE  2E6F              bra.b   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
loc_FFF16DC0:
  ; XREF IN: 0xFFF16DA5(Code_Near_Jump)
  FFF16DC0  6134              cmp     #3, r4
  FFF16DC2  211B              bne.b   loc_FFF16DDD  ; XREF OUT: 0xFFF16DDD:loc_FFF16DDD
  FFF16DC4  5B11              movu.b  r1, r1
  FFF16DC6  FD74510B          min     #0Bh, r1
  FFF16DCA  5B11              movu.b  r1, r1
  FFF16DCC  6131              cmp     #3, r1
  FFF16DCE  2405              bgtu.b  loc_FFF16DD3  ; XREF OUT: 0xFFF16DD3:loc_FFF16DD3
  FFF16DD0  38C800            bra.w   loc_FFF16E98  ; XREF OUT: 0xFFF16E98:loc_FFF16E98
loc_FFF16DD3:
  ; XREF IN: 0xFFF16DCE(Code_Near_Jump)
  FFF16DD3  6181              cmp     #8, r1
  FFF16DD5  2A25              bgt.b   loc_FFF16DFA  ; XREF OUT: 0xFFF16DFA:loc_FFF16DFA
  FFF16DD7  6141              cmp     #4, r1
  FFF16DD9  2452              bgtu.b  loc_FFF16E2B  ; XREF OUT: 0xFFF16E2B:loc_FFF16E2B
  FFF16DDB  2E52              bra.b   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
loc_FFF16DDD:
  ; XREF IN: 0xFFF16DC2(Code_Near_Jump)
  FFF16DDD  6154              cmp     #5, r4
  FFF16DDF  211F              bne.b   loc_FFF16DFE  ; XREF OUT: 0xFFF16DFE:loc_FFF16DFE
  FFF16DE1  5B11              movu.b  r1, r1
  FFF16DE3  FD745107          min     #7, r1
  FFF16DE7  5B11              movu.b  r1, r1
  FFF16DE9  6111              cmp     #1, r1
  FFF16DEB  2405              bgtu.b  loc_FFF16DF0  ; XREF OUT: 0xFFF16DF0:loc_FFF16DF0
  FFF16DED  38AB00            bra.w   loc_FFF16E98  ; XREF OUT: 0xFFF16E98:loc_FFF16E98
loc_FFF16DF0:
  ; XREF IN: 0xFFF16DEB(Code_Near_Jump)
  FFF16DF0  6161              cmp     #6, r1
  FFF16DF2  2A08              bgt.b   loc_FFF16DFA  ; XREF OUT: 0xFFF16DFA:loc_FFF16DFA
  FFF16DF4  6121              cmp     #2, r1
  FFF16DF6  2435              bgtu.b  loc_FFF16E2B  ; XREF OUT: 0xFFF16E2B:loc_FFF16E2B
  FFF16DF8  2E35              bra.b   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
loc_FFF16DFA:
  ; XREF IN: 0xFFF16DB8(Code_Near_Jump), 0xFFF16DD5(Code_Near_Jump), 0xFFF16DF2(Code_Near_Jump)
  FFF16DFA  6021              sub     #2, r1
  FFF16DFC  2E31              bra.b   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
loc_FFF16DFE:
  ; XREF IN: 0xFFF16DDF(Code_Near_Jump)
  FFF16DFE  6144              cmp     #4, r4
  FFF16E00  212D              bne.b   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
  FFF16E02  FB5240050000      mov.l   #byte_540, r5  ; XREF OUT: 0x00000540:byte_540
  FFF16E08  5854              movu.b  [r5], r4
  FFF16E0A  5B11              movu.b  r1, r1
  FFF16E0C  FD745105          min     #5, r1
  FFF16E10  755422            cmp     #22h, r4 ; '"'
  FFF16E13  18                bne.s   loc_FFF16E1B  ; XREF OUT: 0xFFF16E1B:loc_FFF16E1B
  FFF16E14  5B11              movu.b  r1, r1
  FFF16E16  6101              cmp     #0, r1
  FFF16E18  13                beq.s   loc_FFF16E1B  ; XREF OUT: 0xFFF16E1B:loc_FFF16E1B
  FFF16E19  6011              sub     #1, r1
loc_FFF16E1B:
  ; XREF IN: 0xFFF16E13(Code_Near_Jump), 0xFFF16E18(Code_Near_Jump)
  FFF16E1B  5B11              movu.b  r1, r1
  FFF16E1D  6101              cmp     #0, r1
  FFF16E1F  13                beq.s   loc_FFF16E22  ; XREF OUT: 0xFFF16E22:loc_FFF16E22
  FFF16E20  6011              sub     #1, r1
loc_FFF16E22:
  ; XREF IN: 0xFFF16E1F(Code_Near_Jump)
  FFF16E22  5B11              movu.b  r1, r1
  FFF16E24  6194              cmp     #9, r4
  FFF16E26  1F                bne.s   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
  FFF16E27  6141              cmp     #4, r1
  FFF16E29  2B04              ble.b   loc_FFF16E2D  ; XREF OUT: 0xFFF16E2D:loc_FFF16E2D
loc_FFF16E2B:
  ; XREF IN: 0xFFF16DBC(Code_Near_Jump), 0xFFF16DD9(Code_Near_Jump), 0xFFF16DF6(Code_Near_Jump)
  FFF16E2B  6011              sub     #1, r1
loc_FFF16E2D:
  ; XREF IN: 0xFFF16DBE(Code_Near_Jump), 0xFFF16DDB(Code_Near_Jump), 0xFFF16DF8(Code_Near_Jump), 0xFFF16DFC(Code_Near_Jump), 0xFFF16E00(Code_Near_Jump), 0xFFF16E26(Code_Near_Jump), 0xFFF16E29(Code_Near_Jump)
  FFF16E2D  FB420B060000      mov.l   #byte_60B, r4  ; XREF OUT: 0x0000060B:byte_60B
loc_FFF16E33:
  ; XREF IN: 0xFFF16E43(Code_Near_Jump)
  FFF16E33  5B11              movu.b  r1, r1
  FFF16E35  6101              cmp     #0, r1
  FFF16E37  2B61              ble.b   loc_FFF16E98  ; XREF OUT: 0xFFF16E98:loc_FFF16E98
  FFF16E39  FEC145            movu.b  [r1, r4], r5
  FFF16E3C  755520            cmp     #20h, r5 ; ' '
  FFF16E3F  2159              bne.b   loc_FFF16E98  ; XREF OUT: 0xFFF16E98:loc_FFF16E98
  FFF16E41  6011              sub     #1, r1
  FFF16E43  2EF0              bra.b   loc_FFF16E33  ; XREF OUT: 0xFFF16E33:loc_FFF16E33
loc_FFF16E45:
  ; XREF IN: 0xFFF16D96(Code_Near_Jump)
  FFF16E45  6184              cmp     #8, r4
  FFF16E47  200C              beq.b   loc_FFF16E53  ; XREF OUT: 0xFFF16E53:loc_FFF16E53
  FFF16E49  6174              cmp     #7, r4
  FFF16E4B  201A              beq.b   loc_FFF16E65  ; XREF OUT: 0xFFF16E65:loc_FFF16E65
  FFF16E4D  6164              cmp     #6, r4
  FFF16E4F  202A              beq.b   loc_FFF16E79  ; XREF OUT: 0xFFF16E79:loc_FFF16E79
  FFF16E51  2E45              bra.b   loc_FFF16E96  ; XREF OUT: 0xFFF16E96:loc_FFF16E96
loc_FFF16E53:
  ; XREF IN: 0xFFF16E47(Code_Near_Jump)
  FFF16E53  B0AD              movu.b  3[r2], r5
  FFF16E55  FD745105          min     #5, r1
  FFF16E59  6105              cmp     #0, r5
  FFF16E5B  203F              beq.b   loc_FFF16E9A  ; XREF OUT: 0xFFF16E9A:loc_FFF16E9A
  FFF16E5D  5B11              movu.b  r1, r1
  FFF16E5F  6101              cmp     #0, r1
  FFF16E61  212A              bne.b   loc_FFF16E8B  ; XREF OUT: 0xFFF16E8B:loc_FFF16E8B
  FFF16E63  2E2B              bra.b   loc_FFF16E8E  ; XREF OUT: 0xFFF16E8E:loc_FFF16E8E
loc_FFF16E65:
  ; XREF IN: 0xFFF16E4B(Code_Near_Jump)
  FFF16E65  FD745109          min     #9, r1
  FFF16E69  5B11              movu.b  r1, r1
  FFF16E6B  6191              cmp     #9, r1
  FFF16E6D  2027              beq.b   loc_FFF16E94  ; XREF OUT: 0xFFF16E94:loc_FFF16E94
  FFF16E6F  6171              cmp     #7, r1
  FFF16E71  2820              bge.b   loc_FFF16E91  ; XREF OUT: 0xFFF16E91:loc_FFF16E91
  FFF16E73  6141              cmp     #4, r1
  FFF16E75  2816              bge.b   loc_FFF16E8B  ; XREF OUT: 0xFFF16E8B:loc_FFF16E8B
  FFF16E77  2E17              bra.b   loc_FFF16E8E  ; XREF OUT: 0xFFF16E8E:loc_FFF16E8E
loc_FFF16E79:
  ; XREF IN: 0xFFF16E4F(Code_Near_Jump)
  FFF16E79  FD745108          min     #8, r1
  FFF16E7D  5B11              movu.b  r1, r1
  FFF16E7F  6181              cmp     #8, r1
  FFF16E81  2013              beq.b   loc_FFF16E94  ; XREF OUT: 0xFFF16E94:loc_FFF16E94
  FFF16E83  6161              cmp     #6, r1
  FFF16E85  280C              bge.b   loc_FFF16E91  ; XREF OUT: 0xFFF16E91:loc_FFF16E91
  FFF16E87  6131              cmp     #3, r1
  FFF16E89  2905              blt.b   loc_FFF16E8E  ; XREF OUT: 0xFFF16E8E:loc_FFF16E8E
loc_FFF16E8B:
  ; XREF IN: 0xFFF16E61(Code_Near_Jump), 0xFFF16E75(Code_Near_Jump)
  FFF16E8B  6615              mov.l   #1, r5
  FFF16E8D  09                bra.s   loc_FFF16E96  ; XREF OUT: 0xFFF16E96:loc_FFF16E96
loc_FFF16E8E:
  ; XREF IN: 0xFFF16E63(Code_Near_Jump), 0xFFF16E77(Code_Near_Jump), 0xFFF16E89(Code_Near_Jump)
  FFF16E8E  6605              mov.l   #0, r5
  FFF16E90  0E                bra.s   loc_FFF16E96  ; XREF OUT: 0xFFF16E96:loc_FFF16E96
loc_FFF16E91:
  ; XREF IN: 0xFFF16E71(Code_Near_Jump), 0xFFF16E85(Code_Near_Jump)
  FFF16E91  6625              mov.l   #2, r5
  FFF16E93  0B                bra.s   loc_FFF16E96  ; XREF OUT: 0xFFF16E96:loc_FFF16E96
loc_FFF16E94:
  ; XREF IN: 0xFFF16E6D(Code_Near_Jump), 0xFFF16E81(Code_Near_Jump)
  FFF16E94  6635              mov.l   #3, r5
loc_FFF16E96:
  ; XREF IN: 0xFFF16E51(Code_Near_Jump), 0xFFF16E8D(Code_Near_Jump), 0xFFF16E90(Code_Near_Jump), 0xFFF16E93(Code_Near_Jump)
  FFF16E96  4351              sub     r5, r1
loc_FFF16E98:
  ; XREF IN: 0xFFF16DB3(Code_Near_Jump), 0xFFF16DD0(Code_Near_Jump), 0xFFF16DED(Code_Near_Jump), 0xFFF16E37(Code_Near_Jump), 0xFFF16E3F(Code_Near_Jump)
  FFF16E98  8029              mov.b   r1, 1[r2]
loc_FFF16E9A:
  ; XREF IN: 0xFFF16E5B(Code_Near_Jump)
  FFF16E9A  5823              movu.b  [r2], r3
  FFF16E9C  452301            cmp     1[r2], r3
  FFF16E9F  2A06              bgt.b   loc_FFF16EA5  ; XREF OUT: 0xFFF16EA5:loc_FFF16EA5
  FFF16EA1  6013              sub     #1, r3
  FFF16EA3  802B              mov.b   r3, 1[r2]
loc_FFF16EA5:
  ; XREF IN: 0xFFF16E9F(Code_Near_Jump)
  FFF16EA5  04636F03          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
