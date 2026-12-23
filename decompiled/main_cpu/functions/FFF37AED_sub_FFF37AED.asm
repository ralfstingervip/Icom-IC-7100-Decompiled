; ============================================================================
; Function: sub_FFF37AED
; Address:  0xFFF37AED - 0xFFF37AFC (size=1098 bytes, chunks=2)
; Callees (6):
;   -> 0xFFF2DE2F (sub_FFF2DE2F) [Code_Near_Call]
;   -> 0xFFF3BF39 (sub_FFF3BF39) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF2C26A (sub_FFF2C26A) [Code_Near_Call]
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37AED..0xFFF37AFC ---
sub_FFF37AED:
  ; XREF IN: 0xFFF80058(Data_Offset)
  FFF37AED  FB426BB6F9FF      mov.l   #unk_FFF9B66B, r4  ; XREF OUT: 0xFFF9B66B:unk_FFF9B66B
  FFF37AF3  5B15              movu.b  r1, r5
  FFF37AF5  FEC541            movu.b  [r5, r4], r1
  FFF37AF8  048B64FF          bra.a   loc_FFF2DF83  ; XREF OUT: 0xFFF2DF83:loc_FFF2DF83
; --- Chunk 0xFFF2DF83..0xFFF2E3BE ---
loc_FFF2DF83:
  ; XREF IN: 0xFFF37AF8(Code_Near_Jump)
  FFF2DF83  6E69              pushm   r6-r9
  FFF2DF85  60C0              sub     #0Ch, sp
  FFF2DF87  EF17              mov.l   r1, r7
  FFF2DF89  F909040401        mov.w   #104h, 1Ch+var_14[sp]
  FFF2DF8E  3D02AD            mov.w   #-53h, 1Ch+var_18[sp]
  FFF2DF91  F80542            mov.w   #42h, 1Ch+var_1C[sp] ; 'B'
  FFF2DF94  EF03              mov.l   sp, r3
  FFF2DF96  710204            add     #1Ch+var_18, sp, r2
  FFF2DF99  710108            add     #1Ch+var_14, sp, r1
  FFF2DF9C  3993FE            bsr.w   sub_FFF2DE2F  ; XREF OUT: 0xFFF2DE2F:sub_FFF2DE2F
  FFF2DF9F  B903              movu.w  1Ch+var_14[sp], r3
  FFF2DFA1  6606              mov.l   #0, r6
  FFF2DFA3  6618              mov.l   #1, r8
  FFF2DFA5  EF19              mov.l   r1, r9
  FFF2DFA7  76030401          cmp     #104h, r3
  FFF2DFAB  200E              beq.b   loc_FFF2DFB9  ; XREF OUT: 0xFFF2DFB9:loc_FFF2DFB9
  FFF2DFAD  FB62391DF8FF      mov.l   #unk_FFF81D39, r6  ; XREF OUT: 0xFFF81D39:unk_FFF81D39
  FFF2DFB3  6C53              shll    #5, r3
  FFF2DFB5  4B36              add     r3, r6
  FFF2DFB7  2E29              bra.b   loc_FFF2DFE0  ; XREF OUT: 0xFFF2DFE0:loc_FFF2DFE0
loc_FFF2DFB9:
  ; XREF IN: 0xFFF2DFAB(Code_Near_Jump)
  FFF2DFB9  B881              movu.w  1Ch+var_18[sp], r1
  FFF2DFBB  7551AD            cmp     #-53h, r1
  FFF2DFBE  200F              beq.b   loc_FFF2DFCD  ; XREF OUT: 0xFFF2DFCD:loc_FFF2DFCD
  FFF2DFC0  6109              cmp     #0, r9
  FFF2DFC2  FCDB21            scne.l  r2
  FFF2DFC5  0574DF00          bsr.a   sub_FFF3BF39  ; XREF OUT: 0xFFF3BF39:sub_FFF3BF39
  FFF2DFC9  EF16              mov.l   r1, r6
  FFF2DFCB  2E15              bra.b   loc_FFF2DFE0  ; XREF OUT: 0xFFF2DFE0:loc_FFF2DFE0
loc_FFF2DFCD:
  ; XREF IN: 0xFFF2DFBE(Code_Near_Jump)
  FFF2DFCD  5C03              movu.w  1Ch+var_1C[sp], r3
  FFF2DFCF  755342            cmp     #42h, r3 ; 'B'
  FFF2DFD2  200E              beq.b   loc_FFF2DFE0  ; XREF OUT: 0xFFF2DFE0:loc_FFF2DFE0
  FFF2DFD4  EF34              mov.l   r3, r4
  FFF2DFD6  FB62F5FAF7FF      mov.l   #unk_FFF7FAF5, r6  ; XREF OUT: 0xFFF7FAF5:unk_FFF7FAF5
  FFF2DFDC  63C4              mul     #0Ch, r4
  FFF2DFDE  4B46              add     r4, r6
loc_FFF2DFE0:
  ; XREF IN: 0xFFF2DFB7(Code_Near_Jump), 0xFFF2DFCB(Code_Near_Jump), 0xFFF2DFD2(Code_Near_Jump)
  FFF2DFE0  6106              cmp     #0, r6
  FFF2DFE2  3AD703            beq.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2DFE5  5B77              movu.b  r7, r7
  FFF2DFE7  755767            cmp     #67h, r7 ; 'g'
  FFF2DFEA  18                bne.s   loc_FFF2DFF2  ; XREF OUT: 0xFFF2DFF2:loc_FFF2DFF2
  FFF2DFEB  F465              btst    #5, [r6].b
  FFF2DFED  FCDB52            scgeu.l r5
  FFF2DFF0  2E0C              bra.b   loc_FFF2DFFC  ; XREF OUT: 0xFFF2DFFC:loc_FFF2DFFC
loc_FFF2DFF2:
  ; XREF IN: 0xFFF2DFEA(Code_Near_Jump)
  FFF2DFF2  75576E            cmp     #6Eh, r7 ; 'n'
  FFF2DFF5  210C              bne.b   loc_FFF2E001  ; XREF OUT: 0xFFF2E001:loc_FFF2E001
  FFF2DFF7  F466              btst    #6, [r6].b
  FFF2DFF9  FCDB52            scgeu.l r5
loc_FFF2DFFC:
  ; XREF IN: 0xFFF2DFF0(Code_Near_Jump)
  FFF2DFFC  EF58              mov.l   r5, r8
  FFF2DFFE  38BB03            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E001:
  ; XREF IN: 0xFFF2DFF5(Code_Near_Jump)
  FFF2E001  755770            cmp     #70h, r7 ; 'p'
  FFF2E004  2146              bne.b   loc_FFF2E04A  ; XREF OUT: 0xFFF2E04A:loc_FFF2E04A
  FFF2E006  F467              btst    #7, [r6].b
  FFF2E008  FCDB52            scgeu.l r5
  FFF2E00B  EF58              mov.l   r5, r8
  FFF2E00D  B885              movu.w  1Ch+var_18[sp], r5
  FFF2E00F  7555C5            cmp     #-3Bh, r5
  FFF2E012  2122              bne.b   loc_FFF2E034  ; XREF OUT: 0xFFF2E034:loc_FFF2E034
  FFF2E014  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2E01A  F457              btst    #7, [r5].b
  FFF2E01C  2116              bne.b   loc_FFF2E032  ; XREF OUT: 0xFFF2E032:loc_FFF2E032
  FFF2E01E  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2E024  5A45B105          movu.b  5B1h[r4], r5
  FFF2E028  6105              cmp     #0, r5
  FFF2E02A  18                bne.s   loc_FFF2E032  ; XREF OUT: 0xFFF2E032:loc_FFF2E032
  FFF2E02B  057F5501          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF2E02F  6101              cmp     #0, r1
  FFF2E031  13                beq.s   loc_FFF2E034  ; XREF OUT: 0xFFF2E034:loc_FFF2E034
loc_FFF2E032:
  ; XREF IN: 0xFFF2E01C(Code_Near_Jump), 0xFFF2E02A(Code_Near_Jump)
  FFF2E032  6618              mov.l   #1, r8
loc_FFF2E034:
  ; XREF IN: 0xFFF2E012(Code_Near_Jump), 0xFFF2E031(Code_Near_Jump)
  FFF2E034  B901              movu.w  1Ch+var_14[sp], r1
  FFF2E036  76010401          cmp     #104h, r1
  FFF2E03A  3A7F03            beq.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E03D  5B11              movu.b  r1, r1
  FFF2E03F  392BE2            bsr.w   sub_FFF2C26A  ; XREF OUT: 0xFFF2C26A:sub_FFF2C26A
  FFF2E042  6101              cmp     #0, r1
  FFF2E044  3B7303            bne.w   loc_FFF2E3B7  ; XREF OUT: 0xFFF2E3B7:loc_FFF2E3B7
  FFF2E047  387203            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E04A:
  ; XREF IN: 0xFFF2E004(Code_Near_Jump)
  FFF2E04A  755768            cmp     #68h, r7 ; 'h'
  FFF2E04D  200F              beq.b   loc_FFF2E05C  ; XREF OUT: 0xFFF2E05C:loc_FFF2E05C
  FFF2E04F  755769            cmp     #69h, r7 ; 'i'
  FFF2E052  12                beq.s   loc_FFF2E05C  ; XREF OUT: 0xFFF2E05C:loc_FFF2E05C
  FFF2E053  75576A            cmp     #6Ah, r7 ; 'j'
  FFF2E056  16                beq.s   loc_FFF2E05C  ; XREF OUT: 0xFFF2E05C:loc_FFF2E05C
  FFF2E057  75576B            cmp     #6Bh, r7 ; 'k'
  FFF2E05A  2144              bne.b   loc_FFF2E09E  ; XREF OUT: 0xFFF2E09E:loc_FFF2E09E
loc_FFF2E05C:
  ; XREF IN: 0xFFF2E04D(Code_Near_Jump), 0xFFF2E052(Code_Near_Jump), 0xFFF2E056(Code_Near_Jump)
  FFF2E05C  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E062  5C25              movu.w  [r2], r5
  FFF2E064  755529            cmp     #29h, r5 ; ')'
  FFF2E067  3B5203            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E06A  FB2220340000      mov.l   #byte_3420, r2  ; XREF OUT: 0x00003420:byte_3420
  FFF2E070  5C25              movu.w  [r2], r5
  FFF2E072  6215              add     #1, r5
  FFF2E074  5B51              movu.b  r5, r1
  FFF2E076  05E1CEFF          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF2E07A  FB2220340000      mov.l   #byte_3420, r2  ; XREF OUT: 0x00003420:byte_3420
  FFF2E080  5C24              movu.w  [r2], r4
  FFF2E082  EF18              mov.l   r1, r8
  FFF2E084  6214              add     #1, r4
  FFF2E086  755464            cmp     #64h, r4 ; 'd'
  FFF2E089  FCDB58            scge.l  r5
  FFF2E08C  755768            cmp     #68h, r7 ; 'h'
  FFF2E08F  3A2A03            beq.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E092  FF5815            or      r1, r5, r8
  FFF2E095  75576A            cmp     #6Ah, r7 ; 'j'
  FFF2E098  3A1C03            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E09B  381E03            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E09E:
  ; XREF IN: 0xFFF2E05A(Code_Near_Jump)
  FFF2E09E  75576F            cmp     #6Fh, r7 ; 'o'
  FFF2E0A1  2113              bne.b   loc_FFF2E0B4  ; XREF OUT: 0xFFF2E0B4:loc_FFF2E0B4
  FFF2E0A3  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E0A9  5C25              movu.w  [r2], r5
  FFF2E0AB  7555CA            cmp     #-36h, r5
  FFF2E0AE  3A0603            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E0B1  380803            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E0B4:
  ; XREF IN: 0xFFF2E0A1(Code_Near_Jump)
  FFF2E0B4  75576C            cmp     #6Ch, r7 ; 'l'
  FFF2E0B7  2113              bne.b   loc_FFF2E0CA  ; XREF OUT: 0xFFF2E0CA:loc_FFF2E0CA
  FFF2E0B9  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E0BF  5C25              movu.w  [r2], r5
  FFF2E0C1  75556D            cmp     #6Dh, r5 ; 'm'
  FFF2E0C4  3AF002            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E0C7  38F202            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E0CA:
  ; XREF IN: 0xFFF2E0B7(Code_Near_Jump)
  FFF2E0CA  75576D            cmp     #6Dh, r7 ; 'm'
  FFF2E0CD  2124              bne.b   loc_FFF2E0F1  ; XREF OUT: 0xFFF2E0F1:loc_FFF2E0F1
  FFF2E0CF  6109              cmp     #0, r9
  FFF2E0D1  3BE802            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E0D4  B905              movu.w  1Ch+var_14[sp], r5
  FFF2E0D6  7555A8            cmp     #-58h, r5
  FFF2E0D9  3ADB02            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E0DC  7555A9            cmp     #-57h, r5
  FFF2E0DF  3AD502            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E0E2  7555AA            cmp     #-56h, r5
  FFF2E0E5  3ACF02            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E0E8  7555AB            cmp     #-55h, r5
  FFF2E0EB  3AC902            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E0EE  38CB02            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E0F1:
  ; XREF IN: 0xFFF2E0CD(Code_Near_Jump)
  FFF2E0F1  755771            cmp     #71h, r7 ; 'q'
  FFF2E0F4  16                beq.s   loc_FFF2E0FA  ; XREF OUT: 0xFFF2E0FA:loc_FFF2E0FA
  FFF2E0F5  755772            cmp     #72h, r7 ; 'r'
  FFF2E0F8  2113              bne.b   loc_FFF2E10B  ; XREF OUT: 0xFFF2E10B:loc_FFF2E10B
loc_FFF2E0FA:
  ; XREF IN: 0xFFF2E0F4(Code_Near_Jump)
  FFF2E0FA  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E100  5C25              movu.w  [r2], r5
  FFF2E102  7555AA            cmp     #-56h, r5
  FFF2E105  3AAF02            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E108  38B102            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E10B:
  ; XREF IN: 0xFFF2E0F8(Code_Near_Jump)
  FFF2E10B  755773            cmp     #73h, r7 ; 's'
  FFF2E10E  2113              bne.b   loc_FFF2E121  ; XREF OUT: 0xFFF2E121:loc_FFF2E121
  FFF2E110  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E116  5C25              movu.w  [r2], r5
  FFF2E118  7555AB            cmp     #-55h, r5
  FFF2E11B  3A9902            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E11E  389B02            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E121:
  ; XREF IN: 0xFFF2E10E(Code_Near_Jump)
  FFF2E121  755774            cmp     #74h, r7 ; 't'
  FFF2E124  12                beq.s   loc_FFF2E12E  ; XREF OUT: 0xFFF2E12E:loc_FFF2E12E
  FFF2E125  755775            cmp     #75h, r7 ; 'u'
  FFF2E128  16                beq.s   loc_FFF2E12E  ; XREF OUT: 0xFFF2E12E:loc_FFF2E12E
  FFF2E129  755776            cmp     #76h, r7 ; 'v'
  FFF2E12C  2113              bne.b   loc_FFF2E13F  ; XREF OUT: 0xFFF2E13F:loc_FFF2E13F
loc_FFF2E12E:
  ; XREF IN: 0xFFF2E124(Code_Near_Jump), 0xFFF2E128(Code_Near_Jump)
  FFF2E12E  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E134  5C25              movu.w  [r2], r5
  FFF2E136  75556C            cmp     #6Ch, r5 ; 'l'
  FFF2E139  3A7B02            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E13C  387D02            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E13F:
  ; XREF IN: 0xFFF2E12C(Code_Near_Jump)
  FFF2E13F  75574E            cmp     #4Eh, r7 ; 'N'
  FFF2E142  211B              bne.b   loc_FFF2E15D  ; XREF OUT: 0xFFF2E15D:loc_FFF2E15D
  FFF2E144  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E14A  5C25              movu.w  [r2], r5
  FFF2E14C  755526            cmp     #26h, r5 ; '&'
  FFF2E14F  3B6A02            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E152  B905              movu.w  1Ch+var_14[sp], r5
  FFF2E154  7555F4            cmp     #-0Ch, r5
  FFF2E157  3A5D02            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E15A  385F02            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E15D:
  ; XREF IN: 0xFFF2E142(Code_Near_Jump)
  FFF2E15D  755777            cmp     #77h, r7 ; 'w'
  FFF2E160  3AF000            beq.w   loc_FFF2E250  ; XREF OUT: 0xFFF2E250:loc_FFF2E250
  FFF2E163  755778            cmp     #78h, r7 ; 'x'
  FFF2E166  2041              beq.b   loc_FFF2E1A7  ; XREF OUT: 0xFFF2E1A7:loc_FFF2E1A7
  FFF2E168  755779            cmp     #79h, r7 ; 'y'
  FFF2E16B  3A8900            beq.w   loc_FFF2E1F4  ; XREF OUT: 0xFFF2E1F4:loc_FFF2E1F4
  FFF2E16E  75577A            cmp     #7Ah, r7 ; 'z'
  FFF2E171  3ADF00            beq.w   loc_FFF2E250  ; XREF OUT: 0xFFF2E250:loc_FFF2E250
  FFF2E174  75577B            cmp     #7Bh, r7 ; '{'
  FFF2E177  3AF900            beq.w   loc_FFF2E270  ; XREF OUT: 0xFFF2E270:loc_FFF2E270
  FFF2E17A  75577C            cmp     #7Ch, r7 ; '|'
  FFF2E17D  3A5301            beq.w   loc_FFF2E2D0  ; XREF OUT: 0xFFF2E2D0:loc_FFF2E2D0
  FFF2E180  75577D            cmp     #7Dh, r7 ; '}'
  FFF2E183  3A7601            beq.w   loc_FFF2E2F9  ; XREF OUT: 0xFFF2E2F9:loc_FFF2E2F9
  FFF2E186  75577E            cmp     #7Eh, r7 ; '~'
  FFF2E189  3AA701            beq.w   loc_FFF2E330  ; XREF OUT: 0xFFF2E330:loc_FFF2E330
  FFF2E18C  75577F            cmp     #7Fh, r7
  FFF2E18F  3AB801            beq.w   loc_FFF2E347  ; XREF OUT: 0xFFF2E347:loc_FFF2E347
  FFF2E192  755719            cmp     #19h, r7
  FFF2E195  3AC801            beq.w   loc_FFF2E35D  ; XREF OUT: 0xFFF2E35D:loc_FFF2E35D
  FFF2E198  755780            cmp     #-80h, r7
  FFF2E19B  3AD101            beq.w   loc_FFF2E36C  ; XREF OUT: 0xFFF2E36C:loc_FFF2E36C
  FFF2E19E  755781            cmp     #-7Fh, r7
  FFF2E1A1  3AFD01            beq.w   loc_FFF2E39E  ; XREF OUT: 0xFFF2E39E:loc_FFF2E39E
  FFF2E1A4  381302            bra.w   loc_FFF2E3B7  ; XREF OUT: 0xFFF2E3B7:loc_FFF2E3B7
loc_FFF2E1A7:
  ; XREF IN: 0xFFF2E166(Code_Near_Jump)
  FFF2E1A7  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E1AD  5C24              movu.w  [r2], r4
  FFF2E1AF  755435            cmp     #35h, r4 ; '5'
  FFF2E1B2  210D              bne.b   loc_FFF2E1BF  ; XREF OUT: 0xFFF2E1BF:loc_FFF2E1BF
  FFF2E1B4  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2E1BA  F457              btst    #7, [r5].b
  FFF2E1BC  3BFD01            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E1BF:
  ; XREF IN: 0xFFF2E1B2(Code_Near_Jump)
  FFF2E1BF  755435            cmp     #35h, r4 ; '5'
  FFF2E1C2  2111              bne.b   loc_FFF2E1D3  ; XREF OUT: 0xFFF2E1D3:loc_FFF2E1D3
  FFF2E1C4  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E1CA  EC35              mov.l   [r3], r5
  FFF2E1CC  6105              cmp     #0, r5
  FFF2E1CE  2B05              ble.b   loc_FFF2E1D3  ; XREF OUT: 0xFFF2E1D3:loc_FFF2E1D3
  FFF2E1D0  38E401            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E1D3:
  ; XREF IN: 0xFFF2E1C2(Code_Near_Jump), 0xFFF2E1CE(Code_Near_Jump)
  FFF2E1D3  755472            cmp     #72h, r4 ; 'r'
  FFF2E1D6  3BDA00            bne.w   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
  FFF2E1D9  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E1DF  EC35              mov.l   [r3], r5
  FFF2E1E1  6115              cmp     #1, r5
  FFF2E1E3  2A05              bgt.b   loc_FFF2E1E8  ; XREF OUT: 0xFFF2E1E8:loc_FFF2E1E8
  FFF2E1E5  38CB00            bra.w   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
loc_FFF2E1E8:
  ; XREF IN: 0xFFF2E1E3(Code_Near_Jump)
  FFF2E1E8  0548D403          bsr.a   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF2E1EC  6101              cmp     #0, r1
  FFF2E1EE  3BC601            bne.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E1F1  38BF00            bra.w   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
loc_FFF2E1F4:
  ; XREF IN: 0xFFF2E16B(Code_Near_Jump)
  FFF2E1F4  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E1FA  5C24              movu.w  [r2], r4
  FFF2E1FC  755435            cmp     #35h, r4 ; '5'
  FFF2E1FF  210D              bne.b   loc_FFF2E20C  ; XREF OUT: 0xFFF2E20C:loc_FFF2E20C
  FFF2E201  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2E207  F457              btst    #7, [r5].b
  FFF2E209  3BB001            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E20C:
  ; XREF IN: 0xFFF2E1FF(Code_Near_Jump)
  FFF2E20C  755434            cmp     #34h, r4 ; '4'
  FFF2E20F  2111              bne.b   loc_FFF2E220  ; XREF OUT: 0xFFF2E220:loc_FFF2E220
  FFF2E211  FB320C210000      mov.l   #byte_210C, r3  ; XREF OUT: 0x0000210C:byte_210C
  FFF2E217  EC35              mov.l   [r3], r5
  FFF2E219  6105              cmp     #0, r5
  FFF2E21B  2B05              ble.b   loc_FFF2E220  ; XREF OUT: 0xFFF2E220:loc_FFF2E220
  FFF2E21D  389701            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E220:
  ; XREF IN: 0xFFF2E20F(Code_Near_Jump), 0xFFF2E21B(Code_Near_Jump)
  FFF2E220  755435            cmp     #35h, r4 ; '5'
  FFF2E223  2111              bne.b   loc_FFF2E234  ; XREF OUT: 0xFFF2E234:loc_FFF2E234
  FFF2E225  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E22B  EC35              mov.l   [r3], r5
  FFF2E22D  6105              cmp     #0, r5
  FFF2E22F  2B05              ble.b   loc_FFF2E234  ; XREF OUT: 0xFFF2E234:loc_FFF2E234
  FFF2E231  388301            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E234:
  ; XREF IN: 0xFFF2E223(Code_Near_Jump), 0xFFF2E22F(Code_Near_Jump)
  FFF2E234  755472            cmp     #72h, r4 ; 'r'
  FFF2E237  2179              bne.b   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
  FFF2E239  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E23F  EC35              mov.l   [r3], r5
  FFF2E241  6115              cmp     #1, r5
  FFF2E243  2B6D              ble.b   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
  FFF2E245  05EBD303          bsr.a   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF2E249  6101              cmp     #0, r1
  FFF2E24B  3B6901            bne.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E24E  2E62              bra.b   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
loc_FFF2E250:
  ; XREF IN: 0xFFF2E160(Code_Near_Jump), 0xFFF2E171(Code_Near_Jump)
  FFF2E250  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E256  5C25              movu.w  [r2], r5
  FFF2E258  755534            cmp     #34h, r5 ; '4'
  FFF2E25B  3B5E01            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E25E  FB320C210000      mov.l   #byte_210C, r3  ; XREF OUT: 0x0000210C:byte_210C
  FFF2E264  EC35              mov.l   [r3], r5
  FFF2E266  6105              cmp     #0, r5
  FFF2E268  2B05              ble.b   loc_FFF2E26D  ; XREF OUT: 0xFFF2E26D:loc_FFF2E26D
  FFF2E26A  384A01            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E26D:
  ; XREF IN: 0xFFF2E268(Code_Near_Jump)
  FFF2E26D  384C01            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E270:
  ; XREF IN: 0xFFF2E177(Code_Near_Jump)
  FFF2E270  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E276  5C24              movu.w  [r2], r4
  FFF2E278  755435            cmp     #35h, r4 ; '5'
  FFF2E27B  210D              bne.b   loc_FFF2E288  ; XREF OUT: 0xFFF2E288:loc_FFF2E288
  FFF2E27D  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2E283  F457              btst    #7, [r5].b
  FFF2E285  3B3401            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E288:
  ; XREF IN: 0xFFF2E27B(Code_Near_Jump)
  FFF2E288  755435            cmp     #35h, r4 ; '5'
  FFF2E28B  2111              bne.b   loc_FFF2E29C  ; XREF OUT: 0xFFF2E29C:loc_FFF2E29C
  FFF2E28D  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E293  EC35              mov.l   [r3], r5
  FFF2E295  6105              cmp     #0, r5
  FFF2E297  2B05              ble.b   loc_FFF2E29C  ; XREF OUT: 0xFFF2E29C:loc_FFF2E29C
  FFF2E299  381B01            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E29C:
  ; XREF IN: 0xFFF2E28B(Code_Near_Jump), 0xFFF2E297(Code_Near_Jump)
  FFF2E29C  755472            cmp     #72h, r4 ; 'r'
  FFF2E29F  2111              bne.b   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
  FFF2E2A1  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E2A7  EC35              mov.l   [r3], r5
  FFF2E2A9  6115              cmp     #1, r5
  FFF2E2AB  2B05              ble.b   loc_FFF2E2B0  ; XREF OUT: 0xFFF2E2B0:loc_FFF2E2B0
  FFF2E2AD  380701            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E2B0:
  ; XREF IN: 0xFFF2E1D6(Code_Near_Jump), 0xFFF2E1E5(Code_Near_Jump), 0xFFF2E1F1(Code_Near_Jump), 0xFFF2E237(Code_Near_Jump), 0xFFF2E243(Code_Near_Jump), 0xFFF2E24E(Code_Near_Jump), 0xFFF2E29F(Code_Near_Jump), 0xFFF2E2AB(Code_Near_Jump)
  FFF2E2B0  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E2B6  5C25              movu.w  [r2], r5
  FFF2E2B8  755573            cmp     #73h, r5 ; 's'
  FFF2E2BB  3BFE00            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E2BE  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF2E2C4  EC35              mov.l   [r3], r5
  FFF2E2C6  6105              cmp     #0, r5
  FFF2E2C8  2B05              ble.b   loc_FFF2E2CD  ; XREF OUT: 0xFFF2E2CD:loc_FFF2E2CD
  FFF2E2CA  38EA00            bra.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
loc_FFF2E2CD:
  ; XREF IN: 0xFFF2E2C8(Code_Near_Jump)
  FFF2E2CD  38EC00            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E2D0:
  ; XREF IN: 0xFFF2E17D(Code_Near_Jump)
  FFF2E2D0  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E2D6  5C25              movu.w  [r2], r5
  FFF2E2D8  755537            cmp     #37h, r5 ; '7'
  FFF2E2DB  3BDE00            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E2DE  FB2220340000      mov.l   #byte_3420, r2  ; XREF OUT: 0x00003420:byte_3420
  FFF2E2E4  5C25              movu.w  [r2], r5
  FFF2E2E6  FB32A8170000      mov.l   #byte_17A8, r3  ; XREF OUT: 0x000017A8:byte_17A8
  FFF2E2EC  751518            mul     #18h, r5
  FFF2E2EF  FEC534            movu.b  [r5, r3], r4
  FFF2E2F2  6114              cmp     #1, r4
  FFF2E2F4  2013              beq.b   loc_FFF2E307  ; XREF OUT: 0xFFF2E307:loc_FFF2E307
  FFF2E2F6  38C300            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E2F9:
  ; XREF IN: 0xFFF2E183(Code_Near_Jump)
  FFF2E2F9  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E2FF  5C25              movu.w  [r2], r5
  FFF2E301  755537            cmp     #37h, r5 ; '7'
  FFF2E304  3BB500            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E307:
  ; XREF IN: 0xFFF2E2F4(Code_Near_Jump)
  FFF2E307  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF2E30D  5845              movu.b  [r4], r5
  FFF2E30F  6105              cmp     #0, r5
  FFF2E311  3BA800            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E314  FB424AC30000      mov.l   #byte_C34A, r4  ; XREF OUT: 0x0000C34A:byte_C34A
  FFF2E31A  594599            movu.b  99h[r4], r5
  FFF2E31D  6105              cmp     #0, r5
  FFF2E31F  3B9A00            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E322  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2E328  F457              btst    #7, [r5].b
  FFF2E32A  3A8A00            beq.w   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E32D  388C00            bra.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E330:
  ; XREF IN: 0xFFF2E189(Code_Near_Jump)
  FFF2E330  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E336  5C25              movu.w  [r2], r5
  FFF2E338  755577            cmp     #77h, r5 ; 'w'
  FFF2E33B  3B7E00            bne.w   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E33E  592524            movu.b  24h[r2], r5
  FFF2E341  6125              cmp     #2, r5
  FFF2E343  2071              beq.b   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E345  2E74              bra.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E347:
  ; XREF IN: 0xFFF2E18F(Code_Near_Jump)
  FFF2E347  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E34D  5C25              movu.w  [r2], r5
  FFF2E34F  755577            cmp     #77h, r5 ; 'w'
  FFF2E352  2167              bne.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E354  592524            movu.b  24h[r2], r5
  FFF2E357  6135              cmp     #3, r5
  FFF2E359  205B              beq.b   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E35B  2E5E              bra.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E35D:
  ; XREF IN: 0xFFF2E195(Code_Near_Jump)
  FFF2E35D  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E363  5C25              movu.w  [r2], r5
  FFF2E365  755577            cmp     #77h, r5 ; 'w'
  FFF2E368  204C              beq.b   loc_FFF2E3B4  ; XREF OUT: 0xFFF2E3B4:loc_FFF2E3B4
  FFF2E36A  2E4F              bra.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E36C:
  ; XREF IN: 0xFFF2E19B(Code_Near_Jump)
  FFF2E36C  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E372  5C25              movu.w  [r2], r5
  FFF2E374  755577            cmp     #77h, r5 ; 'w'
  FFF2E377  2142              bne.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E379  592524            movu.b  24h[r2], r5
  FFF2E37C  6608              mov.l   #0, r8
  FFF2E37E  6105              cmp     #0, r5
  FFF2E380  2114              bne.b   loc_FFF2E394  ; XREF OUT: 0xFFF2E394:loc_FFF2E394
  FFF2E382  FB424AC30000      mov.l   #byte_C34A, r4  ; XREF OUT: 0x0000C34A:byte_C34A
  FFF2E388  5845              movu.b  [r4], r5
  FFF2E38A  6105              cmp     #0, r5
  FFF2E38C  202B              beq.b   loc_FFF2E3B7  ; XREF OUT: 0xFFF2E3B7:loc_FFF2E3B7
  FFF2E38E  6125              cmp     #2, r5
  FFF2E390  2027              beq.b   loc_FFF2E3B7  ; XREF OUT: 0xFFF2E3B7:loc_FFF2E3B7
  FFF2E392  2E27              bra.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E394:
  ; XREF IN: 0xFFF2E380(Code_Near_Jump)
  FFF2E394  6125              cmp     #2, r5
  FFF2E396  2021              beq.b   loc_FFF2E3B7  ; XREF OUT: 0xFFF2E3B7:loc_FFF2E3B7
  FFF2E398  6135              cmp     #3, r5
  FFF2E39A  201D              beq.b   loc_FFF2E3B7  ; XREF OUT: 0xFFF2E3B7:loc_FFF2E3B7
  FFF2E39C  2E1D              bra.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E39E:
  ; XREF IN: 0xFFF2E1A1(Code_Near_Jump)
  FFF2E39E  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E3A4  5C25              movu.w  [r2], r5
  FFF2E3A6  755577            cmp     #77h, r5 ; 'w'
  FFF2E3A9  2110              bne.b   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E3AB  592524            movu.b  24h[r2], r5
  FFF2E3AE  6125              cmp     #2, r5
  FFF2E3B0  11                beq.s   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
  FFF2E3B1  6135              cmp     #3, r5
  FFF2E3B3  16                beq.s   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E3B4:
  ; XREF IN: 0xFFF2E098(Code_Near_Jump), 0xFFF2E0AE(Code_Near_Jump), 0xFFF2E0C4(Code_Near_Jump), 0xFFF2E0D9(Code_Near_Jump), 0xFFF2E0DF(Code_Near_Jump), 0xFFF2E0E5(Code_Near_Jump), 0xFFF2E0EB(Code_Near_Jump), 0xFFF2E105(Code_Near_Jump), ... (+16)
  FFF2E3B4  6608              mov.l   #0, r8
  FFF2E3B6  0B                bra.s   loc_FFF2E3B9  ; XREF OUT: 0xFFF2E3B9:loc_FFF2E3B9
loc_FFF2E3B7:
  ; XREF IN: 0xFFF2E044(Code_Near_Jump), 0xFFF2E1A4(Code_Near_Jump), 0xFFF2E38C(Code_Near_Jump), 0xFFF2E390(Code_Near_Jump), 0xFFF2E396(Code_Near_Jump), 0xFFF2E39A(Code_Near_Jump)
  FFF2E3B7  6618              mov.l   #1, r8
loc_FFF2E3B9:
  ; XREF IN: 0xFFF2DFE2(Code_Near_Jump), 0xFFF2DFFE(Code_Near_Jump), 0xFFF2E03A(Code_Near_Jump), 0xFFF2E047(Code_Near_Jump), 0xFFF2E067(Code_Near_Jump), 0xFFF2E08F(Code_Near_Jump), 0xFFF2E09B(Code_Near_Jump), 0xFFF2E0B1(Code_Near_Jump), ... (+33)
  FFF2E3B9  5B81              movu.b  r8, r1
  FFF2E3BB  3F6907            rtsd    #1Ch, r6-r9
