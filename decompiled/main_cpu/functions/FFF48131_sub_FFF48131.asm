; ============================================================================
; Function: sub_FFF48131
; Address:  0xFFF48131 - 0xFFF48264 (size=307 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF47E5A (sub_FFF47E18) [Code_Near_Call]
;   <- 0xFFF47EEB (sub_FFF47EA3) [Code_Near_Call]
;   <- 0xFFF47F6C (sub_FFF47F2A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF4864B (sub_FFF4864B) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF48131:
  ; XREF IN: 0xFFF47E5A(Code_Near_Call), 0xFFF47EEB(Code_Near_Call), 0xFFF47F6C(Code_Near_Call)
  FFF48131  6E6A              pushm   r6-r10
  FFF48133  5B22              movu.b  r2, r2
  FFF48135  EF17              mov.l   r1, r7
  FFF48137  39F004            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4813A  6619              mov.l   #1, r9
  FFF4813C  7551FF            cmp     #-1, r1
  FFF4813F  3A2001            beq.w   loc_FFF4825F  ; XREF OUT: 0xFFF4825F:loc_FFF4825F
  FFF48142  6211              add     #1, r1
  FFF48144  4B17              add     r1, r7
  FFF48146  75432C            mov.l   #2Ch, r3 ; ','
  FFF48149  75422E            mov.l   #2Eh, r2 ; '.'
  FFF4814C  EF71              mov.l   r7, r1
  FFF4814E  39FD04            bsr.w   sub_FFF4864B  ; XREF OUT: 0xFFF4864B:sub_FFF4864B
  FFF48151  EF16              mov.l   r1, r6
  FFF48153  6603              mov.l   #0, r3
  FFF48155  EF71              mov.l   r7, r1
  FFF48157  EF62              mov.l   r6, r2
  FFF48159  398002            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4815C  711900            add     #0, r1, r9
  FFF4815F  2144              bne.b   loc_FFF481A3  ; XREF OUT: 0xFFF481A3:loc_FFF481A3
  FFF48161  6136              cmp     #3, r6
  FFF48163  17                beq.s   loc_FFF4816A  ; XREF OUT: 0xFFF4816A:loc_FFF4816A
  FFF48164  6146              cmp     #4, r6
  FFF48166  201A              beq.b   loc_FFF48180  ; XREF OUT: 0xFFF48180:loc_FFF48180
  FFF48168  2E37              bra.b   loc_FFF4819F  ; XREF OUT: 0xFFF4819F:loc_FFF4819F
loc_FFF4816A:
  ; XREF IN: 0xFFF48163(Code_Near_Jump)
  FFF4816A  FB52A2E20000      mov.l   #byte_E2A2, r5  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF48170  F85420            mov.b   #20h, [r5] ; ' '
  FFF48173  C47501            mov.b   [r7], 1[r5]
  FFF48176  C5750102          mov.b   1[r7], 2[r5]
  FFF4817A  C5750203          mov.b   2[r7], 3[r5]
  FFF4817E  2E25              bra.b   loc_FFF481A3  ; XREF OUT: 0xFFF481A3:loc_FFF481A3
loc_FFF48180:
  ; XREF IN: 0xFFF48166(Code_Near_Jump)
  FFF48180  5873              movu.b  [r7], r3
  FFF48182  FB52A2E20000      mov.l   #byte_E2A2, r5  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF48188  755330            cmp     #30h, r3 ; '0'
  FFF4818B  1D                bne.s   loc_FFF48190  ; XREF OUT: 0xFFF48190:loc_FFF48190
  FFF4818C  F85420            mov.b   #20h, [r5] ; ' '
  FFF4818F  0B                bra.s   loc_FFF48192  ; XREF OUT: 0xFFF48192:loc_FFF48192
loc_FFF48190:
  ; XREF IN: 0xFFF4818B(Code_Near_Jump)
  FFF48190  C353              mov.b   r3, [r5]
loc_FFF48192:
  ; XREF IN: 0xFFF4818F(Code_Near_Jump)
  FFF48192  C5750101          mov.b   1[r7], 1[r5]
  FFF48196  C5750202          mov.b   2[r7], 2[r5]
  FFF4819A  C5750303          mov.b   3[r7], 3[r5]
  FFF4819E  0D                bra.s   loc_FFF481A3  ; XREF OUT: 0xFFF481A3:loc_FFF481A3
loc_FFF4819F:
  ; XREF IN: 0xFFF48168(Code_Near_Jump)
  FFF4819F  6619              mov.l   #1, r9
  FFF481A1  EF91              mov.l   r9, r1
loc_FFF481A3:
  ; XREF IN: 0xFFF4815F(Code_Near_Jump), 0xFFF4817E(Code_Near_Jump), 0xFFF4819E(Code_Near_Jump)
  FFF481A3  6101              cmp     #0, r1
  FFF481A5  3BBA00            bne.w   loc_FFF4825F  ; XREF OUT: 0xFFF4825F:loc_FFF4825F
  FFF481A8  FB82A2E20000      mov.l   #byte_E2A2, r8  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF481AE  4B67              add     r6, r7
  FFF481B0  F984042E          mov.b   #2Eh, 4[r8] ; '.'
  FFF481B4  66D3              mov.l   #0Dh, r3
  FFF481B6  75422C            mov.l   #2Ch, r2 ; ','
  FFF481B9  EF71              mov.l   r7, r1
  FFF481BB  399004            bsr.w   sub_FFF4864B  ; XREF OUT: 0xFFF4864B:sub_FFF4864B
  FFF481BE  EF1A              mov.l   r1, r10
  FFF481C0  6111              cmp     #1, r1
  FFF481C2  2A0D              bgt.b   loc_FFF481CF  ; XREF OUT: 0xFFF481CF:loc_FFF481CF
  FFF481C4  F9840530          mov.b   #30h, 5[r8] ; '0'
  FFF481C8  F989033030        mov.w   #3030h, 6[r8]
  FFF481CD  2E3D              bra.b   loc_FFF4820A  ; XREF OUT: 0xFFF4820A:loc_FFF4820A
loc_FFF481CF:
  ; XREF IN: 0xFFF481C2(Code_Near_Jump)
  FFF481CF  71A6FF            add     #-1, r10, r6
  FFF481D2  717101            add     #1, r7, r1
  FFF481D5  6603              mov.l   #0, r3
  FFF481D7  5B62              movu.b  r6, r2
  FFF481D9  390002            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF481DC  711900            add     #0, r1, r9
  FFF481DF  212B              bne.b   loc_FFF4820A  ; XREF OUT: 0xFFF4820A:loc_FFF4820A
  FFF481E1  6126              cmp     #2, r6
  FFF481E3  10                beq.s   loc_FFF481EB  ; XREF OUT: 0xFFF481EB:loc_FFF481EB
  FFF481E4  6116              cmp     #1, r6
  FFF481E6  11                beq.s   loc_FFF481EF  ; XREF OUT: 0xFFF481EF:loc_FFF481EF
  FFF481E7  C5780307          mov.b   3[r7], 7[r8]
loc_FFF481EB:
  ; XREF IN: 0xFFF481E3(Code_Near_Jump)
  FFF481EB  C5780206          mov.b   2[r7], 6[r8]
loc_FFF481EF:
  ; XREF IN: 0xFFF481E6(Code_Near_Jump)
  FFF481EF  C5780105          mov.b   1[r7], 5[r8]
  FFF481F3  598507            movu.b  7[r8], r5
  FFF481F6  755520            cmp     #20h, r5 ; ' '
  FFF481F9  2111              bne.b   loc_FFF4820A  ; XREF OUT: 0xFFF4820A:loc_FFF4820A
  FFF481FB  F9840730          mov.b   #30h, 7[r8] ; '0'
  FFF481FF  598506            movu.b  6[r8], r5
  FFF48202  755520            cmp     #20h, r5 ; ' '
  FFF48205  1D                bne.s   loc_FFF4820A  ; XREF OUT: 0xFFF4820A:loc_FFF4820A
  FFF48206  F9840630          mov.b   #30h, 6[r8] ; '0'
loc_FFF4820A:
  ; XREF IN: 0xFFF481CD(Code_Near_Jump), 0xFFF481DF(Code_Near_Jump), 0xFFF481F9(Code_Near_Jump), 0xFFF48205(Code_Near_Jump)
  FFF4820A  598402            movu.b  2[r8], r4
  FFF4820D  755435            cmp     #35h, r4 ; '5'
  FFF48210  2A39              bgt.b   loc_FFF48249  ; XREF OUT: 0xFFF48249:loc_FFF48249
  FFF48212  5885              movu.b  [r8], r5
  FFF48214  755539            cmp     #39h, r5 ; '9'
  FFF48217  2134              bne.b   loc_FFF4824B  ; XREF OUT: 0xFFF4824B:loc_FFF4824B
  FFF48219  598501            movu.b  1[r8], r5
  FFF4821C  755530            cmp     #30h, r5 ; '0'
  FFF4821F  2A2A              bgt.b   loc_FFF48249  ; XREF OUT: 0xFFF48249:loc_FFF48249
  FFF48221  755530            cmp     #30h, r5 ; '0'
  FFF48224  2127              bne.b   loc_FFF4824B  ; XREF OUT: 0xFFF4824B:loc_FFF4824B
  FFF48226  755430            cmp     #30h, r4 ; '0'
  FFF48229  2120              bne.b   loc_FFF48249  ; XREF OUT: 0xFFF48249:loc_FFF48249
  FFF4822B  598503            movu.b  3[r8], r5
  FFF4822E  755530            cmp     #30h, r5 ; '0'
  FFF48231  2118              bne.b   loc_FFF48249  ; XREF OUT: 0xFFF48249:loc_FFF48249
  FFF48233  598505            movu.b  5[r8], r5
  FFF48236  755530            cmp     #30h, r5 ; '0'
  FFF48239  2110              bne.b   loc_FFF48249  ; XREF OUT: 0xFFF48249:loc_FFF48249
  FFF4823B  598506            movu.b  6[r8], r5
  FFF4823E  755530            cmp     #30h, r5 ; '0'
  FFF48241  18                bne.s   loc_FFF48249  ; XREF OUT: 0xFFF48249:loc_FFF48249
  FFF48242  598507            movu.b  7[r8], r5
  FFF48245  755530            cmp     #30h, r5 ; '0'
  FFF48248  13                beq.s   loc_FFF4824B  ; XREF OUT: 0xFFF4824B:loc_FFF4824B
loc_FFF48249:
  ; XREF IN: 0xFFF48210(Code_Near_Jump), 0xFFF4821F(Code_Near_Jump), 0xFFF48229(Code_Near_Jump), 0xFFF48231(Code_Near_Jump), 0xFFF48239(Code_Near_Jump), 0xFFF48241(Code_Near_Jump)
  FFF48249  6619              mov.l   #1, r9
loc_FFF4824B:
  ; XREF IN: 0xFFF48217(Code_Near_Jump), 0xFFF48224(Code_Near_Jump), 0xFFF48248(Code_Near_Jump)
  FFF4824B  621A              add     #1, r10
  FFF4824D  4BA7              add     r10, r7
  FFF4824F  5875              movu.b  [r7], r5
  FFF48251  75554E            cmp     #4Eh, r5 ; 'N'
  FFF48254  15                beq.s   loc_FFF48259  ; XREF OUT: 0xFFF48259:loc_FFF48259
  FFF48255  755553            cmp     #53h, r5 ; 'S'
  FFF48258  1D                bne.s   loc_FFF4825D  ; XREF OUT: 0xFFF4825D:loc_FFF4825D
loc_FFF48259:
  ; XREF IN: 0xFFF48254(Code_Near_Jump)
  FFF48259  C78508            mov.b   r5, 8[r8]
  FFF4825C  0B                bra.s   loc_FFF4825F  ; XREF OUT: 0xFFF4825F:loc_FFF4825F
loc_FFF4825D:
  ; XREF IN: 0xFFF48258(Code_Near_Jump)
  FFF4825D  6619              mov.l   #1, r9
loc_FFF4825F:
  ; XREF IN: 0xFFF4813F(Code_Near_Jump), 0xFFF481A5(Code_Near_Jump), 0xFFF4825C(Code_Near_Jump)
  FFF4825F  EF91              mov.l   r9, r1
  FFF48261  3F6A05            rtsd    #14h, r6-r10
