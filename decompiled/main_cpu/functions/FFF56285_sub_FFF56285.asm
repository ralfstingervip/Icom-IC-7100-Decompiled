; ============================================================================
; Function: sub_FFF56285
; Address:  0xFFF56285 - 0xFFF56295 (size=391 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF2FA6D (sub_FFF2FA3C) [Code_Near_Call]
;   <- 0xFFF334DA (sub_FFF33411) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF55E94 (sub_FFF55E94) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF56285..0xFFF56295 ---
sub_FFF56285:
  ; XREF IN: 0xFFF2FA6D(Code_Near_Call), 0xFFF334DA(Code_Near_Call)
  FFF56285  5B33              movu.b  r3, r3
  FFF56287  5B44              movu.b  r4, r4
  FFF56289  6103              cmp     #0, r3
  FFF5628B  1D                bne.s   loc_FFF56290  ; XREF OUT: 0xFFF56290:loc_FFF56290
  FFF5628C  EF43              mov.l   r4, r3
  FFF5628E  2E8F              bra.b   loc_FFF5621D  ; XREF OUT: 0xFFF5621D:loc_FFF5621D
loc_FFF56290:
  ; XREF IN: 0xFFF5628B(Code_Near_Jump)
  FFF56290  EF43              mov.l   r4, r3
  FFF56292  387CFE            bra.w   loc_FFF5610E  ; XREF OUT: 0xFFF5610E:loc_FFF5610E
; --- Chunk 0xFFF5610E..0xFFF56285 ---
loc_FFF5610E:
  ; XREF IN: 0xFFF56292(Code_Near_Jump)
  FFF5610E  6E68              pushm   r6-r8
  FFF56110  60C0              sub     #0Ch, sp
  FFF56112  5B33              movu.b  r3, r3
  FFF56114  EF28              mov.l   r2, r8
  FFF56116  EF17              mov.l   r1, r7
  FFF56118  6103              cmp     #0, r3
  FFF5611A  3BEB00            bne.w   loc_FFF56205  ; XREF OUT: 0xFFF56205:loc_FFF56205
  FFF5611D  C587090A          mov.b   9[r8], 0Ah[r7]
  FFF56121  718205            add     #5, r8, r2
  FFF56124  710105            add     #18h+var_13, sp, r1
  FFF56127  396DFD            bsr.w   sub_FFF55E94  ; XREF OUT: 0xFFF55E94:sub_FFF55E94
  FFF5612A  6101              cmp     #0, r1
  FFF5612C  3A9700            beq.w   loc_FFF561C3  ; XREF OUT: 0xFFF561C3:loc_FFF561C3
  FFF5612F  598503            movu.b  3[r8], r5
  FFF56132  6606              mov.l   #0, r6
  FFF56134  7151D0            add     #-30h, r5, r1
  FFF56137  598504            movu.b  4[r8], r5
  FFF5613A  63A1              mul     #0Ah, r1
  FFF5613C  7155D0            add     #-30h, r5, r5
  FFF5613F  4B51              add     r5, r1
  FFF56141  6211              add     #1, r1
  FFF56143  5B11              movu.b  r1, r1
  FFF56145  75513B            cmp     #3Bh, r1 ; ';'
  FFF56148  2B06              ble.b   loc_FFF5614E  ; XREF OUT: 0xFFF5614E:loc_FFF5614E
  FFF5614A  6601              mov.l   #0, r1
  FFF5614C  6616              mov.l   #1, r6
loc_FFF5614E:
  ; XREF IN: 0xFFF56148(Code_Near_Jump)
  FFF5614E  057B48FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF56152  FD8415            shlr    #4, r1, r5
  FFF56155  715530            add     #30h, r5, r5 ; '0'
  FFF56158  64F1              and     #0Fh, r1
  FFF5615A  808D              mov.b   r5, 18h+var_15[sp]
  FFF5615C  711530            add     #30h, r1, r5 ; '0'
  FFF5615F  8105              mov.b   r5, 18h+var_14[sp]
  FFF56161  6106              cmp     #0, r6
  FFF56163  2057              beq.b   loc_FFF561BA  ; XREF OUT: 0xFFF561BA:loc_FFF561BA
  FFF56165  5885              movu.b  [r8], r5
  FFF56167  7152D0            add     #-30h, r5, r2
  FFF5616A  598501            movu.b  1[r8], r5
  FFF5616D  751264            mul     #64h, r2 ; 'd'
  FFF56170  7154D0            add     #-30h, r5, r4
  FFF56173  598502            movu.b  2[r8], r5
  FFF56176  63A4              mul     #0Ah, r4
  FFF56178  4B42              add     r4, r2
  FFF5617A  7155D0            add     #-30h, r5, r5
  FFF5617D  4B52              add     r5, r2
  FFF5617F  6212              add     #1, r2
  FFF56181  5F22              movu.w  r2, r2
  FFF56183  7552B4            cmp     #-4Ch, r2
  FFF56186  2311              bltu.b  loc_FFF56197  ; XREF OUT: 0xFFF56197:loc_FFF56197
  FFF56188  754530            mov.l   #30h, r5 ; '0'
  FFF5618B  808D              mov.b   r5, 18h+var_15[sp]
  FFF5618D  F909023030        mov.w   #3030h, 18h+var_14[sp]
  FFF56192  8185              mov.b   r5, 18h+var_12[sp]
  FFF56194  7542B4            mov.l   #-4Ch, r2
loc_FFF56197:
  ; XREF IN: 0xFFF56186(Code_Near_Jump)
  FFF56197  710108            add     #18h+var_10, sp, r1
  FFF5619A  054848FC          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF5619E  B204              movu.b  18h+var_10[sp], r4
  FFF561A0  64F4              and     #0Fh, r4
  FFF561A2  714530            add     #30h, r4, r5 ; '0'
  FFF561A5  B20C              movu.b  18h+var_F[sp], r4
  FFF561A7  C305              mov.b   r5, 18h+var_18[sp]
  FFF561A9  FD8445            shlr    #4, r4, r5
  FFF561AC  715530            add     #30h, r5, r5 ; '0'
  FFF561AF  64F4              and     #0Fh, r4
  FFF561B1  800D              mov.b   r5, 18h+var_17[sp]
  FFF561B3  714530            add     #30h, r4, r5 ; '0'
  FFF561B6  8085              mov.b   r5, 18h+var_16[sp]
  FFF561B8  2E13              bra.b   loc_FFF561CB  ; XREF OUT: 0xFFF561CB:loc_FFF561CB
loc_FFF561BA:
  ; XREF IN: 0xFFF56163(Code_Near_Jump)
  FFF561BA  EF01              mov.l   sp, r1
  FFF561BC  6633              mov.l   #3, r3
  FFF561BE  EF82              mov.l   r8, r2
  FFF561C0  7F8F              smovf
  FFF561C2  09                bra.s   loc_FFF561CB  ; XREF OUT: 0xFFF561CB:loc_FFF561CB
loc_FFF561C3:
  ; XREF IN: 0xFFF5612C(Code_Near_Jump)
  FFF561C3  EF01              mov.l   sp, r1
  FFF561C5  6653              mov.l   #5, r3
  FFF561C7  EF82              mov.l   r8, r2
  FFF561C9  7F8F              smovf
loc_FFF561CB:
  ; XREF IN: 0xFFF561B8(Code_Near_Jump), 0xFFF561C2(Code_Near_Jump)
  FFF561CB  C007              mov.b   18h+var_18[sp], [r7]
  FFF561CD  C5070101          mov.b   18h+var_17[sp], 1[r7]
  FFF561D1  C5070202          mov.b   18h+var_16[sp], 2[r7]
  FFF561D5  6623              mov.l   #2, r3
  FFF561D7  EF74              mov.l   r7, r4
  FFF561D9  754220            mov.l   #20h, r2 ; ' '
loc_FFF561DC:
  ; XREF IN: 0xFFF561E7(Code_Near_Jump)
  FFF561DC  5845              movu.b  [r4], r5
  FFF561DE  755530            cmp     #30h, r5 ; '0'
  FFF561E1  18                bne.s   loc_FFF561E9  ; XREF OUT: 0xFFF561E9:loc_FFF561E9
  FFF561E2  FD2042            mov.b   r2, [r4+]
  FFF561E5  6013              sub     #1, r3
  FFF561E7  21F5              bne.b   loc_FFF561DC  ; XREF OUT: 0xFFF561DC:loc_FFF561DC
loc_FFF561E9:
  ; XREF IN: 0xFFF561E1(Code_Near_Jump)
  FFF561E9  3C73E0            mov.b   #-20h, 3[r7]
  FFF561EC  C5070304          mov.b   18h+var_15[sp], 4[r7]
  FFF561F0  C5070405          mov.b   18h+var_14[sp], 5[r7]
  FFF561F4  3C76E1            mov.b   #-1Fh, 6[r7]
  FFF561F7  C5070507          mov.b   18h+var_13[sp], 7[r7]
  FFF561FB  C5070608          mov.b   18h+var_12[sp], 8[r7]
  FFF561FF  3C79E2            mov.b   #-1Eh, 9[r7]
  FFF56202  3F6806            rtsd    #18h, r6-r8
loc_FFF56205:
  ; XREF IN: 0xFFF5611A(Code_Near_Jump)
  FFF56205  F872E02D2D2D      mov.l   #2D2D2DE0h, [r7]
  FFF5620B  F972012DE12D2D    mov.l   #2D2DE12Dh, 4[r7]
  FFF56212  F97904E22D        mov.w   #2DE2h, 8[r7]
  FFF56217  3C7A2D            mov.b   #2Dh, 0Ah[r7] ; '-'
  FFF5621A  3F6806            rtsd    #18h, r6-r8
loc_FFF5621D:
  ; XREF IN: 0xFFF5628E(Code_Near_Jump)
  FFF5621D  7EA6              push.l  r6
  FFF5621F  6080              sub     #8, sp
  FFF56221  5B33              movu.b  r3, r3
  FFF56223  EF16              mov.l   r1, r6
  FFF56225  6103              cmp     #0, r3
  FFF56227  2146              bne.b   loc_FFF5626D  ; XREF OUT: 0xFFF5626D:loc_FFF5626D
  FFF56229  C526090A          mov.b   9[r2], 0Ah[r6]
  FFF5622D  EF01              mov.l   sp, r1
  FFF5622F  6673              mov.l   #7, r3
  FFF56231  7F8F              smovf
  FFF56233  6623              mov.l   #2, r3
  FFF56235  C006              mov.b   24h+var_24[sp], [r6]
  FFF56237  C5060101          mov.b   24h+var_23[sp], 1[r6]
  FFF5623B  C5060202          mov.b   24h+var_22[sp], 2[r6]
  FFF5623F  754220            mov.l   #20h, r2 ; ' '
  FFF56242  EF64              mov.l   r6, r4
loc_FFF56244:
  ; XREF IN: 0xFFF5624F(Code_Near_Jump)
  FFF56244  5845              movu.b  [r4], r5
  FFF56246  755530            cmp     #30h, r5 ; '0'
  FFF56249  18                bne.s   loc_FFF56251  ; XREF OUT: 0xFFF56251:loc_FFF56251
  FFF5624A  FD2042            mov.b   r2, [r4+]
  FFF5624D  6013              sub     #1, r3
  FFF5624F  21F5              bne.b   loc_FFF56244  ; XREF OUT: 0xFFF56244:loc_FFF56244
loc_FFF56251:
  ; XREF IN: 0xFFF56249(Code_Near_Jump)
  FFF56251  3C63E0            mov.b   #-20h, 3[r6]
  FFF56254  C5060304          mov.b   24h+var_21[sp], 4[r6]
  FFF56258  C5060405          mov.b   24h+var_20[sp], 5[r6]
  FFF5625C  3C662E            mov.b   #2Eh, 6[r6] ; '.'
  FFF5625F  C5060507          mov.b   24h+var_1F[sp], 7[r6]
  FFF56263  C5060608          mov.b   24h+var_1E[sp], 8[r6]
  FFF56267  3C69E1            mov.b   #-1Fh, 9[r6]
  FFF5626A  3F6603            rtsd    #0Ch, r6-r6
loc_FFF5626D:
  ; XREF IN: 0xFFF56227(Code_Near_Jump)
  FFF5626D  F862E02D2D2D      mov.l   #2D2D2DE0h, [r6]
  FFF56273  F962012D2E2D2D    mov.l   #2D2D2E2Dh, 4[r6]
  FFF5627A  F96904E12D        mov.w   #2DE1h, 8[r6]
  FFF5627F  3C6A2D            mov.b   #2Dh, 0Ah[r6] ; '-'
  FFF56282  3F6603            rtsd    #0Ch, r6-r6
