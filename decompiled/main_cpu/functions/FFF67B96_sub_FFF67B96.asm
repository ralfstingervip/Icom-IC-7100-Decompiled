; ============================================================================
; Function: sub_FFF67B96
; Address:  0xFFF67B96 - 0xFFF680B6 (size=1312 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6812C (sub_FFF680B6) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF64437 (sub_FFF64437) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF67752 (sub_FFF67752) [Code_Near_Call]
;   -> 0xFFF64495 (sub_FFF64495) [Code_Near_Call]
;   -> 0xFFF685EB (sub_FFF685EB) [Code_Near_Call]
;   -> 0xFFF13E6E (sub_FFF13E6E) [Code_Near_Call]
;   -> 0xFFF13E78 (sub_FFF13E78) [Code_Near_Call]
;   -> 0xFFF645F8 (sub_FFF645F8) [Code_Near_Call]
;   -> 0xFFF67763 (sub_FFF67763) [Code_Near_Call]
;   -> 0xFFF64697 (sub_FFF64697) [Code_Near_Call]
;   -> 0xFFF64551 (sub_FFF64551) [Code_Near_Call]
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF64542 (sub_FFF64542) [Code_Near_Call]
; ============================================================================

sub_FFF67B96:
  ; XREF IN: 0xFFF6812C(Code_Near_Call)
  FFF67B96  6E6C              pushm   r6-r12
  FFF67B98  60C0              sub     #0Ch, sp
  FFF67B9A  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67BA0  5865              movu.b  [r6], r5
  FFF67BA2  6115              cmp     #1, r5
  FFF67BA4  2022              beq.b   loc_FFF67BC6  ; XREF OUT: 0xFFF67BC6:loc_FFF67BC6
  FFF67BA6  6125              cmp     #2, r5
  FFF67BA8  2058              beq.b   loc_FFF67C00  ; XREF OUT: 0xFFF67C00:loc_FFF67C00
  FFF67BAA  6135              cmp     #3, r5
  FFF67BAC  3A4701            beq.w   loc_FFF67CF3  ; XREF OUT: 0xFFF67CF3:loc_FFF67CF3
  FFF67BAF  6145              cmp     #4, r5
  FFF67BB1  3A7C01            beq.w   loc_FFF67D2D  ; XREF OUT: 0xFFF67D2D:loc_FFF67D2D
  FFF67BB4  6155              cmp     #5, r5
  FFF67BB6  3A5302            beq.w   loc_FFF67E09  ; XREF OUT: 0xFFF67E09:loc_FFF67E09
  FFF67BB9  6165              cmp     #6, r5
  FFF67BBB  3A7C04            beq.w   loc_FFF68037  ; XREF OUT: 0xFFF68037:loc_FFF68037
  FFF67BBE  6175              cmp     #7, r5
  FFF67BC0  3A9D04            beq.w   loc_FFF6805D  ; XREF OUT: 0xFFF6805D:loc_FFF6805D
  FFF67BC3  38F004            bra.w   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
loc_FFF67BC6:
  ; XREF IN: 0xFFF67BA4(Code_Near_Jump)
  FFF67BC6  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67BCC  D5660103          mov.w   2[r6], 6[r6]
  FFF67BD0  05B83800          bsr.a   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF67BD4  EF12              mov.l   r1, r2
  FFF67BD6  FB32BE1A0000      mov.l   #byte_1ABE, r3  ; XREF OUT: 0x00001ABE:byte_1ABE
  FFF67BDC  FB12AF1B0100      mov.l   #byte_11BAF, r1  ; XREF OUT: 0x00011BAF:byte_11BAF
  FFF67BE2  6614              mov.l   #1, r4
  FFF67BE4  0553C8FF          bsr.a   sub_FFF64437  ; XREF OUT: 0xFFF64437:sub_FFF64437
  FFF67BE8  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67BEE  5865              movu.b  [r6], r5
  FFF67BF0  FB321A1C0100      mov.l   #byte_11C1A, r3  ; XREF OUT: 0x00011C1A:byte_11C1A
  FFF67BF6  6215              add     #1, r5
  FFF67BF8  C365              mov.b   r5, [r6]
  FFF67BFA  F83401            mov.b   #1, [r3]
  FFF67BFD  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF67C00:
  ; XREF IN: 0xFFF67BA8(Code_Near_Jump)
  FFF67C00  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67C06  B8ED              movu.w  6[r6], r5
  FFF67C08  906D              mov.w   r5, 2[r6]
  FFF67C0A  7705FFFF00        cmp     #0FFFFh, r5
  FFF67C0F  3BAF00            bne.w   loc_FFF67CBE  ; XREF OUT: 0xFFF67CBE:loc_FFF67CBE
  FFF67C12  FB42D81A0100      mov.l   #byte_11AD8, r4  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF67C18  F447              btst    #7, [r4].b
  FFF67C1A  213B              bne.b   loc_FFF67C55  ; XREF OUT: 0xFFF67C55:loc_FFF67C55
  FFF67C1C  B8E3              movu.w  4[r6], r3
  FFF67C1E  7703FFFF00        cmp     #0FFFFh, r3
  FFF67C23  2026              beq.b   loc_FFF67C49  ; XREF OUT: 0xFFF67C49:loc_FFF67C49
  FFF67C25  F16A18            bclr    #2, 18h[r6].b
  FFF67C28  906B              mov.w   r3, 2[r6]
  FFF67C2A  F96902FFFF        mov.w   #-1, 4[r6]
  FFF67C2F  F16B18            bclr    #3, 18h[r6].b
  FFF67C32  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67C38  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67C3E  F86407            mov.b   #7, [r6]
  FFF67C41  F82400            mov.b   #0, [r2]
  FFF67C44  F046              bset    #6, [r4].b
  FFF67C46  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF67C49:
  ; XREF IN: 0xFFF67C23(Code_Near_Jump)
  FFF67C49  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67C4F  F15718            bset    #7, 18h[r5].b
  FFF67C52  38D903            bra.w   loc_FFF6802B  ; XREF OUT: 0xFFF6802B:loc_FFF6802B
loc_FFF67C55:
  ; XREF IN: 0xFFF67C1A(Code_Near_Jump)
  FFF67C55  F446              btst    #6, [r4].b
  FFF67C57  3AD403            beq.w   loc_FFF6802B  ; XREF OUT: 0xFFF6802B:loc_FFF6802B
  FFF67C5A  B06D              movu.b  1[r6], r5
  FFF67C5C  6115              cmp     #1, r5
  FFF67C5E  200D              beq.b   loc_FFF67C6B  ; XREF OUT: 0xFFF67C6B:loc_FFF67C6B
  FFF67C60  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67C66  F82401            mov.b   #1, [r2]
  FFF67C69  2E3A              bra.b   loc_FFF67CA3  ; XREF OUT: 0xFFF67CA3:loc_FFF67CA3
loc_FFF67C6B:
  ; XREF IN: 0xFFF67C5E(Code_Near_Jump)
  FFF67C6B  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67C71  F55218            btst    #2, 18h[r5].b
  FFF67C74  201A              beq.b   loc_FFF67C8E  ; XREF OUT: 0xFFF67C8E:loc_FFF67C8E
  FFF67C76  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF67C7C  F056              bset    #6, [r5].b
  FFF67C7E  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67C84  F054              bset    #4, [r5].b
  FFF67C86  F82401            mov.b   #1, [r2]
  FFF67C89  3C6102            mov.b   #2, 1[r6]
  FFF67C8C  2E17              bra.b   loc_FFF67CA3  ; XREF OUT: 0xFFF67CA3:loc_FFF67CA3
loc_FFF67C8E:
  ; XREF IN: 0xFFF67C74(Code_Near_Jump)
  FFF67C8E  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67C94  F86401            mov.b   #1, [r6]
  FFF67C97  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67C9D  3E6400            mov.l   #0, 10h[r6]
  FFF67CA0  F15218            bset    #2, 18h[r5].b
loc_FFF67CA3:
  ; XREF IN: 0xFFF67C69(Code_Near_Jump), 0xFFF67C8C(Code_Near_Jump)
  FFF67CA3  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67CA9  B8E5              movu.w  4[r6], r5
  FFF67CAB  F04E              bclr    #6, [r4].b
  FFF67CAD  FB32D81A0000      mov.l   #byte_1AD8, r3  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67CB3  906D              mov.w   r5, 2[r6]
  FFF67CB5  92BD              mov.w   r5, 16h[r3]
  FFF67CB7  055161FE          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF67CBB  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF67CBE:
  ; XREF IN: 0xFFF67C0F(Code_Near_Jump)
  FFF67CBE  FB52941B0000      mov.l   #byte_1B94, r5  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67CC4  D050              mov.w   [r5], 0Ch+var_C[sp]
  FFF67CC6  EF01              mov.l   sp, r1
  FFF67CC8  6632              mov.l   #3, r2
  FFF67CCA  3988FA            bsr.w   sub_FFF67752  ; XREF OUT: 0xFFF67752:sub_FFF67752
  FFF67CCD  5C04              movu.w  0Ch+var_C[sp], r4
  FFF67CCF  FB62941B0000      mov.l   #byte_1B94, r6  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67CD5  06C56401          cmp     2[r6].uw, r4
  FFF67CD9  210E              bne.b   loc_FFF67CE7  ; XREF OUT: 0xFFF67CE7:loc_FFF67CE7
  FFF67CDB  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67CE1  F84400            mov.b   #0, [r4]
  FFF67CE4  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF67CE7:
  ; XREF IN: 0xFFF67CD9(Code_Near_Jump)
  FFF67CE7  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67CED  5865              movu.b  [r6], r5
  FFF67CEF  6215              add     #1, r5
  FFF67CF1  C365              mov.b   r5, [r6]
loc_FFF67CF3:
  ; XREF IN: 0xFFF67BAC(Code_Near_Jump)
  FFF67CF3  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67CF9  A96D              mov.l   14h[r6], r5
  FFF67CFB  6C45              shll    #4, r5
  FFF67CFD  7EA5              push.l  r5
  FFF67CFF  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67D05  A964              mov.l   10h[r6], r4
  FFF67D07  5C75              movu.w  [r7], r5
  FFF67D09  7614A000          mul     #0A0h, r4
  FFF67D0D  FB32B01B0000      mov.l   #byte_1BB0, r3  ; XREF OUT: 0x00001BB0:byte_1BB0
  FFF67D13  7615C000          mul     #0C0h, r5
  FFF67D17  B86A              movu.w  2[r6], r2
  FFF67D19  4B53              add     r5, r3
  FFF67D1B  FB12AF1B0100      mov.l   #byte_11BAF, r1  ; XREF OUT: 0x00011BAF:byte_11BAF
  FFF67D21  0574C7FF          bsr.a   sub_FFF64495  ; XREF OUT: 0xFFF64495:sub_FFF64495
  FFF67D25  6240              add     #4, sp
  FFF67D27  3E6200            mov.l   #0, 8[r6]
  FFF67D2A  386602            bra.w   loc_FFF67F90  ; XREF OUT: 0xFFF67F90:loc_FFF67F90
loc_FFF67D2D:
  ; XREF IN: 0xFFF67BB1(Code_Near_Jump)
  FFF67D2D  FB62941B0000      mov.l   #byte_1B94, r6  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67D33  5C63              movu.w  [r6], r3
  FFF67D35  FB42AC1B0000      mov.l   #byte_1BAC, r4  ; XREF OUT: 0x00001BAC:byte_1BAC
  FFF67D3B  EF35              mov.l   r3, r5
  FFF67D3D  7615C000          mul     #0C0h, r5
  FFF67D41  4B54              add     r5, r4
  FFF67D43  594530            movu.b  30h[r4], r5
  FFF67D46  6105              cmp     #0, r5
  FFF67D48  3AA000            beq.w   loc_FFF67DE8  ; XREF OUT: 0xFFF67DE8:loc_FFF67DE8
  FFF67D4B  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67D51  5825              movu.b  [r2], r5
  FFF67D53  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67D59  C17404            mov.b   4[r7], [r4]
  FFF67D5C  6105              cmp     #0, r5
  FFF67D5E  3BAB00            bne.w   loc_FFF67E09  ; XREF OUT: 0xFFF67E09:loc_FFF67E09
  FFF67D61  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67D67  A965              mov.l   10h[r6], r5
  FFF67D69  6105              cmp     #0, r5
  FFF67D6B  2908              blt.b   loc_FFF67D73  ; XREF OUT: 0xFFF67D73:loc_FFF67D73
  FFF67D6D  B06D              movu.b  1[r6], r5
  FFF67D6F  6115              cmp     #1, r5
  FFF67D71  2053              beq.b   loc_FFF67DC4  ; XREF OUT: 0xFFF67DC4:loc_FFF67DC4
loc_FFF67D73:
  ; XREF IN: 0xFFF67D6B(Code_Near_Jump)
  FFF67D73  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67D79  907B              mov.w   r3, 2[r7]
  FFF67D7B  714204            add     #4, r4, r2
  FFF67D7E  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67D84  396708            bsr.w   sub_FFF685EB  ; XREF OUT: 0xFFF685EB:sub_FFF685EB
  FFF67D87  058160FE          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF67D8B  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF67D91  F057              bset    #7, [r5].b
  FFF67D93  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67D99  A964              mov.l   10h[r6], r4
  FFF67D9B  F05E              bclr    #6, [r5].b
  FFF67D9D  6104              cmp     #0, r4
  FFF67D9F  2814              bge.b   loc_FFF67DB3  ; XREF OUT: 0xFFF67DB3:loc_FFF67DB3
  FFF67DA1  FB32D81A0000      mov.l   #byte_1AD8, r3  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67DA7  AB35              mov.l   30h[r3], r5
  FFF67DA9  FD74950A          divu    #0Ah, r5
  FFF67DAD  6845              shlr    #4, r5
  FFF67DAF  4B45              add     r4, r5
  FFF67DB1  A17D              mov.l   r5, 14h[r7]
loc_FFF67DB3:
  ; XREF IN: 0xFFF67D9F(Code_Near_Jump)
  FFF67DB3  05BBC0FA          bsr.a   sub_FFF13E6E  ; XREF OUT: 0xFFF13E6E:sub_FFF13E6E
  FFF67DB7  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67DBD  05BBC0FA          bsr.a   sub_FFF13E78  ; XREF OUT: 0xFFF13E78:sub_FFF13E78
  FFF67DC1  3CF101            mov.b   #1, 11h[r7]
loc_FFF67DC4:
  ; XREF IN: 0xFFF67D71(Code_Near_Jump)
  FFF67DC4  FB62941B0000      mov.l   #byte_1B94, r6  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67DCA  A96D              mov.l   14h[r6], r5
  FFF67DCC  FB12941B0000      mov.l   #byte_1B94, r1  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67DD2  FD744500          max     #0, r5
  FFF67DD6  A16D              mov.l   r5, 14h[r6]
  FFF67DD8  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67DDE  3E6400            mov.l   #0, 10h[r6]
  FFF67DE1  6632              mov.l   #3, r2
  FFF67DE3  396FF9            bsr.w   sub_FFF67752  ; XREF OUT: 0xFFF67752:sub_FFF67752
  FFF67DE6  2E23              bra.b   loc_FFF67E09  ; XREF OUT: 0xFFF67E09:loc_FFF67E09
loc_FFF67DE8:
  ; XREF IN: 0xFFF67D48(Code_Near_Jump)
  FFF67DE8  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67DEE  6605              mov.l   #0, r5
  FFF67DF0  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67DF6  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67DFC  A17D              mov.l   r5, 14h[r7]
  FFF67DFE  A165              mov.l   r5, 10h[r6]
  FFF67E00  F16718            bset    #7, 18h[r6].b
  FFF67E03  F82401            mov.b   #1, [r2]
  FFF67E06  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF67E09:
  ; XREF IN: 0xFFF67BB6(Code_Near_Jump), 0xFFF67D5E(Code_Near_Jump), 0xFFF67DE6(Code_Near_Jump)
  FFF67E09  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67E0F  5865              movu.b  [r6], r5
  FFF67E11  6115              cmp     #1, r5
  FFF67E13  3B1802            bne.w   loc_FFF6802B  ; XREF OUT: 0xFFF6802B:loc_FFF6802B
  FFF67E16  05E2C7FF          bsr.a   sub_FFF645F8  ; XREF OUT: 0xFFF645F8:sub_FFF645F8
  FFF67E1A  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67E20  5865              movu.b  [r6], r5
  FFF67E22  660B              mov.l   #0, r11
  FFF67E24  8201              mov.b   r1, 0Ch+var_4[sp]
  FFF67E26  6145              cmp     #4, r5
  FFF67E28  2119              bne.b   loc_FFF67E41  ; XREF OUT: 0xFFF67E41:loc_FFF67E41
  FFF67E2A  6215              add     #1, r5
  FFF67E2C  C365              mov.b   r5, [r6]
  FFF67E2E  6605              mov.l   #0, r5
  FFF67E30  FB62941B0000      mov.l   #byte_1B94, r6  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67E36  A0E5              mov.l   r5, 8[r6]
  FFF67E38  A0ED              mov.l   r5, 0Ch[r6]
  FFF67E3A  8465              mov.b   r5, 10h[r6]
  FFF67E3C  661B              mov.l   #1, r11
  FFF67E3E  386101            bra.w   loc_FFF67F9F  ; XREF OUT: 0xFFF67F9F:loc_FFF67F9F
loc_FFF67E41:
  ; XREF IN: 0xFFF67E28(Code_Near_Jump)
  FFF67E41  FB62941B0000      mov.l   #byte_1B94, r6  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67E47  A8E5              mov.l   8[r6], r5
  FFF67E49  6105              cmp     #0, r5
  FFF67E4B  3A2101            beq.w   loc_FFF67F6C  ; XREF OUT: 0xFFF67F6C:loc_FFF67F6C
  FFF67E4E  FBC2DCEC0007      mov.l   #700ECDCh, r12
  FFF67E54  5EC26D6F          movu.w  0DEDAh[r12], r2
  FFF67E58  5EC16E6F          movu.w  0DEDCh[r12], r1
  FFF67E5C  FB3A5E01          mov.l   #15Eh, r3
  FFF67E60  3903F9            bsr.w   sub_FFF67763  ; XREF OUT: 0xFFF67763:sub_FFF67763
  FFF67E63  EFC5              mov.l   r12, r5
  FFF67E65  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67E6B  06894503          add     0Ch[r4].l, r5
  FFF67E6F  EF19              mov.l   r1, r9
  FFF67E71  735ADEDE00        add     #0DEDEh, r5, r10
  FFF67E76  6101              cmp     #0, r1
  FFF67E78  3AF400            beq.w   loc_FFF67F6C  ; XREF OUT: 0xFFF67F6C:loc_FFF67F6C
  FFF67E7B  590808            movu.b  0Ch+var_4[sp], r8
loc_FFF67E7E:
  ; XREF IN: 0xFFF67F5F(Code_Near_Jump)
  FFF67E7E  5EC56E6F          movu.w  0DEDCh[r12], r5
  FFF67E82  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67E88  7615A300          mul     #0A3h, r5
  FFF67E8C  FF23C5            add     r12, r5, r3
  FFF67E8F  A8F5              mov.l   8[r7], r5
  FFF67E91  EF56              mov.l   r5, r6
  FFF67E93  7555A0            cmp     #-60h, r5
  FFF67E96  2305              bltu.b  loc_FFF67E9B  ; XREF OUT: 0xFFF67E9B:loc_FFF67E9B
  FFF67E98  7546A0            mov.l   #-60h, r6
loc_FFF67E9B:
  ; XREF IN: 0xFFF67E96(Code_Near_Jump)
  FFF67E9B  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67EA1  B474              movu.b  10h[r7], r4
  FFF67EA3  6104              cmp     #0, r4
  FFF67EA5  2013              beq.b   loc_FFF67EB8  ; XREF OUT: 0xFFF67EB8:loc_FFF67EB8
  FFF67EA7  5B66              movu.b  r6, r6
  FFF67EA9  FF2546            add     r4, r6, r5
  FFF67EAC  7555A0            cmp     #-60h, r5
  FFF67EAF  2B1D              ble.b   loc_FFF67ECC  ; XREF OUT: 0xFFF67ECC:loc_FFF67ECC
  FFF67EB1  7546A0            mov.l   #-60h, r6
  FFF67EB4  4346              sub     r4, r6
  FFF67EB6  2E16              bra.b   loc_FFF67ECC  ; XREF OUT: 0xFFF67ECC:loc_FFF67ECC
loc_FFF67EB8:
  ; XREF IN: 0xFFF67EA5(Code_Near_Jump)
  FFF67EB8  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67EBE  A8C4              mov.l   8[r4], r4
  FFF67EC0  6214              add     #1, r4
  FFF67EC2  FDA845            shar    #8, r4, r5
  FFF67EC5  C17304            mov.b   4[r7], [r3]
  FFF67EC8  803D              mov.b   r5, 1[r3]
  FFF67ECA  80B4              mov.b   r4, 2[r3]
loc_FFF67ECC:
  ; XREF IN: 0xFFF67EAF(Code_Near_Jump), 0xFFF67EB6(Code_Near_Jump)
  FFF67ECC  FBE2941B0000      mov.l   #byte_1B94, r14  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67ED2  59E110            movu.b  10h[r14], r1
  FFF67ED5  5B66              movu.b  r6, r6
  FFF67ED7  713703            add     #3, r3, r7
  FFF67EDA  4B71              add     r7, r1
  FFF67EDC  EFA2              mov.l   r10, r2
  FFF67EDE  EF63              mov.l   r6, r3
  FFF67EE0  7F8F              smovf
  FFF67EE2  FBF2941B0000      mov.l   #byte_1B94, r15  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67EE8  EDF502            mov.l   8[r15], r5
  FFF67EEB  59F410            movu.b  10h[r15], r4
  FFF67EEE  4365              sub     r6, r5
  FFF67EF0  E7F502            mov.l   r5, 8[r15]
  FFF67EF3  EDF503            mov.l   0Ch[r15], r5
  FFF67EF6  4B64              add     r6, r4
  FFF67EF8  4B65              add     r6, r5
  FFF67EFA  5B44              movu.b  r4, r4
  FFF67EFC  E7F503            mov.l   r5, 0Ch[r15]
  FFF67EFF  C7F410            mov.b   r4, 10h[r15]
  FFF67F02  4B6A              add     r6, r10
  FFF67F04  7554A0            cmp     #-60h, r4
  FFF67F07  201F              beq.b   loc_FFF67F26  ; XREF OUT: 0xFFF67F26:loc_FFF67F26
  FFF67F09  6128              cmp     #2, r8
  FFF67F0B  2157              bne.b   loc_FFF67F62  ; XREF OUT: 0xFFF67F62:loc_FFF67F62
  FFF67F0D  7543A0            mov.l   #-60h, r3
  FFF67F10  FF2174            add     r7, r4, r1
  FFF67F13  4343              sub     r4, r3
  FFF67F15  6602              mov.l   #0, r2
  FFF67F17  7F88              sstr.b
  FFF67F19  6605              mov.l   #0, r5
  FFF67F1B  FB62941B0000      mov.l   #byte_1B94, r6  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67F21  8465              mov.b   r5, 10h[r6]
  FFF67F23  A0E5              mov.l   r5, 8[r6]
  FFF67F25  0A                bra.s   loc_FFF67F2F  ; XREF OUT: 0xFFF67F2F:loc_FFF67F2F
loc_FFF67F26:
  ; XREF IN: 0xFFF67F07(Code_Near_Jump)
  FFF67F26  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67F2C  3CF000            mov.b   #0, 10h[r7]
loc_FFF67F2F:
  ; XREF IN: 0xFFF67F25(Code_Near_Jump)
  FFF67F2F  FB12B8CB0107      mov.l   #701CBB8h, r1
  FFF67F35  FB2A5E01          mov.l   #15Eh, r2
  FFF67F39  3919F8            bsr.w   sub_FFF67752  ; XREF OUT: 0xFFF67752:sub_FFF67752
  FFF67F3C  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67F42  A8E5              mov.l   8[r6], r5
  FFF67F44  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67F4A  6215              add     #1, r5
  FFF67F4C  A0E5              mov.l   r5, 8[r6]
  FFF67F4E  A8ED              mov.l   0Ch[r6], r5
  FFF67F50  6019              sub     #1, r9
  FFF67F52  6215              add     #1, r5
  FFF67F54  A0ED              mov.l   r5, 0Ch[r6]
  FFF67F56  A8F5              mov.l   8[r7], r5
  FFF67F58  6105              cmp     #0, r5
  FFF67F5A  10                beq.s   loc_FFF67F62  ; XREF OUT: 0xFFF67F62:loc_FFF67F62
  FFF67F5B  5F99              movu.w  r9, r9
  FFF67F5D  6109              cmp     #0, r9
  FFF67F5F  3B1FFF            bne.w   loc_FFF67E7E  ; XREF OUT: 0xFFF67E7E:loc_FFF67E7E
loc_FFF67F62:
  ; XREF IN: 0xFFF67F0B(Code_Near_Jump), 0xFFF67F5A(Code_Near_Jump)
  FFF67F62  FBF2D81A0100      mov.l   #byte_11AD8, r15  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF67F68  F0F7              bset    #7, [r15].b
  FFF67F6A  F0FE              bclr    #6, [r15].b
loc_FFF67F6C:
  ; XREF IN: 0xFFF67E4B(Code_Near_Jump), 0xFFF67E78(Code_Near_Jump)
  FFF67F6C  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67F72  A8F5              mov.l   8[r7], r5
  FFF67F74  6105              cmp     #0, r5
  FFF67F76  2129              bne.b   loc_FFF67F9F  ; XREF OUT: 0xFFF67F9F:loc_FFF67F9F
  FFF67F78  B204              movu.b  0Ch+var_4[sp], r4
  FFF67F7A  6124              cmp     #2, r4
  FFF67F7C  2123              bne.b   loc_FFF67F9F  ; XREF OUT: 0xFFF67F9F:loc_FFF67F9F
  FFF67F7E  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67F84  F55618            btst    #6, 18h[r5].b
  FFF67F87  3AA400            beq.w   loc_FFF6802B  ; XREF OUT: 0xFFF6802B:loc_FFF6802B
  FFF67F8A  B175              movu.b  4[r7], r5
  FFF67F8C  6215              add     #1, r5
  FFF67F8E  8175              mov.b   r5, 4[r7]
loc_FFF67F90:
  ; XREF IN: 0xFFF67D2A(Code_Near_Jump)
  FFF67F90  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67F96  5865              movu.b  [r6], r5
  FFF67F98  6215              add     #1, r5
  FFF67F9A  C365              mov.b   r5, [r6]
  FFF67F9C  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF67F9F:
  ; XREF IN: 0xFFF67E3E(Code_Near_Jump), 0xFFF67F76(Code_Near_Jump), 0xFFF67F7C(Code_Near_Jump)
  FFF67F9F  6105              cmp     #0, r5
  FFF67FA1  3B1201            bne.w   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
  FFF67FA4  FBF2411C0100      mov.l   #byte_11C41, r15  ; XREF OUT: 0x00011C41:byte_11C41
  FFF67FAA  59F501            movu.b  1[r15], r5
  FFF67FAD  6105              cmp     #0, r5
  FFF67FAF  10                beq.s   loc_FFF67FB7  ; XREF OUT: 0xFFF67FB7:loc_FFF67FB7
  FFF67FB0  58F5              movu.b  [r15], r5
  FFF67FB2  6105              cmp     #0, r5
  FFF67FB4  3BFF00            bne.w   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
loc_FFF67FB7:
  ; XREF IN: 0xFFF67FAF(Code_Near_Jump)
  FFF67FB7  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67FBD  F97A020020        mov.l   #2000h, 8[r7]
  FFF67FC2  610B              cmp     #0, r11
  FFF67FC4  2026              beq.b   loc_FFF67FEA  ; XREF OUT: 0xFFF67FEA:loc_FFF67FEA
  FFF67FC6  710104            add     #0Ch+var_8, sp, r1
  FFF67FC9  05CEC6FF          bsr.a   sub_FFF64697  ; XREF OUT: 0xFFF64697:sub_FFF64697
  FFF67FCD  6101              cmp     #0, r1
  FFF67FCF  17                beq.s   loc_FFF67FD6  ; XREF OUT: 0xFFF67FD6:loc_FFF67FD6
  FFF67FD0  A80D              mov.l   0Ch+var_8[sp], r5
  FFF67FD2  4B15              add     r1, r5
  FFF67FD4  A00D              mov.l   r5, 0Ch+var_8[sp]
loc_FFF67FD6:
  ; XREF IN: 0xFFF67FCF(Code_Near_Jump)
  FFF67FD6  A80C              mov.l   0Ch+var_8[sp], r4
  FFF67FD8  FB3A0020          mov.l   #2000h, r3
  FFF67FDC  7624FF1F          and     #1FFFh, r4
  FFF67FE0  4343              sub     r4, r3
  FFF67FE2  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67FE8  A0F3              mov.l   r3, 8[r7]
loc_FFF67FEA:
  ; XREF IN: 0xFFF67FC4(Code_Near_Jump)
  FFF67FEA  FB72941B0000      mov.l   #byte_1B94, r7  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67FF0  3E7300            mov.l   #0, 0Ch[r7]
  FFF67FF3  FB229C1B0000      mov.l   #byte_1B9C, r2  ; XREF OUT: 0x00001B9C:byte_1B9C
  FFF67FF9  FB12BACB0107      mov.l   #701CBBAh, r1
  FFF67FFF  0552C5FF          bsr.a   sub_FFF64551  ; XREF OUT: 0xFFF64551:sub_FFF64551
  FFF68003  FBF2411C0100      mov.l   #byte_11C41, r15  ; XREF OUT: 0x00011C41:byte_11C41
  FFF68009  59F502            movu.b  2[r15], r5
  FFF6800C  6105              cmp     #0, r5
  FFF6800E  3AA500            beq.w   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
  FFF68011  6015              sub     #1, r5
  FFF68013  C7F502            mov.b   r5, 2[r15]
  FFF68016  5B55              movu.b  r5, r5
  FFF68018  6105              cmp     #0, r5
  FFF6801A  3B9900            bne.w   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
  FFF6801D  59F501            movu.b  1[r15], r5
  FFF68020  6105              cmp     #0, r5
  FFF68022  3A9100            beq.w   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
  FFF68025  F8F401            mov.b   #1, [r15]
  FFF68028  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF6802B:
  ; XREF IN: 0xFFF67C52(Code_Near_Jump), 0xFFF67C57(Code_Near_Jump), 0xFFF67E13(Code_Near_Jump), 0xFFF67F87(Code_Near_Jump)
  FFF6802B  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF68031  F82401            mov.b   #1, [r2]
  FFF68034  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF68037:
  ; XREF IN: 0xFFF67BBB(Code_Near_Jump)
  FFF68037  05B8C5FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF6803B  6101              cmp     #0, r1
  FFF6803D  2A76              bgt.b   loc_FFF680B3  ; XREF OUT: 0xFFF680B3:loc_FFF680B3
  FFF6803F  0503C5FF          bsr.a   sub_FFF64542  ; XREF OUT: 0xFFF64542:sub_FFF64542
  FFF68043  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68049  B86D              movu.w  2[r6], r5
  FFF6804B  90E5              mov.w   r5, 4[r6]
  FFF6804D  6215              add     #1, r5
  FFF6804F  906D              mov.w   r5, 2[r6]
  FFF68051  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF68057  F86401            mov.b   #1, [r6]
  FFF6805A  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF6805D:
  ; XREF IN: 0xFFF67BC0(Code_Near_Jump)
  FFF6805D  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68063  D5660103          mov.w   2[r6], 6[r6]
  FFF68067  05213400          bsr.a   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6806B  EF12              mov.l   r1, r2
  FFF6806D  F56218            btst    #2, 18h[r6].b
  FFF68070  FCDB42            scgeu.l r4
  FFF68073  FB32BE1A0000      mov.l   #byte_1ABE, r3  ; XREF OUT: 0x00001ABE:byte_1ABE
  FFF68079  FB12AF1B0100      mov.l   #byte_11BAF, r1  ; XREF OUT: 0x00011BAF:byte_11BAF
  FFF6807F  05B8C3FF          bsr.a   sub_FFF64437  ; XREF OUT: 0xFFF64437:sub_FFF64437
  FFF68083  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF68089  FB321A1C0100      mov.l   #byte_11C1A, r3  ; XREF OUT: 0x00011C1A:byte_11C1A
  FFF6808F  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68095  F86402            mov.b   #2, [r6]
  FFF68098  F83401            mov.b   #1, [r3]
  FFF6809B  F55318            btst    #3, 18h[r5].b
  FFF6809E  15                beq.s   loc_FFF680A3  ; XREF OUT: 0xFFF680A3:loc_FFF680A3
  FFF6809F  3C5101            mov.b   #1, 1[r5]
  FFF680A2  0C                bra.s   loc_FFF680A6  ; XREF OUT: 0xFFF680A6:loc_FFF680A6
loc_FFF680A3:
  ; XREF IN: 0xFFF6809E(Code_Near_Jump)
  FFF680A3  3C5102            mov.b   #2, 1[r5]
loc_FFF680A6:
  ; XREF IN: 0xFFF680A2(Code_Near_Jump)
  FFF680A6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF680AC  F056              bset    #6, [r5].b
  FFF680AE  F054              bset    #4, [r5].b
  FFF680B0  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF680B3:
  ; XREF IN: 0xFFF67BC3(Code_Near_Jump), 0xFFF67FA1(Code_Near_Jump), 0xFFF67FB4(Code_Near_Jump), 0xFFF6800E(Code_Near_Jump), 0xFFF6801A(Code_Near_Jump), 0xFFF68022(Code_Near_Jump), 0xFFF6803D(Code_Near_Jump)
  FFF680B3  3F6C0A            rtsd    #28h, r6-r12
