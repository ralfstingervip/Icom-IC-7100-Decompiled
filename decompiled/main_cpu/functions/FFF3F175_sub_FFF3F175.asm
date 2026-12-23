; ============================================================================
; Function: sub_FFF3F175
; Address:  0xFFF3F175 - 0xFFF3F228 (size=179 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F754 (sub_FFF1F737) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
; ============================================================================

sub_FFF3F175:
  ; XREF IN: 0xFFF1F754(Code_Near_Call)
  FFF3F175  6E6A              pushm   r6-r10
  FFF3F177  6040              sub     #4, sp
  FFF3F179  FBF2B5BB0000      mov.l   #byte_BBB5, r15  ; XREF OUT: 0x0000BBB5:byte_BBB5
  FFF3F17F  E0F0              mov.l   [r15], 4+var_4[sp]
  FFF3F181  6606              mov.l   #0, r6
  FFF3F183  F50601            btst    #6, 4+var_3[sp].b
  FFF3F186  FCDB52            scgeu.l r5
  FFF3F189  EF1A              mov.l   r1, r10
  FFF3F18B  EF29              mov.l   r2, r9
  FFF3F18D  EF67              mov.l   r6, r7
  FFF3F18F  EF58              mov.l   r5, r8
  FFF3F191  F50701            btst    #7, 4+var_3[sp].b
  FFF3F194  2041              beq.b   loc_FFF3F1D5  ; XREF OUT: 0xFFF3F1D5:loc_FFF3F1D5
  FFF3F196  FB526DBB0000      mov.l   #byte_BB6D, r5  ; XREF OUT: 0x0000BB6D:byte_BB6D
  FFF3F19C  EC51              mov.l   [r5], r1
  FFF3F19E  393703            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3F1A1  6111              cmp     #1, r1
  FFF3F1A3  17                beq.s   loc_FFF3F1AA  ; XREF OUT: 0xFFF3F1AA:loc_FFF3F1AA
  FFF3F1A4  6121              cmp     #2, r1
  FFF3F1A6  2011              beq.b   loc_FFF3F1B7  ; XREF OUT: 0xFFF3F1B7:loc_FFF3F1B7
  FFF3F1A8  2E1B              bra.b   loc_FFF3F1C3  ; XREF OUT: 0xFFF3F1C3:loc_FFF3F1C3
loc_FFF3F1AA:
  ; XREF IN: 0xFFF3F1A3(Code_Near_Jump)
  FFF3F1AA  FB5221BB0000      mov.l   #byte_BB21, r5  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF3F1B0  5854              movu.b  [r5], r4
  FFF3F1B2  71456A            add     #6Ah, r4, r5 ; 'j'
  FFF3F1B5  2E11              bra.b   loc_FFF3F1C6  ; XREF OUT: 0xFFF3F1C6:loc_FFF3F1C6
loc_FFF3F1B7:
  ; XREF IN: 0xFFF3F1A6(Code_Near_Jump)
  FFF3F1B7  FB4221BB0000      mov.l   #byte_BB21, r4  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF3F1BD  B04D              movu.b  1[r4], r5
  FFF3F1BF  71556C            add     #6Ch, r5, r5 ; 'l'
  FFF3F1C2  0C                bra.s   loc_FFF3F1C6  ; XREF OUT: 0xFFF3F1C6:loc_FFF3F1C6
loc_FFF3F1C3:
  ; XREF IN: 0xFFF3F1A8(Code_Near_Jump)
  FFF3F1C3  7545FF            mov.l   #-1, r5
loc_FFF3F1C6:
  ; XREF IN: 0xFFF3F1B5(Code_Near_Jump), 0xFFF3F1C2(Code_Near_Jump)
  FFF3F1C6  5B99              movu.b  r9, r9
  FFF3F1C8  5B55              movu.b  r5, r5
  FFF3F1CA  4759              cmp     r5, r9
  FFF3F1CC  1B                bne.s   loc_FFF3F1CF  ; XREF OUT: 0xFFF3F1CF:loc_FFF3F1CF
  FFF3F1CD  6616              mov.l   #1, r6
loc_FFF3F1CF:
  ; XREF IN: 0xFFF3F1CC(Code_Near_Jump)
  FFF3F1CF  6108              cmp     #0, r8
  FFF3F1D1  17                beq.s   loc_FFF3F1D8  ; XREF OUT: 0xFFF3F1D8:loc_FFF3F1D8
  FFF3F1D2  6617              mov.l   #1, r7
  FFF3F1D4  0C                bra.s   loc_FFF3F1D8  ; XREF OUT: 0xFFF3F1D8:loc_FFF3F1D8
loc_FFF3F1D5:
  ; XREF IN: 0xFFF3F194(Code_Near_Jump)
  FFF3F1D5  6108              cmp     #0, r8
  FFF3F1D7  1D                bne.s   loc_FFF3F1DC  ; XREF OUT: 0xFFF3F1DC:loc_FFF3F1DC
loc_FFF3F1D8:
  ; XREF IN: 0xFFF3F1D1(Code_Near_Jump), 0xFFF3F1D4(Code_Near_Jump)
  FFF3F1D8  6106              cmp     #0, r6
  FFF3F1DA  2028              beq.b   loc_FFF3F202  ; XREF OUT: 0xFFF3F202:loc_FFF3F202
loc_FFF3F1DC:
  ; XREF IN: 0xFFF3F1D7(Code_Near_Jump)
  FFF3F1DC  FB224DD50000      mov.l   #byte_D54D, r2  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF3F1E2  FB126CBB0000      mov.l   #byte_BB6C, r1  ; XREF OUT: 0x0000BB6C:byte_BB6C
  FFF3F1E8  754349            mov.l   #49h, r3 ; 'I'
  FFF3F1EB  7F8F              smovf
  FFF3F1ED  5804              movu.b  4+var_4[sp], r4
  FFF3F1EF  75243F            and     #3Fh, r4 ; '?'
  FFF3F1F2  7864              bset    #6, r4
  FFF3F1F4  C304              mov.b   r4, 4+var_4[sp]
  FFF3F1F6  F005              bset    #5, [sp].b
  FFF3F1F8  5805              movu.b  4+var_4[sp], r5
  FFF3F1FA  7625F900          and     #0F9h, r5
  FFF3F1FE  7815              bset    #1, r5
  FFF3F200  C305              mov.b   r5, 4+var_4[sp]
loc_FFF3F202:
  ; XREF IN: 0xFFF3F1DA(Code_Near_Jump)
  FFF3F202  6107              cmp     #0, r7
  FFF3F204  2013              beq.b   loc_FFF3F217  ; XREF OUT: 0xFFF3F217:loc_FFF3F217
  FFF3F206  FB224DD50000      mov.l   #byte_D54D, r2  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF3F20C  FB1223BB0000      mov.l   #byte_BB23, r1  ; XREF OUT: 0x0000BB23:byte_BB23
  FFF3F212  754349            mov.l   #49h, r3 ; 'I'
  FFF3F215  7F8F              smovf
loc_FFF3F217:
  ; XREF IN: 0xFFF3F204(Code_Near_Jump)
  FFF3F217  C70A03            mov.b   r10, 4+var_1[sp]
  FFF3F21A  C70902            mov.b   r9, 4+var_2[sp]
  FFF3F21D  FBF2B5BB0000      mov.l   #byte_BBB5, r15  ; XREF OUT: 0x0000BBB5:byte_BBB5
  FFF3F223  E00F              mov.l   4+var_4[sp], [r15]
  FFF3F225  3F6A06            rtsd    #18h, r6-r10
