; ============================================================================
; Function: sub_FFF4A0E5
; Address:  0xFFF4A0E5 - 0xFFF4A252 (size=365 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A31A (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4A0E5:
  ; XREF IN: 0xFFF4A31A(Code_Near_Call)
  FFF4A0E5  6E6C              pushm   r6-r12
  FFF4A0E7  60C0              sub     #0Ch, sp
  FFF4A0E9  EF1A              mov.l   r1, r10
  FFF4A0EB  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4A0F1  EF01              mov.l   sp, r1
  FFF4A0F3  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4A0F9  6693              mov.l   #9, r3
  FFF4A0FB  FBC272DB0000      mov.l   #byte_DB72, r12  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF4A101  5A590001          movu.b  100h[r5], r9
  FFF4A105  7F8F              smovf
  FFF4A107  6604              mov.l   #0, r4
loc_FFF4A109:
  ; XREF IN: 0xFFF4A116(Code_Near_Jump)
  FFF4A109  FEC4C5            movu.b  [r4, r12], r5
  FFF4A10C  755520            cmp     #20h, r5 ; ' '
  FFF4A10F  19                bne.s   loc_FFF4A118  ; XREF OUT: 0xFFF4A118:loc_FFF4A118
  FFF4A110  6214              add     #1, r4
  FFF4A112  5B44              movu.b  r4, r4
  FFF4A114  6184              cmp     #8, r4
  FFF4A116  23F3              bltu.b  loc_FFF4A109  ; XREF OUT: 0xFFF4A109:loc_FFF4A109
loc_FFF4A118:
  ; XREF IN: 0xFFF4A10F(Code_Near_Jump)
  FFF4A118  6184              cmp     #8, r4
  FFF4A11A  19                bne.s   loc_FFF4A123  ; XREF OUT: 0xFFF4A123:loc_FFF4A123
  FFF4A11B  F8042D            mov.b   #2Dh, 0Ch+var_C[sp] ; '-'
  FFF4A11E  6617              mov.l   #1, r7
  FFF4A120  381701            bra.w   loc_FFF4A237  ; XREF OUT: 0xFFF4A237:loc_FFF4A237
loc_FFF4A123:
  ; XREF IN: 0xFFF4A11A(Code_Near_Jump)
  FFF4A123  6686              mov.l   #8, r6
  FFF4A125  EF4B              mov.l   r4, r11
loc_FFF4A127:
  ; XREF IN: 0xFFF4A138(Code_Near_Jump)
  FFF4A127  6016              sub     #1, r6
  FFF4A129  5B66              movu.b  r6, r6
  FFF4A12B  FEC6C5            movu.b  [r6, r12], r5
  FFF4A12E  755520            cmp     #20h, r5 ; ' '
  FFF4A131  19                bne.s   loc_FFF4A13A  ; XREF OUT: 0xFFF4A13A:loc_FFF4A13A
  FFF4A132  476B              cmp     r6, r11
  FFF4A134  2806              bge.b   loc_FFF4A13A  ; XREF OUT: 0xFFF4A13A:loc_FFF4A13A
  FFF4A136  6106              cmp     #0, r6
  FFF4A138  2AEF              bgt.b   loc_FFF4A127  ; XREF OUT: 0xFFF4A127:loc_FFF4A127
loc_FFF4A13A:
  ; XREF IN: 0xFFF4A131(Code_Near_Jump), 0xFFF4A134(Code_Near_Jump)
  FFF4A13A  716701            add     #1, r6, r7
  FFF4A13D  6608              mov.l   #0, r8
  FFF4A13F  6109              cmp     #0, r9
  FFF4A141  2166              bne.b   loc_FFF4A1A7  ; XREF OUT: 0xFFF4A1A7:loc_FFF4A1A7
  FFF4A143  6619              mov.l   #1, r9
loc_FFF4A145:
  ; XREF IN: 0xFFF4A1A0(Code_Near_Jump)
  FFF4A145  6017              sub     #1, r7
  FFF4A147  5B77              movu.b  r7, r7
  FFF4A149  FEC7C5            movu.b  [r7, r12], r5
  FFF4A14C  FF2407            add     sp, r7, r4
  FFF4A14F  755520            cmp     #20h, r5 ; ' '
  FFF4A152  213C              bne.b   loc_FFF4A18E  ; XREF OUT: 0xFFF4A18E:loc_FFF4A18E
  FFF4A154  6109              cmp     #0, r9
  FFF4A156  2038              beq.b   loc_FFF4A18E  ; XREF OUT: 0xFFF4A18E:loc_FFF4A18E
  FFF4A158  6108              cmp     #0, r8
  FFF4A15A  18                bne.s   loc_FFF4A162  ; XREF OUT: 0xFFF4A162:loc_FFF4A162
  FFF4A15B  6618              mov.l   #1, r8
  FFF4A15D  F8442D            mov.b   #2Dh, [r4] ; '-'
  FFF4A160  2E3A              bra.b   loc_FFF4A19A  ; XREF OUT: 0xFFF4A19A:loc_FFF4A19A
loc_FFF4A162:
  ; XREF IN: 0xFFF4A15A(Code_Near_Jump)
  FFF4A162  710501            add     #0Ch+var_B, sp, r5
  FFF4A165  4B75              add     r7, r5
  FFF4A167  5B66              movu.b  r6, r6
  FFF4A169  FF0376            sub     r7, r6, r3
  FFF4A16C  4754              cmp     r5, r4
  FFF4A16E  2A0A              bgt.b   loc_FFF4A178  ; XREF OUT: 0xFFF4A178:loc_FFF4A178
  FFF4A170  EF41              mov.l   r4, r1
  FFF4A172  EF52              mov.l   r5, r2
  FFF4A174  7F8F              smovf
  FFF4A176  2E0E              bra.b   loc_FFF4A184  ; XREF OUT: 0xFFF4A184:loc_FFF4A184
loc_FFF4A178:
  ; XREF IN: 0xFFF4A16E(Code_Near_Jump)
  FFF4A178  FF2143            add     r4, r3, r1
  FFF4A17B  FF2253            add     r5, r3, r2
  FFF4A17E  6011              sub     #1, r1
  FFF4A180  6012              sub     #1, r2
  FFF4A182  7F8B              smovb
loc_FFF4A184:
  ; XREF IN: 0xFFF4A176(Code_Near_Jump)
  FFF4A184  754520            mov.l   #20h, r5 ; ' '
  FFF4A187  FE0605            mov.b   r5, [r6, sp]
  FFF4A18A  6016              sub     #1, r6
  FFF4A18C  2E0E              bra.b   loc_FFF4A19A  ; XREF OUT: 0xFFF4A19A:loc_FFF4A19A
loc_FFF4A18E:
  ; XREF IN: 0xFFF4A152(Code_Near_Jump), 0xFFF4A156(Code_Near_Jump)
  FFF4A18E  6109              cmp     #0, r9
  FFF4A190  16                beq.s   loc_FFF4A196  ; XREF OUT: 0xFFF4A196:loc_FFF4A196
  FFF4A191  6108              cmp     #0, r8
  FFF4A193  13                beq.s   loc_FFF4A196  ; XREF OUT: 0xFFF4A196:loc_FFF4A196
  FFF4A194  6609              mov.l   #0, r9
loc_FFF4A196:
  ; XREF IN: 0xFFF4A190(Code_Near_Jump), 0xFFF4A193(Code_Near_Jump)
  FFF4A196  6608              mov.l   #0, r8
  FFF4A198  C345              mov.b   r5, [r4]
loc_FFF4A19A:
  ; XREF IN: 0xFFF4A160(Code_Near_Jump), 0xFFF4A18C(Code_Near_Jump)
  FFF4A19A  477B              cmp     r7, r11
  FFF4A19C  2806              bge.b   loc_FFF4A1A2  ; XREF OUT: 0xFFF4A1A2:loc_FFF4A1A2
  FFF4A19E  6107              cmp     #0, r7
  FFF4A1A0  2AA5              bgt.b   loc_FFF4A145  ; XREF OUT: 0xFFF4A145:loc_FFF4A145
loc_FFF4A1A2:
  ; XREF IN: 0xFFF4A19C(Code_Near_Jump)
  FFF4A1A2  5B67              movu.b  r6, r7
  FFF4A1A4  388500            bra.w   loc_FFF4A229  ; XREF OUT: 0xFFF4A229:loc_FFF4A229
loc_FFF4A1A7:
  ; XREF IN: 0xFFF4A141(Code_Near_Jump), 0xFFF4A1C1(Code_Near_Jump)
  FFF4A1A7  6017              sub     #1, r7
  FFF4A1A9  5B77              movu.b  r7, r7
  FFF4A1AB  FEC7C5            movu.b  [r7, r12], r5
  FFF4A1AE  755520            cmp     #20h, r5 ; ' '
  FFF4A1B1  1C                bne.s   loc_FFF4A1B5  ; XREF OUT: 0xFFF4A1B5:loc_FFF4A1B5
  FFF4A1B2  6618              mov.l   #1, r8
  FFF4A1B4  0F                bra.s   loc_FFF4A1BB  ; XREF OUT: 0xFFF4A1BB:loc_FFF4A1BB
loc_FFF4A1B5:
  ; XREF IN: 0xFFF4A1B1(Code_Near_Jump)
  FFF4A1B5  6108              cmp     #0, r8
  FFF4A1B7  14                beq.s   loc_FFF4A1BB  ; XREF OUT: 0xFFF4A1BB:loc_FFF4A1BB
  FFF4A1B8  EF76              mov.l   r7, r6
  FFF4A1BA  09                bra.s   loc_FFF4A1C3  ; XREF OUT: 0xFFF4A1C3:loc_FFF4A1C3
loc_FFF4A1BB:
  ; XREF IN: 0xFFF4A1B4(Code_Near_Jump), 0xFFF4A1B7(Code_Near_Jump)
  FFF4A1BB  477B              cmp     r7, r11
  FFF4A1BD  2806              bge.b   loc_FFF4A1C3  ; XREF OUT: 0xFFF4A1C3:loc_FFF4A1C3
  FFF4A1BF  6107              cmp     #0, r7
  FFF4A1C1  2AE6              bgt.b   loc_FFF4A1A7  ; XREF OUT: 0xFFF4A1A7:loc_FFF4A1A7
loc_FFF4A1C3:
  ; XREF IN: 0xFFF4A1BA(Code_Near_Jump), 0xFFF4A1BD(Code_Near_Jump)
  FFF4A1C3  5B66              movu.b  r6, r6
  FFF4A1C5  716801            add     #1, r6, r8
  FFF4A1C8  5F88              movu.w  r8, r8
  FFF4A1CA  6119              cmp     #1, r9
  FFF4A1CC  2061              beq.b   loc_FFF4A22D  ; XREF OUT: 0xFFF4A22D:loc_FFF4A22D
  FFF4A1CE  6129              cmp     #2, r9
  FFF4A1D0  290A              blt.b   loc_FFF4A1DA  ; XREF OUT: 0xFFF4A1DA:loc_FFF4A1DA
  FFF4A1D2  61A9              cmp     #0Ah, r9
  FFF4A1D4  2A06              bgt.b   loc_FFF4A1DA  ; XREF OUT: 0xFFF4A1DA:loc_FFF4A1DA
  FFF4A1D6  6176              cmp     #7, r6
  FFF4A1D8  2855              bge.b   loc_FFF4A22D  ; XREF OUT: 0xFFF4A22D:loc_FFF4A22D
loc_FFF4A1DA:
  ; XREF IN: 0xFFF4A1D0(Code_Near_Jump), 0xFFF4A1D4(Code_Near_Jump)
  FFF4A1DA  61B9              cmp     #0Bh, r9
  FFF4A1DC  290B              blt.b   loc_FFF4A1E7  ; XREF OUT: 0xFFF4A1E7:loc_FFF4A1E7
  FFF4A1DE  755910            cmp     #10h, r9
  FFF4A1E1  2A06              bgt.b   loc_FFF4A1E7  ; XREF OUT: 0xFFF4A1E7:loc_FFF4A1E7
  FFF4A1E3  6166              cmp     #6, r6
  FFF4A1E5  2848              bge.b   loc_FFF4A22D  ; XREF OUT: 0xFFF4A22D:loc_FFF4A22D
loc_FFF4A1E7:
  ; XREF IN: 0xFFF4A1DC(Code_Near_Jump), 0xFFF4A1E1(Code_Near_Jump)
  FFF4A1E7  755911            cmp     #11h, r9
  FFF4A1EA  290B              blt.b   loc_FFF4A1F5  ; XREF OUT: 0xFFF4A1F5:loc_FFF4A1F5
  FFF4A1EC  75592A            cmp     #2Ah, r9 ; '*'
  FFF4A1EF  2A06              bgt.b   loc_FFF4A1F5  ; XREF OUT: 0xFFF4A1F5:loc_FFF4A1F5
  FFF4A1F1  6176              cmp     #7, r6
  FFF4A1F3  283A              bge.b   loc_FFF4A22D  ; XREF OUT: 0xFFF4A22D:loc_FFF4A22D
loc_FFF4A1F5:
  ; XREF IN: 0xFFF4A1EA(Code_Near_Jump), 0xFFF4A1EF(Code_Near_Jump)
  FFF4A1F5  EF01              mov.l   sp, r1
  FFF4A1F7  EFC2              mov.l   r12, r2
  FFF4A1F9  EF83              mov.l   r8, r3
  FFF4A1FB  7F8F              smovf
  FFF4A1FD  75452D            mov.l   #2Dh, r5 ; '-'
  FFF4A200  FE0805            mov.b   r5, [r8, sp]
  FFF4A203  6218              add     #1, r8
  FFF4A205  5F87              movu.w  r8, r7
  FFF4A207  FF2407            add     sp, r7, r4
  FFF4A20A  71952F            add     #2Fh, r9, r5 ; '/'
  FFF4A20D  61A9              cmp     #0Ah, r9
  FFF4A20F  2B18              ble.b   loc_FFF4A227  ; XREF OUT: 0xFFF4A227:loc_FFF4A227
  FFF4A211  719530            add     #30h, r9, r5 ; '0'
  FFF4A214  755910            cmp     #10h, r9
  FFF4A217  2A10              bgt.b   loc_FFF4A227  ; XREF OUT: 0xFFF4A227:loc_FFF4A227
  FFF4A219  6217              add     #1, r7
  FFF4A21B  719525            add     #25h, r9, r5 ; '%'
  FFF4A21E  5F77              movu.w  r7, r7
  FFF4A220  F84431            mov.b   #31h, [r4] ; '1'
  FFF4A223  FE0705            mov.b   r5, [r7, sp]
  FFF4A226  0B                bra.s   loc_FFF4A229  ; XREF OUT: 0xFFF4A229:loc_FFF4A229
loc_FFF4A227:
  ; XREF IN: 0xFFF4A20F(Code_Near_Jump), 0xFFF4A217(Code_Near_Jump)
  FFF4A227  C345              mov.b   r5, [r4]
loc_FFF4A229:
  ; XREF IN: 0xFFF4A1A4(Code_Near_Jump), 0xFFF4A226(Code_Near_Jump)
  FFF4A229  6217              add     #1, r7
  FFF4A22B  2E0C              bra.b   loc_FFF4A237  ; XREF OUT: 0xFFF4A237:loc_FFF4A237
loc_FFF4A22D:
  ; XREF IN: 0xFFF4A1CC(Code_Near_Jump), 0xFFF4A1D8(Code_Near_Jump), 0xFFF4A1E5(Code_Near_Jump), 0xFFF4A1F3(Code_Near_Jump)
  FFF4A22D  EF01              mov.l   sp, r1
  FFF4A22F  EFC2              mov.l   r12, r2
  FFF4A231  EF83              mov.l   r8, r3
  FFF4A233  EF87              mov.l   r8, r7
  FFF4A235  7F8F              smovf
loc_FFF4A237:
  ; XREF IN: 0xFFF4A120(Code_Near_Jump), 0xFFF4A22B(Code_Near_Jump)
  FFF4A237  EF73              mov.l   r7, r3
  FFF4A239  6604              mov.l   #0, r4
loc_FFF4A23B:
  ; XREF IN: 0xFFF4A24B(Code_Near_Jump)
  FFF4A23B  5B44              movu.b  r4, r4
  FFF4A23D  6013              sub     #1, r3
  FFF4A23F  FEC405            movu.b  [r4, sp], r5
  FFF4A242  5B33              movu.b  r3, r3
  FFF4A244  FD20A5            mov.b   r5, [r10+]
  FFF4A247  6214              add     #1, r4
  FFF4A249  6103              cmp     #0, r3
  FFF4A24B  2AF0              bgt.b   loc_FFF4A23B  ; XREF OUT: 0xFFF4A23B:loc_FFF4A23B
  FFF4A24D  5F71              movu.w  r7, r1
  FFF4A24F  3F6C0A            rtsd    #28h, r6-r12
