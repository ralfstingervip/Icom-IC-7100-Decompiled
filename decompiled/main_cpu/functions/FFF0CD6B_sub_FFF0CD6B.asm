; ============================================================================
; Function: sub_FFF0CD6B
; Address:  0xFFF0CD6B - 0xFFF0CE27 (size=494 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF0CCC2 (sub_FFF0CAC9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0CFC1 (sub_FFF0CFC1) [Code_Near_Call]
;   -> 0xFFF0CE27 (sub_FFF0CE27) [Code_Near_Call]
;   -> 0xFFF0CEE9 (sub_FFF0CEE9) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0CD6B..0xFFF0CE27 ---
sub_FFF0CD6B:
  ; XREF IN: 0xFFF0CCC2(Code_Near_Call)
  FFF0CD6B  6040              sub     #4, sp
  FFF0CD6D  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CD73  B3C5              movu.b  0Eh[r4], r5
  FFF0CD75  7555E2            cmp     #-1Eh, r5
  FFF0CD78  2011              beq.b   loc_FFF0CD89  ; XREF OUT: 0xFFF0CD89:loc_FFF0CD89
  FFF0CD7A  7555E3            cmp     #-1Dh, r5
  FFF0CD7D  3A9900            beq.w   loc_FFF0CE16  ; XREF OUT: 0xFFF0CE16:loc_FFF0CE16
  FFF0CD80  7555E4            cmp     #-1Ch, r5
  FFF0CD83  3A9700            beq.w   loc_FFF0CE1A  ; XREF OUT: 0xFFF0CE1A:loc_FFF0CE1A
  FFF0CD86  389900            bra.w   loc_FFF0CE1F  ; XREF OUT: 0xFFF0CE1F:loc_FFF0CE1F
loc_FFF0CD89:
  ; XREF IN: 0xFFF0CD78(Code_Near_Jump)
  FFF0CD89  3C4EE3            mov.b   #-1Dh, 0Eh[r4]
  FFF0CD8C  393502            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CD8F  7FB8              clrpsw  i
loc_FFF0CD91:
  ; XREF IN: 0xFFF0CD96(Code_Near_Jump)
  FFF0CD91  FD6A05            mvfc    psw, r5
  FFF0CD94  7D05              btst    #10h, r5
  FFF0CD96  21FB              bne.b   loc_FFF0CD91  ; XREF OUT: 0xFFF0CD91:loc_FFF0CD91
  FFF0CD98  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CD9E  6615              mov.l   #1, r5
  FFF0CDA0  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CDA6  E7F501            mov.l   r5, 4[r15]
  FFF0CDA9  FB1E508208        mov.l   #SCI2_BASE, r1  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CDAE  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CDB3  F11E02            bclr    #6, 2[r1].b
  FFF0CDB6  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CDBA  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CDBD  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CDC1  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CDC4  F11C02            bclr    #4, 2[r1].b
  FFF0CDC7  FD6A03            mvfc    psw, r3
  FFF0CDCA  7D03              btst    #10h, r3
  FFF0CDCC  1B                bne.s   loc_FFF0CDCF  ; XREF OUT: 0xFFF0CDCF:loc_FFF0CDCF
  FFF0CDCD  6605              mov.l   #0, r5
loc_FFF0CDCF:
  ; XREF IN: 0xFFF0CDCC(Code_Near_Jump)
  FFF0CDCF  C305              mov.b   r5, 4+var_4[sp]
  FFF0CDD1  7FB8              clrpsw  i
loc_FFF0CDD3:
  ; XREF IN: 0xFFF0CDD8(Code_Near_Jump)
  FFF0CDD3  FD6A05            mvfc    psw, r5
  FFF0CDD6  7D05              btst    #10h, r5
  FFF0CDD8  21FB              bne.b   loc_FFF0CDD3  ; XREF OUT: 0xFFF0CDD3:loc_FFF0CDD3
  FFF0CDDA  B115              movu.b  4[r1], r5
  FFF0CDDC  FD74C538          tst     #38h, r5 ; '8'
  FFF0CDE0  2012              beq.b   loc_FFF0CDF2  ; XREF OUT: 0xFFF0CDF2:loc_FFF0CDF2
  FFF0CDE2  B115              movu.b  4[r1], r5
  FFF0CDE4  7625C700          and     #0C7h, r5
  FFF0CDE8  8115              mov.b   r5, 4[r1]
loc_FFF0CDEA:
  ; XREF IN: 0xFFF0CDF0(Code_Near_Jump)
  FFF0CDEA  B115              movu.b  4[r1], r5
  FFF0CDEC  FD74C538          tst     #38h, r5 ; '8'
  FFF0CDF0  21FA              bne.b   loc_FFF0CDEA  ; XREF OUT: 0xFFF0CDEA:loc_FFF0CDEA
loc_FFF0CDF2:
  ; XREF IN: 0xFFF0CDE0(Code_Near_Jump)
  FFF0CDF2  5805              movu.b  4+var_4[sp], r5
  FFF0CDF4  6105              cmp     #0, r5
  FFF0CDF6  13                beq.s   loc_FFF0CDF9  ; XREF OUT: 0xFFF0CDF9:loc_FFF0CDF9
  FFF0CDF7  7FA8              setpsw  i
loc_FFF0CDF9:
  ; XREF IN: 0xFFF0CDF6(Code_Near_Jump)
  FFF0CDF9  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CDFC  F11702            bset    #7, 2[r1].b
  FFF0CDFF  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CE03  ECF4              mov.l   [r15], r4
  FFF0CE05  C44103            mov.b   [r4], 3[r1]
  FFF0CE08  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CE0B  F11202            bset    #2, 2[r1].b
  FFF0CE0E  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CE12  7FA8              setpsw  i
  FFF0CE14  2E10              bra.b   loc_FFF0CE24  ; XREF OUT: 0xFFF0CE24:loc_FFF0CE24
loc_FFF0CE16:
  ; XREF IN: 0xFFF0CD7D(Code_Near_Jump)
  FFF0CE16  6240              add     #4, sp
  FFF0CE18  2E42              bra.b   loc_FFF0CE5A  ; XREF OUT: 0xFFF0CE5A:loc_FFF0CE5A
loc_FFF0CE1A:
  ; XREF IN: 0xFFF0CD83(Code_Near_Jump)
  FFF0CE1A  6240              add     #4, sp
  FFF0CE1C  380201            bra.w   loc_FFF0CF1E  ; XREF OUT: 0xFFF0CF1E:loc_FFF0CF1E
loc_FFF0CE1F:
  ; XREF IN: 0xFFF0CD86(Code_Near_Jump)
  FFF0CE1F  6240              add     #4, sp
  FFF0CE21  388C01            bra.w   loc_FFF0CFAD  ; XREF OUT: 0xFFF0CFAD:loc_FFF0CFAD
loc_FFF0CE24:
  ; XREF IN: 0xFFF0CE14(Code_Near_Jump)
  FFF0CE24  6240              add     #4, sp
  FFF0CE26  02                rts
; --- Chunk 0xFFF0CE5A..0xFFF0CEE9 ---
loc_FFF0CE5A:
  ; XREF IN: 0xFFF0CE18(Code_Near_Jump)
  FFF0CE5A  6040              sub     #4, sp
  FFF0CE5C  39CBFF            bsr.w   sub_FFF0CE27  ; XREF OUT: 0xFFF0CE27:sub_FFF0CE27
  FFF0CE5F  396201            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CE62  7FB8              clrpsw  i
loc_FFF0CE64:
  ; XREF IN: 0xFFF0CE69(Code_Near_Jump)
  FFF0CE64  FD6A05            mvfc    psw, r5
  FFF0CE67  7D05              btst    #10h, r5
  FFF0CE69  21FB              bne.b   loc_FFF0CE64  ; XREF OUT: 0xFFF0CE64:loc_FFF0CE64
  FFF0CE6B  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CE71  6615              mov.l   #1, r5
  FFF0CE73  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CE79  E7F501            mov.l   r5, 4[r15]
  FFF0CE7C  FB1E508208        mov.l   #SCI2_BASE, r1  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CE81  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CE86  F11E02            bclr    #6, 2[r1].b
  FFF0CE89  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CE8D  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CE90  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CE94  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CE97  F11C02            bclr    #4, 2[r1].b
  FFF0CE9A  FD6A03            mvfc    psw, r3
  FFF0CE9D  7D03              btst    #10h, r3
  FFF0CE9F  1B                bne.s   loc_FFF0CEA2  ; XREF OUT: 0xFFF0CEA2:loc_FFF0CEA2
  FFF0CEA0  6605              mov.l   #0, r5
loc_FFF0CEA2:
  ; XREF IN: 0xFFF0CE9F(Code_Near_Jump)
  FFF0CEA2  C305              mov.b   r5, 4+var_4[sp]
  FFF0CEA4  7FB8              clrpsw  i
loc_FFF0CEA6:
  ; XREF IN: 0xFFF0CEAB(Code_Near_Jump)
  FFF0CEA6  FD6A05            mvfc    psw, r5
  FFF0CEA9  7D05              btst    #10h, r5
  FFF0CEAB  21FB              bne.b   loc_FFF0CEA6  ; XREF OUT: 0xFFF0CEA6:loc_FFF0CEA6
  FFF0CEAD  B115              movu.b  4[r1], r5
  FFF0CEAF  FD74C538          tst     #38h, r5 ; '8'
  FFF0CEB3  2012              beq.b   loc_FFF0CEC5  ; XREF OUT: 0xFFF0CEC5:loc_FFF0CEC5
  FFF0CEB5  B115              movu.b  4[r1], r5
  FFF0CEB7  7625C700          and     #0C7h, r5
  FFF0CEBB  8115              mov.b   r5, 4[r1]
loc_FFF0CEBD:
  ; XREF IN: 0xFFF0CEC3(Code_Near_Jump)
  FFF0CEBD  B115              movu.b  4[r1], r5
  FFF0CEBF  FD74C538          tst     #38h, r5 ; '8'
  FFF0CEC3  21FA              bne.b   loc_FFF0CEBD  ; XREF OUT: 0xFFF0CEBD:loc_FFF0CEBD
loc_FFF0CEC5:
  ; XREF IN: 0xFFF0CEB3(Code_Near_Jump)
  FFF0CEC5  5805              movu.b  4+var_4[sp], r5
  FFF0CEC7  6105              cmp     #0, r5
  FFF0CEC9  13                beq.s   loc_FFF0CECC  ; XREF OUT: 0xFFF0CECC:loc_FFF0CECC
  FFF0CECA  7FA8              setpsw  i
loc_FFF0CECC:
  ; XREF IN: 0xFFF0CEC9(Code_Near_Jump)
  FFF0CECC  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CECF  F11702            bset    #7, 2[r1].b
  FFF0CED2  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CED6  ECF4              mov.l   [r15], r4
  FFF0CED8  C44103            mov.b   [r4], 3[r1]
  FFF0CEDB  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CEDE  F11202            bset    #2, 2[r1].b
  FFF0CEE1  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CEE5  7FA8              setpsw  i
  FFF0CEE7  6701              rtsd    #1
; --- Chunk 0xFFF0CF1E..0xFFF0CFC1 ---
loc_FFF0CF1E:
  ; XREF IN: 0xFFF0CE1C(Code_Near_Jump)
  FFF0CF1E  6040              sub     #4, sp
  FFF0CF20  39C9FF            bsr.w   sub_FFF0CEE9  ; XREF OUT: 0xFFF0CEE9:sub_FFF0CEE9
  FFF0CF23  399E00            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CF26  7FB8              clrpsw  i
loc_FFF0CF28:
  ; XREF IN: 0xFFF0CF2D(Code_Near_Jump)
  FFF0CF28  FD6A05            mvfc    psw, r5
  FFF0CF2B  7D05              btst    #10h, r5
  FFF0CF2D  21FB              bne.b   loc_FFF0CF28  ; XREF OUT: 0xFFF0CF28:loc_FFF0CF28
  FFF0CF2F  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CF35  6615              mov.l   #1, r5
  FFF0CF37  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CF3D  E7F501            mov.l   r5, 4[r15]
  FFF0CF40  FB1E508208        mov.l   #SCI2_BASE, r1  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CF45  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CF4A  F11E02            bclr    #6, 2[r1].b
  FFF0CF4D  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CF51  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CF54  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CF58  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CF5B  F11C02            bclr    #4, 2[r1].b
  FFF0CF5E  FD6A03            mvfc    psw, r3
  FFF0CF61  7D03              btst    #10h, r3
  FFF0CF63  1B                bne.s   loc_FFF0CF66  ; XREF OUT: 0xFFF0CF66:loc_FFF0CF66
  FFF0CF64  6605              mov.l   #0, r5
loc_FFF0CF66:
  ; XREF IN: 0xFFF0CF63(Code_Near_Jump)
  FFF0CF66  C305              mov.b   r5, 4+var_4[sp]
  FFF0CF68  7FB8              clrpsw  i
loc_FFF0CF6A:
  ; XREF IN: 0xFFF0CF6F(Code_Near_Jump)
  FFF0CF6A  FD6A05            mvfc    psw, r5
  FFF0CF6D  7D05              btst    #10h, r5
  FFF0CF6F  21FB              bne.b   loc_FFF0CF6A  ; XREF OUT: 0xFFF0CF6A:loc_FFF0CF6A
  FFF0CF71  B115              movu.b  4[r1], r5
  FFF0CF73  FD74C538          tst     #38h, r5 ; '8'
  FFF0CF77  2012              beq.b   loc_FFF0CF89  ; XREF OUT: 0xFFF0CF89:loc_FFF0CF89
  FFF0CF79  B115              movu.b  4[r1], r5
  FFF0CF7B  7625C700          and     #0C7h, r5
  FFF0CF7F  8115              mov.b   r5, 4[r1]
loc_FFF0CF81:
  ; XREF IN: 0xFFF0CF87(Code_Near_Jump)
  FFF0CF81  B115              movu.b  4[r1], r5
  FFF0CF83  FD74C538          tst     #38h, r5 ; '8'
  FFF0CF87  21FA              bne.b   loc_FFF0CF81  ; XREF OUT: 0xFFF0CF81:loc_FFF0CF81
loc_FFF0CF89:
  ; XREF IN: 0xFFF0CF77(Code_Near_Jump)
  FFF0CF89  5805              movu.b  4+var_4[sp], r5
  FFF0CF8B  6105              cmp     #0, r5
  FFF0CF8D  13                beq.s   loc_FFF0CF90  ; XREF OUT: 0xFFF0CF90:loc_FFF0CF90
  FFF0CF8E  7FA8              setpsw  i
loc_FFF0CF90:
  ; XREF IN: 0xFFF0CF8D(Code_Near_Jump)
  FFF0CF90  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CF93  F11702            bset    #7, 2[r1].b
  FFF0CF96  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CF9A  ECF4              mov.l   [r15], r4
  FFF0CF9C  C44103            mov.b   [r4], 3[r1]
  FFF0CF9F  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CFA2  F11202            bset    #2, 2[r1].b
  FFF0CFA5  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CFA9  7FA8              setpsw  i
  FFF0CFAB  6701              rtsd    #1
loc_FFF0CFAD:
  ; XREF IN: 0xFFF0CE21(Code_Near_Jump)
  FFF0CFAD  6603              mov.l   #0, r3
  FFF0CFAF  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CFB5  FF0533            sub     r3, r3, r5
  FFF0CFB8  F14E13            bclr    #6, 13h[r4].b
  FFF0CFBB  A0C5              mov.l   r5, 8[r4]
  FFF0CFBD  F14411            bset    #4, 11h[r4].b
  FFF0CFC0  02                rts
