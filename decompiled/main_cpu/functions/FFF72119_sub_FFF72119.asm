; ============================================================================
; Function: sub_FFF72119
; Address:  0xFFF72119 - 0xFFF7220D (size=244 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF723F4 (sub_FFF723E2) [Code_Near_Call]
;   <- 0xFFF72661 (sub_FFF72615) [Code_Near_Call]
;   <- 0xFFF726CC (sub_FFF72615) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF72119:
  ; XREF IN: 0xFFF723F4(Code_Near_Call), 0xFFF72661(Code_Near_Call), 0xFFF726CC(Code_Near_Call)
  FFF72119  6E6D              pushm   r6-r13
  FFF7211B  7100F0            add     #-10h, sp, sp
  FFF7211E  EF4D              mov.l   r4, r13
  FFF72120  EF3A              mov.l   r3, r10
  FFF72122  EF2B              mov.l   r2, r11
  FFF72124  EF1C              mov.l   r1, r12
  FFF72126  6103              cmp     #0, r3
  FFF72128  1E                bne.s   loc_FFF7212E  ; XREF OUT: 0xFFF7212E:loc_FFF7212E
  FFF72129  EF0A              mov.l   sp, r10
  FFF7212B  F80600            mov.l   #0, 10h+var_10[sp]
loc_FFF7212E:
  ; XREF IN: 0xFFF72128(Code_Near_Jump)
  FFF7212E  EDC71E            mov.l   78h[r12], r7
  FFF72131  610B              cmp     #0, r11
  FFF72133  2A05              bgt.b   loc_FFF72138  ; XREF OUT: 0xFFF72138:loc_FFF72138
  FFF72135  38B700            bra.w   loc_FFF721EC  ; XREF OUT: 0xFFF721EC:loc_FFF721EC
loc_FFF72138:
  ; XREF IN: 0xFFF72133(Code_Near_Jump)
  FFF72138  06857B14          cmp     50h[r7].l, r11
  FFF7213C  2905              blt.b   locret_FFF72141  ; XREF OUT: 0xFFF72141:locret_FFF72141
  FFF7213E  38AE00            bra.w   loc_FFF721EC  ; XREF OUT: 0xFFF721EC:loc_FFF721EC
locret_FFF72141:
  ; XREF IN: 0xFFF7213C(Code_Near_Jump)
  FFF72141  AF75              mov.l   70h[r7], r5
  FFF72143  FDC2B4            shll    #2, r11, r4
  FFF72146  6135              cmp     #3, r5
  FFF72148  2011              beq.b   loc_FFF72159  ; XREF OUT: 0xFFF72159:loc_FFF72159
  FFF7214A  FDC1B4            shll    #1, r11, r4
  FFF7214D  6125              cmp     #2, r5
  FFF7214F  12                beq.s   loc_FFF72159  ; XREF OUT: 0xFFF72159:loc_FFF72159
  FFF72150  EFB5              mov.l   r11, r5
  FFF72152  FD748502          div     #2, r5
  FFF72156  FF24B5            add     r11, r5, r4
loc_FFF72159:
  ; XREF IN: 0xFFF72148(Code_Near_Jump), 0xFFF7214F(Code_Near_Jump)
  FFF72159  ED7625            mov.l   94h[r7], r6
  FFF7215C  AFFD              mov.l   7Ch[r7], r5
  FFF7215E  4B46              add     r4, r6
  FFF72160  EF69              mov.l   r6, r9
  FFF72162  FD6059            shlr    r5, r9
  FFF72165  6613              mov.l   #1, r3
  FFF72167  EFC1              mov.l   r12, r1
  FFF72169  EFA4              mov.l   r10, r4
  FFF7216B  EF92              mov.l   r9, r2
  FFF7216D  3948FF            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF72170  711800            add     #0, r1, r8
  FFF72173  217D              bne.b   loc_FFF721F0  ; XREF OUT: 0xFFF721F0:loc_FFF721F0
  FFF72175  ED7523            mov.l   8Ch[r7], r5
  FFF72178  EDA201            mov.l   4[r10], r2
  FFF7217B  6015              sub     #1, r5
  FFF7217D  5356              and     r5, r6
  FFF7217F  AF75              mov.l   70h[r7], r5
  FFF72181  4B62              add     r6, r2
  FFF72183  6115              cmp     #1, r5
  FFF72185  201A              beq.b   loc_FFF7219F  ; XREF OUT: 0xFFF7219F:loc_FFF7219F
  FFF72187  6614              mov.l   #1, r4
  FFF72189  6135              cmp     #3, r5
  FFF7218B  1B                bne.s   loc_FFF7218E  ; XREF OUT: 0xFFF7218E:loc_FFF7218E
  FFF7218C  6634              mov.l   #3, r4
loc_FFF7218E:
  ; XREF IN: 0xFFF7218B(Code_Near_Jump)
  FFF7218E  FF2524            add     r2, r4, r5
  FFF72191  6606              mov.l   #0, r6
loc_FFF72193:
  ; XREF IN: 0xFFF7219D(Code_Near_Jump)
  FFF72193  4725              cmp     r2, r5
  FFF72195  2345              bltu.b  loc_FFF721DA  ; XREF OUT: 0xFFF721DA:loc_FFF721DA
  FFF72197  6C86              shll    #8, r6
  FFF72199  4856              add     [r5], r6
  FFF7219B  6015              sub     #1, r5
  FFF7219D  2EF6              bra.b   loc_FFF72193  ; XREF OUT: 0xFFF72193:loc_FFF72193
loc_FFF7219F:
  ; XREF IN: 0xFFF72185(Code_Near_Jump)
  FFF7219F  6216              add     #1, r6
  FFF721A1  5823              movu.b  [r2], r3
  FFF721A3  0685A602          cmp     8[r10].l, r6
  FFF721A7  280B              bge.b   loc_FFF721B2  ; XREF OUT: 0xFFF721B2:loc_FFF721B2
  FFF721A9  B02D              movu.b  1[r2], r5
  FFF721AB  FDC857            shll    #8, r5, r7
  FFF721AE  4B37              add     r3, r7
  FFF721B0  2E1E              bra.b   loc_FFF721CE  ; XREF OUT: 0xFFF721CE:loc_FFF721CE
loc_FFF721B2:
  ; XREF IN: 0xFFF721A7(Code_Near_Jump)
  FFF721B2  EF37              mov.l   r3, r7
  FFF721B4  719201            add     #1, r9, r2
  FFF721B7  6613              mov.l   #1, r3
  FFF721B9  EFC1              mov.l   r12, r1
  FFF721BB  EFA4              mov.l   r10, r4
  FFF721BD  39F8FE            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF721C0  711800            add     #0, r1, r8
  FFF721C3  212D              bne.b   loc_FFF721F0  ; XREF OUT: 0xFFF721F0:loc_FFF721F0
  FFF721C5  EDA401            mov.l   4[r10], r4
  FFF721C8  5845              movu.b  [r4], r5
  FFF721CA  6C85              shll    #8, r5
  FFF721CC  4B57              add     r5, r7
loc_FFF721CE:
  ; XREF IN: 0xFFF721B0(Code_Near_Jump)
  FFF721CE  FD8476            shlr    #4, r7, r6
  FFF721D1  7C0B              btst    #0, r11
  FFF721D3  1F                bne.s   loc_FFF721DA  ; XREF OUT: 0xFFF721DA:loc_FFF721DA
  FFF721D4  7627FF0F          and     #0FFFh, r7
  FFF721D8  EF76              mov.l   r7, r6
loc_FFF721DA:
  ; XREF IN: 0xFFF72195(Code_Near_Jump), 0xFFF721D3(Code_Near_Jump)
  FFF721DA  470A              cmp     sp, r10
  FFF721DC  212A              bne.b   loc_FFF72206  ; XREF OUT: 0xFFF72206:loc_FFF72206
  FFF721DE  ECA5              mov.l   [r10], r5
  FFF721E0  6105              cmp     #0, r5
  FFF721E2  2024              beq.b   loc_FFF72206  ; XREF OUT: 0xFFF72206:loc_FFF72206
  FFF721E4  EFA1              mov.l   r10, r1
  FFF721E6  05075100          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
  FFF721EA  2E1C              bra.b   loc_FFF72206  ; XREF OUT: 0xFFF72206:loc_FFF72206
loc_FFF721EC:
  ; XREF IN: 0xFFF72135(Code_Near_Jump), 0xFFF7213E(Code_Near_Jump)
  FFF721EC  FB8AFDB9          mov.l   #-4603h, r8
loc_FFF721F0:
  ; XREF IN: 0xFFF72173(Code_Near_Jump), 0xFFF721C3(Code_Near_Jump)
  FFF721F0  ECA5              mov.l   [r10], r5
  FFF721F2  6105              cmp     #0, r5
  FFF721F4  17                beq.s   loc_FFF721FB  ; XREF OUT: 0xFFF721FB:loc_FFF721FB
  FFF721F5  EFA1              mov.l   r10, r1
  FFF721F7  05F65000          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF721FB:
  ; XREF IN: 0xFFF721F4(Code_Near_Jump)
  FFF721FB  F8D2FFFFFF7F      mov.l   #7FFFFFFFh, [r13]
  FFF72201  EF81              mov.l   r8, r1
  FFF72203  3F6D0C            rtsd    #30h, r6-r13 ; '0'
loc_FFF72206:
  ; XREF IN: 0xFFF721DC(Code_Near_Jump), 0xFFF721E2(Code_Near_Jump), 0xFFF721EA(Code_Near_Jump)
  FFF72206  E3D6              mov.l   r6, [r13]
  FFF72208  6601              mov.l   #0, r1
  FFF7220A  3F6D0C            rtsd    #30h, r6-r13
