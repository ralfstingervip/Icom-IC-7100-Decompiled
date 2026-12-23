; ============================================================================
; Function: sub_FFF3642E
; Address:  0xFFF3642E - 0xFFF364CE (size=160 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF363A9 (sub_FFF363A5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36404 (sub_FFF36404) [Code_Near_Call]
; ============================================================================

sub_FFF3642E:
  ; XREF IN: 0xFFF363A9(Code_Near_Call)
  FFF3642E  7EA6              push.l  r6
  FFF36430  60C0              sub     #0Ch, sp
  FFF36432  FB32CAB10000      mov.l   #byte_B1CA, r3  ; XREF OUT: 0x0000B1CA:byte_B1CA
  FFF36438  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3643E  EF16              mov.l   r1, r6
  FFF36440  C030              mov.b   [r3], 0Ch+var_C[sp]
  FFF36442  F452              btst    #2, [r5].b
  FFF36444  201B              beq.b   loc_FFF3645F  ; XREF OUT: 0xFFF3645F:loc_FFF3645F
  FFF36446  FB4250340000      mov.l   #byte_3450, r4  ; XREF OUT: 0x00003450:byte_3450
  FFF3644C  B24D              movu.b  9[r4], r5
  FFF3644E  6105              cmp     #0, r5
  FFF36450  200F              beq.b   loc_FFF3645F  ; XREF OUT: 0xFFF3645F:loc_FFF3645F
  FFF36452  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF36458  3C5100            mov.b   #0, 1[r5]
  FFF3645B  F00F              bclr    #7, [sp].b
  FFF3645D  2E14              bra.b   loc_FFF36471  ; XREF OUT: 0xFFF36471:loc_FFF36471
loc_FFF3645F:
  ; XREF IN: 0xFFF36444(Code_Near_Jump), 0xFFF36450(Code_Near_Jump)
  FFF3645F  F407              btst    #7, [sp].b
  FFF36461  2110              bne.b   loc_FFF36471  ; XREF OUT: 0xFFF36471:loc_FFF36471
  FFF36463  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF36469  B04D              movu.b  1[r4], r5
  FFF3646B  61F5              cmp     #0Fh, r5
  FFF3646D  2904              blt.b   loc_FFF36471  ; XREF OUT: 0xFFF36471:loc_FFF36471
  FFF3646F  F007              bset    #7, [sp].b
loc_FFF36471:
  ; XREF IN: 0xFFF3645D(Code_Near_Jump), 0xFFF36461(Code_Near_Jump), 0xFFF3646D(Code_Near_Jump)
  FFF36471  3993FF            bsr.w   sub_FFF36404  ; XREF OUT: 0xFFF36404:sub_FFF36404
  FFF36474  FB3294070000      mov.l   #byte_794, r3  ; XREF OUT: 0x00000794:byte_794
  FFF3647A  5835              movu.b  [r3], r5
  FFF3647C  5B14              movu.b  r1, r4
  FFF3647E  8201              mov.b   r1, 0Ch+var_4[sp]
  FFF36480  8105              mov.b   r5, 0Ch+var_8[sp]
  FFF36482  4754              cmp     r5, r4
  FFF36484  2021              beq.b   loc_FFF364A5  ; XREF OUT: 0xFFF364A5:loc_FFF364A5
  FFF36486  5B66              movu.b  r6, r6
  FFF36488  6106              cmp     #0, r6
  FFF3648A  211D              bne.b   loc_FFF364A7  ; XREF OUT: 0xFFF364A7:loc_FFF364A7
  FFF3648C  F407              btst    #7, [sp].b
  FFF3648E  19                bne.s   loc_FFF36497  ; XREF OUT: 0xFFF36497:loc_FFF36497
  FFF3648F  F006              bset    #6, [sp].b
  FFF36491  E5000102          mov.l   0Ch+var_8[sp], 0Ch+var_4[sp]
  FFF36495  2E12              bra.b   loc_FFF364A7  ; XREF OUT: 0xFFF364A7:loc_FFF364A7
loc_FFF36497:
  ; XREF IN: 0xFFF3648E(Code_Near_Jump)
  FFF36497  F00E              bclr    #6, [sp].b
  FFF36499  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF3649F  F005              bset    #5, [sp].b
  FFF364A1  3C5100            mov.b   #0, 1[r5]
  FFF364A4  0B                bra.s   loc_FFF364A7  ; XREF OUT: 0xFFF364A7:loc_FFF364A7
loc_FFF364A5:
  ; XREF IN: 0xFFF36484(Code_Near_Jump)
  FFF364A5  F00E              bclr    #6, [sp].b
loc_FFF364A7:
  ; XREF IN: 0xFFF3648A(Code_Near_Jump), 0xFFF36495(Code_Near_Jump), 0xFFF364A4(Code_Near_Jump)
  FFF364A7  FB42CCB10000      mov.l   #byte_B1CC, r4  ; XREF OUT: 0x0000B1CC:byte_B1CC
  FFF364AD  C10408            mov.b   0Ch+var_4[sp], [r4]
  FFF364B0  F405              btst    #5, [sp].b
  FFF364B2  2011              beq.b   loc_FFF364C3  ; XREF OUT: 0xFFF364C3:loc_FFF364C3
  FFF364B4  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF364BA  B04D              movu.b  1[r4], r5
  FFF364BC  755514            cmp     #14h, r5
  FFF364BF  2904              blt.b   loc_FFF364C3  ; XREF OUT: 0xFFF364C3:loc_FFF364C3
  FFF364C1  F00D              bclr    #5, [sp].b
loc_FFF364C3:
  ; XREF IN: 0xFFF364B2(Code_Near_Jump), 0xFFF364BF(Code_Near_Jump)
  FFF364C3  FB32CAB10000      mov.l   #byte_B1CA, r3  ; XREF OUT: 0x0000B1CA:byte_B1CA
  FFF364C9  C003              mov.b   0Ch+var_C[sp], [r3]
  FFF364CB  3F6604            rtsd    #10h, r6-r6
