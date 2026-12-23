; ============================================================================
; Function: sub_FFF6408C
; Address:  0xFFF6408C - 0xFFF64167 (size=219 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63DFF (sub_FFF63D4F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF62F42 (sub_FFF62F42) [Code_Near_Call]
;   -> 0xFFF643D1 (sub_FFF643D1) [Code_Near_Call]
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF6408C:
  ; XREF IN: 0xFFF63DFF(Code_Near_Call)
  FFF6408C  6E6C              pushm   r6-r12
  FFF6408E  FBC214180000      mov.l   #byte_1814, r12  ; XREF OUT: 0x00001814:byte_1814
  FFF64094  EF4B              mov.l   r4, r11
  FFF64096  ECC4              mov.l   [r12], r4
  FFF64098  EF39              mov.l   r3, r9
  FFF6409A  5945B9            movu.b  0B9h[r4], r5
  FFF6409D  EF27              mov.l   r2, r7
  FFF6409F  EF1A              mov.l   r1, r10
  FFF640A1  6105              cmp     #0, r5
  FFF640A3  3BC100            bne.w   loc_FFF64164  ; XREF OUT: 0xFFF64164:loc_FFF64164
  FFF640A6  FB4228190000      mov.l   #byte_1928, r4  ; XREF OUT: 0x00001928:byte_1928
  FFF640AC  EC46              mov.l   [r4], r6
  FFF640AE  6608              mov.l   #0, r8
  FFF640B0  E376              mov.l   r6, [r7]
  FFF640B2  EC94              mov.l   [r9], r4
  FFF640B4  FF2546            add     r4, r6, r5
  FFF640B7  740510FFFF7F      cmp     #7FFFFF10h, r5
  FFF640BD  250E              bleu.b  loc_FFF640CB  ; XREF OUT: 0xFFF640CB:loc_FFF640CB
  FFF640BF  FB6210FFFF7F      mov.l   #7FFFFF10h, r6
  FFF640C5  4346              sub     r4, r6
  FFF640C7  E376              mov.l   r6, [r7]
  FFF640C9  6618              mov.l   #1, r8
loc_FFF640CB:
  ; XREF IN: 0xFFF640BD(Code_Near_Jump)
  FFF640CB  FB5224190000      mov.l   #byte_1924, r5  ; XREF OUT: 0x00001924:byte_1924
  FFF640D1  EC52              mov.l   [r5], r2
  FFF640D3  EFA1              mov.l   r10, r1
  FFF640D5  EF73              mov.l   r7, r3
  FFF640D7  396BEE            bsr.w   sub_FFF62F42  ; XREF OUT: 0xFFF62F42:sub_FFF62F42
  FFF640DA  C3B1              mov.b   r1, [r11]
  FFF640DC  7501F9            cmp     #-7, r1
  FFF640DF  1D                bne.s   loc_FFF640E4  ; XREF OUT: 0xFFF640E4:loc_FFF640E4
  FFF640E0  F87600            mov.l   #0, [r7]
  FFF640E3  0D                bra.s   loc_FFF640E8  ; XREF OUT: 0xFFF640E8:loc_FFF640E8
loc_FFF640E4:
  ; XREF IN: 0xFFF640DF(Code_Near_Jump)
  FFF640E4  6101              cmp     #0, r1
  FFF640E6  2176              bne.b   loc_FFF6415C  ; XREF OUT: 0xFFF6415C:loc_FFF6415C
loc_FFF640E8:
  ; XREF IN: 0xFFF640E3(Code_Near_Jump)
  FFF640E8  AA0C              mov.l   arg_4[sp], r4
  FFF640EA  EC45              mov.l   [r4], r5
  FFF640EC  068875            add     [r7].l, r5
  FFF640EF  E345              mov.l   r5, [r4]
  FFF640F1  EC95              mov.l   [r9], r5
  FFF640F3  068875            add     [r7].l, r5
  FFF640F6  E395              mov.l   r5, [r9]
  FFF640F8  068476            cmp     [r7].l, r6
  FFF640FB  2024              beq.b   loc_FFF6411F  ; XREF OUT: 0xFFF6411F:loc_FFF6411F
  FFF640FD  EC45              mov.l   [r4], r5
  FFF640FF  EFA1              mov.l   r10, r1
  FFF64101  725512FF          add     #-0EEh, r5, r5
  FFF64105  E345              mov.l   r5, [r4]
  FFF64107  EC95              mov.l   [r9], r5
  FFF64109  725212FF          add     #-0EEh, r5, r2
  FFF6410D  E392              mov.l   r2, [r9]
  FFF6410F  39C202            bsr.w   sub_FFF643D1  ; XREF OUT: 0xFFF643D1:sub_FFF643D1
  FFF64112  C3B1              mov.b   r1, [r11]
  FFF64114  6101              cmp     #0, r1
  FFF64116  2146              bne.b   loc_FFF6415C  ; XREF OUT: 0xFFF6415C:loc_FFF6415C
  FFF64118  ECC5              mov.l   [r12], r5
  FFF6411A  F954B902          mov.b   #2, 0B9h[r5]
  FFF6411E  0A                bra.s   loc_FFF64128  ; XREF OUT: 0xFFF64128:loc_FFF64128
loc_FFF6411F:
  ; XREF IN: 0xFFF640FB(Code_Near_Jump)
  FFF6411F  6108              cmp     #0, r8
  FFF64121  17                beq.s   loc_FFF64128  ; XREF OUT: 0xFFF64128:loc_FFF64128
  FFF64122  ECC5              mov.l   [r12], r5
  FFF64124  F954B901          mov.b   #1, 0B9h[r5]
loc_FFF64128:
  ; XREF IN: 0xFFF6411E(Code_Near_Jump), 0xFFF64121(Code_Near_Jump)
  FFF64128  FB420D1A0100      mov.l   #byte_11A0D, r4  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF6412E  5845              movu.b  [r4], r5
  FFF64130  6105              cmp     #0, r5
  FFF64132  15                beq.s   loc_FFF64137  ; XREF OUT: 0xFFF64137:loc_FFF64137
  FFF64133  6135              cmp     #3, r5
  FFF64135  212F              bne.b   loc_FFF64164  ; XREF OUT: 0xFFF64164:loc_FFF64164
loc_FFF64137:
  ; XREF IN: 0xFFF64132(Code_Near_Jump)
  FFF64137  FB521C78F8FF      mov.l   #unk_FFF8781C, r5  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF6413D  AA59              mov.l   24h[r5], r1
  FFF6413F  FB3299180100      mov.l   #byte_11899, r3  ; XREF OUT: 0x00011899:byte_11899
  FFF64145  6612              mov.l   #1, r2
  FFF64147  05761100          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
  FFF6414B  FB521C78F8FF      mov.l   #unk_FFF8781C, r5  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF64151  6603              mov.l   #0, r3
  FFF64153  AAD1              mov.l   28h[r5], r1
  FFF64155  EF32              mov.l   r3, r2
  FFF64157  05661100          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
  FFF6415B  09                bra.s   loc_FFF64164  ; XREF OUT: 0xFFF64164:loc_FFF64164
loc_FFF6415C:
  ; XREF IN: 0xFFF640E6(Code_Near_Jump), 0xFFF64116(Code_Near_Jump)
  FFF6415C  AA05              mov.l   arg_0[sp], r5
  FFF6415E  F85401            mov.b   #1, [r5]
  FFF64161  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF64164:
  ; XREF IN: 0xFFF640A3(Code_Near_Jump), 0xFFF64135(Code_Near_Jump), 0xFFF6415B(Code_Near_Jump)
  FFF64164  3F6C07            rtsd    #1Ch, r6-r12
