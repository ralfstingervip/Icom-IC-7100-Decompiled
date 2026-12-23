; ============================================================================
; Function: sub_FFF0BE18
; Address:  0xFFF0BE18 - 0xFFF0C01C (size=516 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42DAC (isr_vec_222) [Code_Near_Call]
; ============================================================================

sub_FFF0BE18:
  ; XREF IN: 0xFFF42DAC(Code_Near_Call)
  FFF0BE18  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0BE1E  F048              bclr    #0, [r4].b
  FFF0BE20  F049              bclr    #1, [r4].b
  FFF0BE22  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF0BE28  5B11              movu.b  r1, r1
  FFF0BE2A  5B22              movu.b  r2, r2
  FFF0BE2C  F85400            mov.b   #0, [r5]
  FFF0BE2F  F446              btst    #6, [r4].b
  FFF0BE31  FCDB52            scgeu.l r5
  FFF0BE34  210D              bne.b   loc_FFF0BE41  ; XREF OUT: 0xFFF0BE41:loc_FFF0BE41
  FFF0BE36  F445              btst    #5, [r4].b
  FFF0BE38  FCDB52            scgeu.l r5
  FFF0BE3B  2103              bne.b   loc_FFF0BE3E  ; XREF OUT: 0xFFF0BE3E:loc_FFF0BE3E
  FFF0BE3D  0D                bra.s   loc_FFF0BE42  ; XREF OUT: 0xFFF0BE42:loc_FFF0BE42
loc_FFF0BE3E:
  ; XREF IN: 0xFFF0BE3B(Code_Near_Jump)
  FFF0BE3E  383401            bra.w   loc_FFF0BF72  ; XREF OUT: 0xFFF0BF72:loc_FFF0BF72
loc_FFF0BE41:
  ; XREF IN: 0xFFF0BE34(Code_Near_Jump)
  FFF0BE41  02                rts
loc_FFF0BE42:
  ; XREF IN: 0xFFF0BE3D(Code_Near_Jump)
  FFF0BE42  FD74C238          tst     #38h, r2 ; '8'
  FFF0BE46  3B2101            bne.w   loc_FFF0BF67  ; XREF OUT: 0xFFF0BF67:loc_FFF0BF67
  FFF0BE49  5B11              movu.b  r1, r1
  FFF0BE4B  7551FC            cmp     #-4, r1
  FFF0BE4E  2114              bne.b   loc_FFF0BE62  ; XREF OUT: 0xFFF0BE62:loc_FFF0BE62
  FFF0BE50  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0BE56  F454              btst    #4, [r5].b
  FFF0BE58  15                beq.s   loc_FFF0BE5D  ; XREF OUT: 0xFFF0BE5D:loc_FFF0BE5D
  FFF0BE59  F05C              bclr    #4, [r5].b
  FFF0BE5B  F053              bset    #3, [r5].b
loc_FFF0BE5D:
  ; XREF IN: 0xFFF0BE58(Code_Near_Jump)
  FFF0BE5D  F05A              bclr    #2, [r5].b
  FFF0BE5F  380801            bra.w   loc_FFF0BF67  ; XREF OUT: 0xFFF0BF67:loc_FFF0BF67
loc_FFF0BE62:
  ; XREF IN: 0xFFF0BE4E(Code_Near_Jump)
  FFF0BE62  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0BE68  F444              btst    #4, [r4].b
  FFF0BE6A  FCDB52            scgeu.l r5
  FFF0BE6D  3B0401            bne.w   loc_FFF0BF71  ; XREF OUT: 0xFFF0BF71:loc_FFF0BF71
  FFF0BE70  FBF23F8A0000      mov.l   #byte_8A3F, r15  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BE76  7551FE            cmp     #-2, r1
  FFF0BE79  1D                bne.s   loc_FFF0BE7E  ; XREF OUT: 0xFFF0BE7E:loc_FFF0BE7E
  FFF0BE7A  F8F401            mov.b   #1, [r15]
  FFF0BE7D  02                rts
loc_FFF0BE7E:
  ; XREF IN: 0xFFF0BE79(Code_Near_Jump)
  FFF0BE7E  58F3              movu.b  [r15], r3
  FFF0BE80  7551FD            cmp     #-3, r1
  FFF0BE83  3BAC00            bne.w   loc_FFF0BF2F  ; XREF OUT: 0xFFF0BF2F:loc_FFF0BF2F
  FFF0BE86  6143              cmp     #4, r3
  FFF0BE88  2805              bge.b   loc_FFF0BE8D  ; XREF OUT: 0xFFF0BE8D:loc_FFF0BE8D
  FFF0BE8A  38DD00            bra.w   loc_FFF0BF67  ; XREF OUT: 0xFFF0BF67:loc_FFF0BF67
loc_FFF0BE8D:
  ; XREF IN: 0xFFF0BE88(Code_Near_Jump)
  FFF0BE8D  F443              btst    #3, [r4].b
  FFF0BE8F  3A8E00            beq.w   loc_FFF0BF1D  ; XREF OUT: 0xFFF0BF1D:loc_FFF0BF1D
  FFF0BE92  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0BE98  F454              btst    #4, [r5].b
  FFF0BE9A  3A8300            beq.w   loc_FFF0BF1D  ; XREF OUT: 0xFFF0BF1D:loc_FFF0BF1D
  FFF0BE9D  FB22448A0000      mov.l   #byte_8A44, r2  ; XREF OUT: 0x00008A44:byte_8A44
  FFF0BEA3  B123              movu.b  4[r2], r3
  FFF0BEA5  6103              cmp     #0, r3
  FFF0BEA7  2012              beq.b   loc_FFF0BEB9  ; XREF OUT: 0xFFF0BEB9:loc_FFF0BEB9
  FFF0BEA9  6113              cmp     #1, r3
  FFF0BEAB  201A              beq.b   loc_FFF0BEC5  ; XREF OUT: 0xFFF0BEC5:loc_FFF0BEC5
  FFF0BEAD  75531C            cmp     #1Ch, r3
  FFF0BEB0  201F              beq.b   loc_FFF0BECF  ; XREF OUT: 0xFFF0BECF:loc_FFF0BECF
  FFF0BEB2  755320            cmp     #20h, r3 ; ' '
  FFF0BEB5  203B              beq.b   loc_FFF0BEF0  ; XREF OUT: 0xFFF0BEF0:loc_FFF0BEF0
  FFF0BEB7  2E64              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BEB9:
  ; XREF IN: 0xFFF0BEA7(Code_Near_Jump)
  FFF0BEB9  FB323D8A0000      mov.l   #byte_8A3D, r3  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF0BEBF  F036              bset    #6, [r3].b
  FFF0BEC1  F053              bset    #3, [r5].b
  FFF0BEC3  2E58              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BEC5:
  ; XREF IN: 0xFFF0BEAB(Code_Near_Jump)
  FFF0BEC5  FB323D8A0000      mov.l   #byte_8A3D, r3  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF0BECB  F037              bset    #7, [r3].b
  FFF0BECD  2E4E              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BECF:
  ; XREF IN: 0xFFF0BEB0(Code_Near_Jump)
  FFF0BECF  B12B              movu.b  5[r2], r3
  FFF0BED1  6103              cmp     #0, r3
  FFF0BED3  17                beq.s   loc_FFF0BEDA  ; XREF OUT: 0xFFF0BEDA:loc_FFF0BEDA
  FFF0BED4  6133              cmp     #3, r3
  FFF0BED6  200E              beq.b   loc_FFF0BEE4  ; XREF OUT: 0xFFF0BEE4:loc_FFF0BEE4
  FFF0BED8  2E43              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BEDA:
  ; XREF IN: 0xFFF0BED3(Code_Near_Jump)
  FFF0BEDA  FB323D8A0000      mov.l   #byte_8A3D, r3  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF0BEE0  F035              bset    #5, [r3].b
  FFF0BEE2  2E39              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BEE4:
  ; XREF IN: 0xFFF0BED6(Code_Near_Jump)
  FFF0BEE4  FB323D8A0000      mov.l   #byte_8A3D, r3  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF0BEEA  F034              bset    #4, [r3].b
  FFF0BEEC  F05B              bclr    #3, [r5].b
  FFF0BEEE  2E2D              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BEF0:
  ; XREF IN: 0xFFF0BEB5(Code_Near_Jump)
  FFF0BEF0  B12B              movu.b  5[r2], r3
  FFF0BEF2  6103              cmp     #0, r3
  FFF0BEF4  200C              beq.b   loc_FFF0BF00  ; XREF OUT: 0xFFF0BF00:loc_FFF0BF00
  FFF0BEF6  6113              cmp     #1, r3
  FFF0BEF8  2012              beq.b   loc_FFF0BF0A  ; XREF OUT: 0xFFF0BF0A:loc_FFF0BF0A
  FFF0BEFA  6123              cmp     #2, r3
  FFF0BEFC  2017              beq.b   loc_FFF0BF13  ; XREF OUT: 0xFFF0BF13:loc_FFF0BF13
  FFF0BEFE  2E1D              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BF00:
  ; XREF IN: 0xFFF0BEF4(Code_Near_Jump)
  FFF0BF00  FB323E8A0000      mov.l   #byte_8A3E, r3  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0BF06  F037              bset    #7, [r3].b
  FFF0BF08  2E13              bra.b   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BF0A:
  ; XREF IN: 0xFFF0BEF8(Code_Near_Jump)
  FFF0BF0A  FB323E8A0000      mov.l   #byte_8A3E, r3  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0BF10  F036              bset    #6, [r3].b
  FFF0BF12  09                bra.s   loc_FFF0BF1B  ; XREF OUT: 0xFFF0BF1B:loc_FFF0BF1B
loc_FFF0BF13:
  ; XREF IN: 0xFFF0BEFC(Code_Near_Jump)
  FFF0BF13  FB323E8A0000      mov.l   #byte_8A3E, r3  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0BF19  F035              bset    #5, [r3].b
loc_FFF0BF1B:
  ; XREF IN: 0xFFF0BEB7(Code_Near_Jump), 0xFFF0BEC3(Code_Near_Jump), 0xFFF0BECD(Code_Near_Jump), 0xFFF0BED8(Code_Near_Jump), 0xFFF0BEE2(Code_Near_Jump), 0xFFF0BEEE(Code_Near_Jump), 0xFFF0BEFE(Code_Near_Jump), 0xFFF0BF08(Code_Near_Jump), ... (+1)
  FFF0BF1B  F05C              bclr    #4, [r5].b
loc_FFF0BF1D:
  ; XREF IN: 0xFFF0BE8F(Code_Near_Jump), 0xFFF0BE9A(Code_Near_Jump)
  FFF0BF1D  F046              bset    #6, [r4].b
  FFF0BF1F  F04B              bclr    #3, [r4].b
  FFF0BF21  F04A              bclr    #2, [r4].b
  FFF0BF23  F047              bset    #7, [r4].b
  FFF0BF25  FB42408A0000      mov.l   #byte_8A40, r4  ; XREF OUT: 0x00008A40:byte_8A40
  FFF0BF2B  F84400            mov.b   #0, [r4]
  FFF0BF2E  02                rts
loc_FFF0BF2F:
  ; XREF IN: 0xFFF0BE83(Code_Near_Jump)
  FFF0BF2F  6103              cmp     #0, r3
  FFF0BF31  2040              beq.b   loc_FFF0BF71  ; XREF OUT: 0xFFF0BF71:loc_FFF0BF71
  FFF0BF33  6113              cmp     #1, r3
  FFF0BF35  2118              bne.b   loc_FFF0BF4D  ; XREF OUT: 0xFFF0BF4D:loc_FFF0BF4D
  FFF0BF37  FB421DC30000      mov.l   #byte_C31D, r4  ; XREF OUT: 0x0000C31D:byte_C31D
  FFF0BF3D  B04D              movu.b  1[r4], r5
  FFF0BF3F  6105              cmp     #0, r5
  FFF0BF41  14                beq.s   loc_FFF0BF45  ; XREF OUT: 0xFFF0BF45:loc_FFF0BF45
  FFF0BF42  6101              cmp     #0, r1
  FFF0BF44  15                beq.s   loc_FFF0BF49  ; XREF OUT: 0xFFF0BF49:loc_FFF0BF49
loc_FFF0BF45:
  ; XREF IN: 0xFFF0BF41(Code_Near_Jump)
  FFF0BF45  4441              cmp     [r4], r1
  FFF0BF47  2120              bne.b   loc_FFF0BF67  ; XREF OUT: 0xFFF0BF67:loc_FFF0BF67
loc_FFF0BF49:
  ; XREF IN: 0xFFF0BF44(Code_Near_Jump)
  FFF0BF49  F8F402            mov.b   #2, [r15]
  FFF0BF4C  02                rts
loc_FFF0BF4D:
  ; XREF IN: 0xFFF0BF35(Code_Near_Jump)
  FFF0BF4D  755377            cmp     #77h, r3 ; 'w'
  FFF0BF50  2306              bltu.b  loc_FFF0BF56  ; XREF OUT: 0xFFF0BF56:loc_FFF0BF56
  FFF0BF52  F8F478            mov.b   #78h, [r15] ; 'x'
  FFF0BF55  02                rts
loc_FFF0BF56:
  ; XREF IN: 0xFFF0BF50(Code_Near_Jump)
  FFF0BF56  6213              add     #1, r3
  FFF0BF58  C3F3              mov.b   r3, [r15]
  FFF0BF5A  FB52C0890000      mov.l   #byte_89C0, r5  ; XREF OUT: 0x000089C0:byte_89C0
  FFF0BF60  5B33              movu.b  r3, r3
  FFF0BF62  FE0351            mov.b   r1, [r3, r5]
  FFF0BF65  2E0C              bra.b   loc_FFF0BF71  ; XREF OUT: 0xFFF0BF71:loc_FFF0BF71
loc_FFF0BF67:
  ; XREF IN: 0xFFF0BE46(Code_Near_Jump), 0xFFF0BE5F(Code_Near_Jump), 0xFFF0BE8A(Code_Near_Jump), 0xFFF0BF47(Code_Near_Jump)
  FFF0BF67  FBF23F8A0000      mov.l   #byte_8A3F, r15  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BF6D  F8F400            mov.b   #0, [r15]
  FFF0BF70  02                rts
loc_FFF0BF71:
  ; XREF IN: 0xFFF0BE6D(Code_Near_Jump), 0xFFF0BF31(Code_Near_Jump), 0xFFF0BF65(Code_Near_Jump)
  FFF0BF71  02                rts
loc_FFF0BF72:
  ; XREF IN: 0xFFF0BE3E(Code_Near_Jump)
  FFF0BF72  FD74C238          tst     #38h, r2 ; '8'
  FFF0BF76  2163              bne.b   loc_FFF0BFD9  ; XREF OUT: 0xFFF0BFD9:loc_FFF0BFD9
  FFF0BF78  5B11              movu.b  r1, r1
  FFF0BF7A  FB22BD8A0000      mov.l   #byte_8ABD, r2  ; XREF OUT: 0x00008ABD:byte_8ABD
  FFF0BF80  4421              cmp     [r2], r1
  FFF0BF82  2157              bne.b   loc_FFF0BFD9  ; XREF OUT: 0xFFF0BFD9:loc_FFF0BFD9
  FFF0BF84  7551FC            cmp     #-4, r1
  FFF0BF87  2028              beq.b   loc_FFF0BFAF  ; XREF OUT: 0xFFF0BFAF:loc_FFF0BFAF
  FFF0BF89  7551FD            cmp     #-3, r1
  FFF0BF8C  2073              beq.b   loc_FFF0BFFF  ; XREF OUT: 0xFFF0BFFF:loc_FFF0BFFF
  FFF0BF8E  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BF94  5843              movu.b  [r4], r3
  FFF0BF96  FB52438A0000      mov.l   #byte_8A43, r5  ; XREF OUT: 0x00008A43:byte_8A43
  FFF0BF9C  6213              add     #1, r3
  FFF0BF9E  C343              mov.b   r3, [r4]
  FFF0BFA0  5B33              movu.b  r3, r3
  FFF0BFA2  FEC354            movu.b  [r3, r5], r4
  FFF0BFA5  FB5E508208        mov.l   #SCI2_BASE, r5  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0BFAA  80DC              mov.b   r4, 3[r5]
  FFF0BFAC  C324              mov.b   r4, [r2]
  FFF0BFAE  02                rts
loc_FFF0BFAF:
  ; XREF IN: 0xFFF0BF87(Code_Near_Jump)
  FFF0BFAF  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BFB5  5845              movu.b  [r4], r5
  FFF0BFB7  6155              cmp     #5, r5
  FFF0BFB9  2012              beq.b   loc_FFF0BFCB  ; XREF OUT: 0xFFF0BFCB:loc_FFF0BFCB
  FFF0BFBB  6215              add     #1, r5
  FFF0BFBD  C345              mov.b   r5, [r4]
  FFF0BFBF  FB5E508208        mov.l   #SCI2_BASE, r5  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0BFC4  3C53FC            mov.b   #-4, 3[r5]
  FFF0BFC7  F824FC            mov.b   #-4, [r2]
  FFF0BFCA  02                rts
loc_FFF0BFCB:
  ; XREF IN: 0xFFF0BFB9(Code_Near_Jump)
  FFF0BFCB  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0BFD1  F05D              bclr    #5, [r5].b
  FFF0BFD3  F053              bset    #3, [r5].b
  FFF0BFD5  F052              bset    #2, [r5].b
  FFF0BFD7  2E1E              bra.b   loc_FFF0BFF5  ; XREF OUT: 0xFFF0BFF5:loc_FFF0BFF5
loc_FFF0BFD9:
  ; XREF IN: 0xFFF0BF76(Code_Near_Jump), 0xFFF0BF82(Code_Near_Jump)
  FFF0BFD9  FB42408A0000      mov.l   #byte_8A40, r4  ; XREF OUT: 0x00008A40:byte_8A40
  FFF0BFDF  5845              movu.b  [r4], r5
  FFF0BFE1  6155              cmp     #5, r5
  FFF0BFE3  201C              beq.b   loc_FFF0BFFF  ; XREF OUT: 0xFFF0BFFF:loc_FFF0BFFF
  FFF0BFE5  6215              add     #1, r5
  FFF0BFE7  C345              mov.b   r5, [r4]
  FFF0BFE9  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0BFEF  F05D              bclr    #5, [r5].b
  FFF0BFF1  F054              bset    #4, [r5].b
  FFF0BFF3  F05A              bclr    #2, [r5].b
loc_FFF0BFF5:
  ; XREF IN: 0xFFF0BFD7(Code_Near_Jump)
  FFF0BFF5  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BFFB  F84400            mov.b   #0, [r4]
  FFF0BFFE  02                rts
loc_FFF0BFFF:
  ; XREF IN: 0xFFF0BF8C(Code_Near_Jump), 0xFFF0BFE3(Code_Near_Jump)
  FFF0BFFF  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0C005  F05D              bclr    #5, [r5].b
  FFF0C007  F05A              bclr    #2, [r5].b
  FFF0C009  6605              mov.l   #0, r5
  FFF0C00B  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0C011  C345              mov.b   r5, [r4]
  FFF0C013  FB42408A0000      mov.l   #byte_8A40, r4  ; XREF OUT: 0x00008A40:byte_8A40
  FFF0C019  C345              mov.b   r5, [r4]
  FFF0C01B  02                rts
