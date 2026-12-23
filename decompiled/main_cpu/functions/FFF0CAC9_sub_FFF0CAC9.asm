; ============================================================================
; Function: sub_FFF0CAC9
; Address:  0xFFF0CAC9 - 0xFFF0CD6B (size=674 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C7B5 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0C93D (sub_FFF0C94B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C192 (sub_FFF0C192) [Code_Near_Call]
;   -> 0xFFF0CFC1 (sub_FFF0CFC1) [Code_Near_Call]
;   -> 0xFFF0CD6B (sub_FFF0CD6B) [Code_Near_Call]
; ============================================================================

sub_FFF0CAC9:
  ; XREF IN: 0xFFF0C7B5(Code_Near_Call), 0xFFF0C93D(Code_Near_Call)
  FFF0CAC9  7EA6              push.l  r6
  FFF0CACB  6040              sub     #4, sp
  FFF0CACD  39C5F6            bsr.w   sub_FFF0C192  ; XREF OUT: 0xFFF0C192:sub_FFF0C192
  FFF0CAD0  6101              cmp     #0, r1
  FFF0CAD2  3B9602            bne.w   loc_FFF0CD68  ; XREF OUT: 0xFFF0CD68:loc_FFF0CD68
  FFF0CAD5  FB6274030000      mov.l   #byte_374, r6  ; XREF OUT: 0x00000374:byte_374
  FFF0CADB  F56713            btst    #7, 13h[r6].b
  FFF0CADE  FCDB52            scgeu.l r5
  FFF0CAE1  3A9A00            beq.w   loc_FFF0CB7B  ; XREF OUT: 0xFFF0CB7B:loc_FFF0CB7B
  FFF0CAE4  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CAEA  3C4EE1            mov.b   #-1Fh, 0Eh[r4]
  FFF0CAED  39D404            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CAF0  7FB8              clrpsw  i
loc_FFF0CAF2:
  ; XREF IN: 0xFFF0CAF7(Code_Near_Jump)
  FFF0CAF2  FD6A05            mvfc    psw, r5
  FFF0CAF5  7D05              btst    #10h, r5
  FFF0CAF7  21FB              bne.b   loc_FFF0CAF2  ; XREF OUT: 0xFFF0CAF2:loc_FFF0CAF2
  FFF0CAF9  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CAFF  6615              mov.l   #1, r5
  FFF0CB01  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CB07  E7F501            mov.l   r5, 4[r15]
  FFF0CB0A  FB1E508208        mov.l   #SCI2_BASE, r1  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CB0F  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CB14  F11E02            bclr    #6, 2[r1].b
  FFF0CB17  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CB1B  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CB1E  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CB22  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CB25  F11C02            bclr    #4, 2[r1].b
  FFF0CB28  FD6A03            mvfc    psw, r3
  FFF0CB2B  7D03              btst    #10h, r3
  FFF0CB2D  1B                bne.s   loc_FFF0CB30  ; XREF OUT: 0xFFF0CB30:loc_FFF0CB30
  FFF0CB2E  6605              mov.l   #0, r5
loc_FFF0CB30:
  ; XREF IN: 0xFFF0CB2D(Code_Near_Jump)
  FFF0CB30  C305              mov.b   r5, 4+var_4[sp]
  FFF0CB32  7FB8              clrpsw  i
loc_FFF0CB34:
  ; XREF IN: 0xFFF0CB39(Code_Near_Jump)
  FFF0CB34  FD6A05            mvfc    psw, r5
  FFF0CB37  7D05              btst    #10h, r5
  FFF0CB39  21FB              bne.b   loc_FFF0CB34  ; XREF OUT: 0xFFF0CB34:loc_FFF0CB34
  FFF0CB3B  B115              movu.b  4[r1], r5
  FFF0CB3D  FD74C538          tst     #38h, r5 ; '8'
  FFF0CB41  2012              beq.b   loc_FFF0CB53  ; XREF OUT: 0xFFF0CB53:loc_FFF0CB53
  FFF0CB43  B115              movu.b  4[r1], r5
  FFF0CB45  7625C700          and     #0C7h, r5
  FFF0CB49  8115              mov.b   r5, 4[r1]
loc_FFF0CB4B:
  ; XREF IN: 0xFFF0CB51(Code_Near_Jump)
  FFF0CB4B  B115              movu.b  4[r1], r5
  FFF0CB4D  FD74C538          tst     #38h, r5 ; '8'
  FFF0CB51  21FA              bne.b   loc_FFF0CB4B  ; XREF OUT: 0xFFF0CB4B:loc_FFF0CB4B
loc_FFF0CB53:
  ; XREF IN: 0xFFF0CB41(Code_Near_Jump)
  FFF0CB53  5805              movu.b  4+var_4[sp], r5
  FFF0CB55  6105              cmp     #0, r5
  FFF0CB57  13                beq.s   loc_FFF0CB5A  ; XREF OUT: 0xFFF0CB5A:loc_FFF0CB5A
  FFF0CB58  7FA8              setpsw  i
loc_FFF0CB5A:
  ; XREF IN: 0xFFF0CB57(Code_Near_Jump)
  FFF0CB5A  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CB5D  F11702            bset    #7, 2[r1].b
  FFF0CB60  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CB64  ECF4              mov.l   [r15], r4
  FFF0CB66  C44103            mov.b   [r4], 3[r1]
  FFF0CB69  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CB6C  F11202            bset    #2, 2[r1].b
  FFF0CB6F  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CB73  7FA8              setpsw  i
  FFF0CB75  F16F13            bclr    #7, 13h[r6].b
  FFF0CB78  3F6602            rtsd    #8, r6-r6
loc_FFF0CB7B:
  ; XREF IN: 0xFFF0CAE1(Code_Near_Jump)
  FFF0CB7B  F56413            btst    #4, 13h[r6].b
  FFF0CB7E  FCDB52            scgeu.l r5
  FFF0CB81  3A9A00            beq.w   loc_FFF0CC1B  ; XREF OUT: 0xFFF0CC1B:loc_FFF0CC1B
  FFF0CB84  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CB8A  3C4EE8            mov.b   #-18h, 0Eh[r4]
  FFF0CB8D  393404            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CB90  7FB8              clrpsw  i
loc_FFF0CB92:
  ; XREF IN: 0xFFF0CB97(Code_Near_Jump)
  FFF0CB92  FD6A05            mvfc    psw, r5
  FFF0CB95  7D05              btst    #10h, r5
  FFF0CB97  21FB              bne.b   loc_FFF0CB92  ; XREF OUT: 0xFFF0CB92:loc_FFF0CB92
  FFF0CB99  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CB9F  6615              mov.l   #1, r5
  FFF0CBA1  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CBA7  E7F501            mov.l   r5, 4[r15]
  FFF0CBAA  FB3E508208        mov.l   #SCI2_BASE, r3  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CBAF  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CBB4  F13E02            bclr    #6, 2[r3].b
  FFF0CBB7  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CBBB  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CBBE  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CBC2  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CBC5  F13C02            bclr    #4, 2[r3].b
  FFF0CBC8  FD6A04            mvfc    psw, r4
  FFF0CBCB  7D04              btst    #10h, r4
  FFF0CBCD  1B                bne.s   loc_FFF0CBD0  ; XREF OUT: 0xFFF0CBD0:loc_FFF0CBD0
  FFF0CBCE  6605              mov.l   #0, r5
loc_FFF0CBD0:
  ; XREF IN: 0xFFF0CBCD(Code_Near_Jump)
  FFF0CBD0  C305              mov.b   r5, 4+var_4[sp]
  FFF0CBD2  7FB8              clrpsw  i
loc_FFF0CBD4:
  ; XREF IN: 0xFFF0CBD9(Code_Near_Jump)
  FFF0CBD4  FD6A05            mvfc    psw, r5
  FFF0CBD7  7D05              btst    #10h, r5
  FFF0CBD9  21FB              bne.b   loc_FFF0CBD4  ; XREF OUT: 0xFFF0CBD4:loc_FFF0CBD4
  FFF0CBDB  B135              movu.b  4[r3], r5
  FFF0CBDD  FD74C538          tst     #38h, r5 ; '8'
  FFF0CBE1  2012              beq.b   loc_FFF0CBF3  ; XREF OUT: 0xFFF0CBF3:loc_FFF0CBF3
  FFF0CBE3  B135              movu.b  4[r3], r5
  FFF0CBE5  7625C700          and     #0C7h, r5
  FFF0CBE9  8135              mov.b   r5, 4[r3]
loc_FFF0CBEB:
  ; XREF IN: 0xFFF0CBF1(Code_Near_Jump)
  FFF0CBEB  B135              movu.b  4[r3], r5
  FFF0CBED  FD74C538          tst     #38h, r5 ; '8'
  FFF0CBF1  21FA              bne.b   loc_FFF0CBEB  ; XREF OUT: 0xFFF0CBEB:loc_FFF0CBEB
loc_FFF0CBF3:
  ; XREF IN: 0xFFF0CBE1(Code_Near_Jump)
  FFF0CBF3  5805              movu.b  4+var_4[sp], r5
  FFF0CBF5  6105              cmp     #0, r5
  FFF0CBF7  13                beq.s   loc_FFF0CBFA  ; XREF OUT: 0xFFF0CBFA:loc_FFF0CBFA
  FFF0CBF8  7FA8              setpsw  i
loc_FFF0CBFA:
  ; XREF IN: 0xFFF0CBF7(Code_Near_Jump)
  FFF0CBFA  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CBFD  F13702            bset    #7, 2[r3].b
  FFF0CC00  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CC04  ECF4              mov.l   [r15], r4
  FFF0CC06  C44303            mov.b   [r4], 3[r3]
  FFF0CC09  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CC0C  F13202            bset    #2, 2[r3].b
  FFF0CC0F  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CC13  7FA8              setpsw  i
  FFF0CC15  F16C13            bclr    #4, 13h[r6].b
  FFF0CC18  3F6602            rtsd    #8, r6-r6
loc_FFF0CC1B:
  ; XREF IN: 0xFFF0CB81(Code_Near_Jump)
  FFF0CC1B  F56513            btst    #5, 13h[r6].b
  FFF0CC1E  FCDB52            scgeu.l r5
  FFF0CC21  3A9A00            beq.w   loc_FFF0CCBB  ; XREF OUT: 0xFFF0CCBB:loc_FFF0CCBB
  FFF0CC24  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CC2A  3C4EE6            mov.b   #-1Ah, 0Eh[r4]
  FFF0CC2D  399403            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CC30  7FB8              clrpsw  i
loc_FFF0CC32:
  ; XREF IN: 0xFFF0CC37(Code_Near_Jump)
  FFF0CC32  FD6A05            mvfc    psw, r5
  FFF0CC35  7D05              btst    #10h, r5
  FFF0CC37  21FB              bne.b   loc_FFF0CC32  ; XREF OUT: 0xFFF0CC32:loc_FFF0CC32
  FFF0CC39  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CC3F  6615              mov.l   #1, r5
  FFF0CC41  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CC47  E7F501            mov.l   r5, 4[r15]
  FFF0CC4A  FB3E508208        mov.l   #SCI2_BASE, r3  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CC4F  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CC54  F13E02            bclr    #6, 2[r3].b
  FFF0CC57  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CC5B  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CC5E  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CC62  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CC65  F13C02            bclr    #4, 2[r3].b
  FFF0CC68  FD6A04            mvfc    psw, r4
  FFF0CC6B  7D04              btst    #10h, r4
  FFF0CC6D  1B                bne.s   loc_FFF0CC70  ; XREF OUT: 0xFFF0CC70:loc_FFF0CC70
  FFF0CC6E  6605              mov.l   #0, r5
loc_FFF0CC70:
  ; XREF IN: 0xFFF0CC6D(Code_Near_Jump)
  FFF0CC70  C305              mov.b   r5, 4+var_4[sp]
  FFF0CC72  7FB8              clrpsw  i
loc_FFF0CC74:
  ; XREF IN: 0xFFF0CC79(Code_Near_Jump)
  FFF0CC74  FD6A05            mvfc    psw, r5
  FFF0CC77  7D05              btst    #10h, r5
  FFF0CC79  21FB              bne.b   loc_FFF0CC74  ; XREF OUT: 0xFFF0CC74:loc_FFF0CC74
  FFF0CC7B  B135              movu.b  4[r3], r5
  FFF0CC7D  FD74C538          tst     #38h, r5 ; '8'
  FFF0CC81  2012              beq.b   loc_FFF0CC93  ; XREF OUT: 0xFFF0CC93:loc_FFF0CC93
  FFF0CC83  B135              movu.b  4[r3], r5
  FFF0CC85  7625C700          and     #0C7h, r5
  FFF0CC89  8135              mov.b   r5, 4[r3]
loc_FFF0CC8B:
  ; XREF IN: 0xFFF0CC91(Code_Near_Jump)
  FFF0CC8B  B135              movu.b  4[r3], r5
  FFF0CC8D  FD74C538          tst     #38h, r5 ; '8'
  FFF0CC91  21FA              bne.b   loc_FFF0CC8B  ; XREF OUT: 0xFFF0CC8B:loc_FFF0CC8B
loc_FFF0CC93:
  ; XREF IN: 0xFFF0CC81(Code_Near_Jump)
  FFF0CC93  5805              movu.b  4+var_4[sp], r5
  FFF0CC95  6105              cmp     #0, r5
  FFF0CC97  13                beq.s   loc_FFF0CC9A  ; XREF OUT: 0xFFF0CC9A:loc_FFF0CC9A
  FFF0CC98  7FA8              setpsw  i
loc_FFF0CC9A:
  ; XREF IN: 0xFFF0CC97(Code_Near_Jump)
  FFF0CC9A  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CC9D  F13702            bset    #7, 2[r3].b
  FFF0CCA0  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CCA4  ECF4              mov.l   [r15], r4
  FFF0CCA6  C44303            mov.b   [r4], 3[r3]
  FFF0CCA9  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CCAC  F13202            bset    #2, 2[r3].b
  FFF0CCAF  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CCB3  7FA8              setpsw  i
  FFF0CCB5  F16D13            bclr    #5, 13h[r6].b
  FFF0CCB8  3F6602            rtsd    #8, r6-r6
loc_FFF0CCBB:
  ; XREF IN: 0xFFF0CC21(Code_Near_Jump)
  FFF0CCBB  F56613            btst    #6, 13h[r6].b
  FFF0CCBE  FCDB52            scgeu.l r5
  FFF0CCC1  17                beq.s   loc_FFF0CCC8  ; XREF OUT: 0xFFF0CCC8:loc_FFF0CCC8
  FFF0CCC2  39A900            bsr.w   sub_FFF0CD6B  ; XREF OUT: 0xFFF0CD6B:sub_FFF0CD6B
  FFF0CCC5  3F6602            rtsd    #8, r6-r6
loc_FFF0CCC8:
  ; XREF IN: 0xFFF0CCC1(Code_Near_Jump)
  FFF0CCC8  F56714            btst    #7, 14h[r6].b
  FFF0CCCB  FCDB52            scgeu.l r5
  FFF0CCCE  3A9A00            beq.w   loc_FFF0CD68  ; XREF OUT: 0xFFF0CD68:loc_FFF0CD68
  FFF0CCD1  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CCD7  3C4EE8            mov.b   #-18h, 0Eh[r4]
  FFF0CCDA  39E702            bsr.w   sub_FFF0CFC1  ; XREF OUT: 0xFFF0CFC1:sub_FFF0CFC1
  FFF0CCDD  7FB8              clrpsw  i
loc_FFF0CCDF:
  ; XREF IN: 0xFFF0CCE4(Code_Near_Jump)
  FFF0CCDF  FD6A05            mvfc    psw, r5
  FFF0CCE2  7D05              btst    #10h, r5
  FFF0CCE4  21FB              bne.b   loc_FFF0CCDF  ; XREF OUT: 0xFFF0CCDF:loc_FFF0CCDF
  FFF0CCE6  FBF2A4020000      mov.l   #byte_2A4, r15  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0CCEC  6615              mov.l   #1, r5
  FFF0CCEE  F8F21D8B0000      mov.l   #byte_8B1D, [r15]  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CCF4  E7F501            mov.l   r5, 4[r15]
  FFF0CCF7  FB3E508208        mov.l   #SCI2_BASE, r3  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF0CCFC  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0CD01  F13E02            bclr    #6, 2[r3].b
  FFF0CD04  F22F1B02          bclr    #7, 21Bh[r2].b
  FFF0CD08  F128DF            bclr    #0, 0DFh[r2].b
  FFF0CD0B  F22E1B02          bclr    #6, 21Bh[r2].b
  FFF0CD0F  F128DE            bclr    #0, 0DEh[r2].b
  FFF0CD12  F13C02            bclr    #4, 2[r3].b
  FFF0CD15  FD6A04            mvfc    psw, r4
  FFF0CD18  7D04              btst    #10h, r4
  FFF0CD1A  1B                bne.s   loc_FFF0CD1D  ; XREF OUT: 0xFFF0CD1D:loc_FFF0CD1D
  FFF0CD1B  6605              mov.l   #0, r5
loc_FFF0CD1D:
  ; XREF IN: 0xFFF0CD1A(Code_Near_Jump)
  FFF0CD1D  C305              mov.b   r5, 4+var_4[sp]
  FFF0CD1F  7FB8              clrpsw  i
loc_FFF0CD21:
  ; XREF IN: 0xFFF0CD26(Code_Near_Jump)
  FFF0CD21  FD6A05            mvfc    psw, r5
  FFF0CD24  7D05              btst    #10h, r5
  FFF0CD26  21FB              bne.b   loc_FFF0CD21  ; XREF OUT: 0xFFF0CD21:loc_FFF0CD21
  FFF0CD28  B135              movu.b  4[r3], r5
  FFF0CD2A  FD74C538          tst     #38h, r5 ; '8'
  FFF0CD2E  2012              beq.b   loc_FFF0CD40  ; XREF OUT: 0xFFF0CD40:loc_FFF0CD40
  FFF0CD30  B135              movu.b  4[r3], r5
  FFF0CD32  7625C700          and     #0C7h, r5
  FFF0CD36  8135              mov.b   r5, 4[r3]
loc_FFF0CD38:
  ; XREF IN: 0xFFF0CD3E(Code_Near_Jump)
  FFF0CD38  B135              movu.b  4[r3], r5
  FFF0CD3A  FD74C538          tst     #38h, r5 ; '8'
  FFF0CD3E  21FA              bne.b   loc_FFF0CD38  ; XREF OUT: 0xFFF0CD38:loc_FFF0CD38
loc_FFF0CD40:
  ; XREF IN: 0xFFF0CD2E(Code_Near_Jump)
  FFF0CD40  5805              movu.b  4+var_4[sp], r5
  FFF0CD42  6105              cmp     #0, r5
  FFF0CD44  13                beq.s   loc_FFF0CD47  ; XREF OUT: 0xFFF0CD47:loc_FFF0CD47
  FFF0CD45  7FA8              setpsw  i
loc_FFF0CD47:
  ; XREF IN: 0xFFF0CD44(Code_Near_Jump)
  FFF0CD47  F128E0            bclr    #0, 0E0h[r2].b
  FFF0CD4A  F13702            bset    #7, 2[r3].b
  FFF0CD4D  F2201C02          bset    #0, 21Ch[r2].b
  FFF0CD51  ECF4              mov.l   [r15], r4
  FFF0CD53  C44303            mov.b   [r4], 3[r3]
  FFF0CD56  F128E1            bclr    #0, 0E1h[r2].b
  FFF0CD59  F13202            bset    #2, 2[r3].b
  FFF0CD5C  F2211C02          bset    #1, 21Ch[r2].b
  FFF0CD60  7FA8              setpsw  i
  FFF0CD62  F16F14            bclr    #7, 14h[r6].b
  FFF0CD65  3F6602            rtsd    #8, r6-r6
loc_FFF0CD68:
  ; XREF IN: 0xFFF0CAD2(Code_Near_Jump), 0xFFF0CCCE(Code_Near_Jump)
  FFF0CD68  3F6602            rtsd    #8, r6-r6
