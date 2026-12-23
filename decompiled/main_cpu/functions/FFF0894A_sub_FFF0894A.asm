; ============================================================================
; Function: sub_FFF0894A
; Address:  0xFFF0894A - 0xFFF08AAF (size=357 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF073D9 (sub_FFF073D9) [Code_Near_Call]
;   -> 0xFFF0738E (sub_FFF0738E) [Code_Near_Call]
;   -> 0xFFF2B25E (sub_FFF2B25E) [Code_Near_Call]
;   -> 0xFFF076AF (sub_FFF076AF) [Code_Near_Call]
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
;   -> 0xFFF076D6 (sub_FFF076D6) [Code_Near_Call]
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2B1FC (sub_FFF2B1FC) [Code_Near_Call]
;   -> 0xFFF2D184 (sub_FFF2D184) [Code_Near_Call]
;   -> 0xFFF3C4DD (sub_FFF3C4DD) [Code_Near_Call]
; ============================================================================

sub_FFF0894A:
  ; XREF IN: 0xFFF7DAF4(Data_Offset)
  FFF0894A  6E6C              pushm   r6-r12
  FFF0894C  7100A0            add     #-60h, sp, sp
  FFF0894F  FBC2C3890000      mov.l   #byte_89C3, r12  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08955  EF16              mov.l   r1, r6
  FFF08957  71C103            add     #3, r12, r1
  FFF0895A  397FEA            bsr.w   sub_FFF073D9  ; XREF OUT: 0xFFF073D9:sub_FFF073D9
  FFF0895D  EF1A              mov.l   r1, r10
  FFF0895F  71C104            add     #4, r12, r1
  FFF08962  392CEA            bsr.w   sub_FFF0738E  ; XREF OUT: 0xFFF0738E:sub_FFF0738E
  FFF08965  6629              mov.l   #2, r9
  FFF08967  EF1B              mov.l   r1, r11
  FFF08969  610A              cmp     #0, r10
  FFF0896B  3A3F01            beq.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF0896E  610B              cmp     #0, r11
  FFF08970  3A3A01            beq.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF08973  601A              sub     #1, r10
  FFF08975  5B65              movu.b  r6, r5
  FFF08977  5BAA              movu.b  r10, r10
  FFF08979  6145              cmp     #4, r5
  FFF0897B  211E              bne.b   loc_FFF08999  ; XREF OUT: 0xFFF08999:loc_FFF08999
  FFF0897D  59C506            movu.b  6[r12], r5
  FFF08980  7555FF            cmp     #-1, r5
  FFF08983  3B2701            bne.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF08986  755B64            cmp     #64h, r11 ; 'd'
  FFF08989  2905              blt.b   loc_FFF0898E  ; XREF OUT: 0xFFF0898E:loc_FFF0898E
  FFF0898B  381F01            bra.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
loc_FFF0898E:
  ; XREF IN: 0xFFF08989(Code_Near_Jump)
  FFF0898E  EFA1              mov.l   r10, r1
  FFF08990  EFB2              mov.l   r11, r2
  FFF08992  05CC2802          bsr.a   sub_FFF2B25E  ; XREF OUT: 0xFFF2B25E:sub_FFF2B25E
  FFF08996  38F000            bra.w   loc_FFF08A86  ; XREF OUT: 0xFFF08A86:loc_FFF08A86
loc_FFF08999:
  ; XREF IN: 0xFFF0897B(Code_Near_Jump)
  FFF08999  755572            cmp     #72h, r5 ; 'r'
  FFF0899C  3B0E01            bne.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF0899F  59C106            movu.b  6[r12], r1
  FFF089A2  EF0F              mov.l   sp, r15
  FFF089A4  390BED            bsr.w   sub_FFF076AF  ; XREF OUT: 0xFFF076AF:sub_FFF076AF
  FFF089A7  5805              movu.b  60h+var_60[sp], r5
  FFF089A9  6105              cmp     #0, r5
  FFF089AB  3BFF00            bne.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF089AE  B00C              movu.b  60h+var_5F[sp], r4
  FFF089B0  6104              cmp     #0, r4
  FFF089B2  200D              beq.b   loc_FFF089BF  ; XREF OUT: 0xFFF089BF:loc_FFF089BF
  FFF089B4  EFB1              mov.l   r11, r1
  FFF089B6  05B72602          bsr.a   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF089BA  6101              cmp     #0, r1
  FFF089BC  3AEE00            beq.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
loc_FFF089BF:
  ; XREF IN: 0xFFF089B2(Code_Near_Jump)
  FFF089BF  590F02            movu.b  60h+var_5E[sp], r15
  FFF089C2  610F              cmp     #0, r15
  FFF089C4  11                beq.s   loc_FFF089CD  ; XREF OUT: 0xFFF089CD:loc_FFF089CD
  FFF089C5  755B64            cmp     #64h, r11 ; 'd'
  FFF089C8  2905              blt.b   loc_FFF089CD  ; XREF OUT: 0xFFF089CD:loc_FFF089CD
  FFF089CA  38E000            bra.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
loc_FFF089CD:
  ; XREF IN: 0xFFF089C4(Code_Near_Jump), 0xFFF089C8(Code_Near_Jump)
  FFF089CD  F50001            btst    #0, 60h+var_5F[sp].b
  FFF089D0  FCF90204          bmgeu   #6, 60h+var_5C[sp].b
  FFF089D4  710205            add     #60h+var_5B, sp, r2
  FFF089D7  71C107            add     #7, r12, r1
  FFF089DA  39FCEC            bsr.w   sub_FFF076D6  ; XREF OUT: 0xFFF076D6:sub_FFF076D6
  FFF089DD  6101              cmp     #0, r1
  FFF089DF  3BCB00            bne.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF089E2  710229            add     #60h+var_37, sp, r2
  FFF089E5  71C136            add     #36h, r12, r1 ; '6'
  FFF089E8  39EEEC            bsr.w   sub_FFF076D6  ; XREF OUT: 0xFFF076D6:sub_FFF076D6
  FFF089EB  6101              cmp     #0, r1
  FFF089ED  3BBD00            bne.w   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF089F0  6606              mov.l   #0, r6
  FFF089F2  6628              mov.l   #2, r8
  FFF089F4  710705            add     #60h+var_5B, sp, r7
loc_FFF089F7:
  ; XREF IN: 0xFFF08A2D(Code_Near_Jump)
  FFF089F7  EC71              mov.l   [r7], r1
  FFF089F9  05A96A03          bsr.a   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF089FD  755B6A            cmp     #6Ah, r11 ; 'j'
  FFF08A00  201C              beq.b   loc_FFF08A1C  ; XREF OUT: 0xFFF08A1C:loc_FFF08A1C
  FFF08A02  755B6B            cmp     #6Bh, r11 ; 'k'
  FFF08A05  2017              beq.b   loc_FFF08A1C  ; XREF OUT: 0xFFF08A1C:loc_FFF08A1C
  FFF08A07  755B6C            cmp     #6Ch, r11 ; 'l'
  FFF08A0A  16                beq.s   loc_FFF08A10  ; XREF OUT: 0xFFF08A10:loc_FFF08A10
  FFF08A0B  755B6D            cmp     #6Dh, r11 ; 'm'
  FFF08A0E  211A              bne.b   loc_FFF08A28  ; XREF OUT: 0xFFF08A28:loc_FFF08A28
loc_FFF08A10:
  ; XREF IN: 0xFFF08A0A(Code_Near_Jump)
  FFF08A10  75511C            cmp     #1Ch, r1
  FFF08A13  2913              blt.b   loc_FFF08A26  ; XREF OUT: 0xFFF08A26:loc_FFF08A26
  FFF08A15  75511C            cmp     #1Ch, r1
  FFF08A18  2A0E              bgt.b   loc_FFF08A26  ; XREF OUT: 0xFFF08A26:loc_FFF08A26
  FFF08A1A  2E0E              bra.b   loc_FFF08A28  ; XREF OUT: 0xFFF08A28:loc_FFF08A28
loc_FFF08A1C:
  ; XREF IN: 0xFFF08A00(Code_Near_Jump), 0xFFF08A05(Code_Near_Jump)
  FFF08A1C  755117            cmp     #17h, r1
  FFF08A1F  2907              blt.b   loc_FFF08A26  ; XREF OUT: 0xFFF08A26:loc_FFF08A26
  FFF08A21  75511B            cmp     #1Bh, r1
  FFF08A24  2B04              ble.b   loc_FFF08A28  ; XREF OUT: 0xFFF08A28:loc_FFF08A28
loc_FFF08A26:
  ; XREF IN: 0xFFF08A13(Code_Near_Jump), 0xFFF08A18(Code_Near_Jump), 0xFFF08A1F(Code_Near_Jump)
  FFF08A26  6616              mov.l   #1, r6
loc_FFF08A28:
  ; XREF IN: 0xFFF08A0E(Code_Near_Jump), 0xFFF08A1A(Code_Near_Jump), 0xFFF08A24(Code_Near_Jump)
  FFF08A28  717724            add     #24h, r7, r7 ; '$'
  FFF08A2B  6018              sub     #1, r8
  FFF08A2D  21CA              bne.b   loc_FFF089F7  ; XREF OUT: 0xFFF089F7:loc_FFF089F7
  FFF08A2F  6106              cmp     #0, r6
  FFF08A31  2179              bne.b   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF08A33  71C265            add     #65h, r12, r2 ; 'e'
  FFF08A36  EF24              mov.l   r2, r4
  FFF08A38  754310            mov.l   #10h, r3
loc_FFF08A3B:
  ; XREF IN: 0xFFF08A54(Code_Near_Jump)
  FFF08A3B  5845              movu.b  [r4], r5
  FFF08A3D  7555FC            cmp     #-4, r5
  FFF08A40  2016              beq.b   loc_FFF08A56  ; XREF OUT: 0xFFF08A56:loc_FFF08A56
  FFF08A42  7555FE            cmp     #-2, r5
  FFF08A45  2011              beq.b   loc_FFF08A56  ; XREF OUT: 0xFFF08A56:loc_FFF08A56
  FFF08A47  7555FD            cmp     #-3, r5
  FFF08A4A  200C              beq.b   loc_FFF08A56  ; XREF OUT: 0xFFF08A56:loc_FFF08A56
  FFF08A4C  6013              sub     #1, r3
  FFF08A4E  5B33              movu.b  r3, r3
  FFF08A50  6214              add     #1, r4
  FFF08A52  6103              cmp     #0, r3
  FFF08A54  21E7              bne.b   loc_FFF08A3B  ; XREF OUT: 0xFFF08A3B:loc_FFF08A3B
loc_FFF08A56:
  ; XREF IN: 0xFFF08A40(Code_Near_Jump), 0xFFF08A45(Code_Near_Jump), 0xFFF08A4A(Code_Near_Jump)
  FFF08A56  6103              cmp     #0, r3
  FFF08A58  2152              bne.b   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
  FFF08A5A  71014D            add     #60h+var_13, sp, r1
  FFF08A5D  754310            mov.l   #10h, r3
  FFF08A60  7F8F              smovf
  FFF08A62  71014D            add     #60h+var_13, sp, r1
  FFF08A65  7544FC            mov.l   #-4, r4
  FFF08A68  7543FF            mov.l   #-1, r3
  FFF08A6B  754210            mov.l   #10h, r2
  FFF08A6E  05E5F501          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF08A72  6040              sub     #4, sp
  FFF08A74  C10006            mov.b   64h+var_5E[sp], 64h+var_64[sp]
  FFF08A77  710308            add     #64h+var_5C, sp, r3
  FFF08A7A  6604              mov.l   #0, r4
  FFF08A7C  EFA1              mov.l   r10, r1
  FFF08A7E  EFB2              mov.l   r11, r2
  FFF08A80  057C2702          bsr.a   sub_FFF2B1FC  ; XREF OUT: 0xFFF2B1FC:sub_FFF2B1FC
  FFF08A84  6240              add     #4, sp
loc_FFF08A86:
  ; XREF IN: 0xFFF08996(Code_Near_Jump)
  FFF08A86  EFA1              mov.l   r10, r1
  FFF08A88  755B64            cmp     #64h, r11 ; 'd'
  FFF08A8B  2904              blt.b   loc_FFF08A8F  ; XREF OUT: 0xFFF08A8F:loc_FFF08A8F
  FFF08A8D  6601              mov.l   #0, r1
loc_FFF08A8F:
  ; XREF IN: 0xFFF08A8B(Code_Near_Jump)
  FFF08A8F  EFB2              mov.l   r11, r2
  FFF08A91  5B11              movu.b  r1, r1
  FFF08A93  05F14602          bsr.a   sub_FFF2D184  ; XREF OUT: 0xFFF2D184:sub_FFF2D184
  FFF08A97  6101              cmp     #0, r1
  FFF08A99  15                beq.s   loc_FFF08A9E  ; XREF OUT: 0xFFF08A9E:loc_FFF08A9E
  FFF08A9A  05433A03          bsr.a   sub_FFF3C4DD  ; XREF OUT: 0xFFF3C4DD:sub_FFF3C4DD
loc_FFF08A9E:
  ; XREF IN: 0xFFF08A99(Code_Near_Jump)
  FFF08A9E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08AA4  F054              bset    #4, [r5].b
  FFF08AA6  6609              mov.l   #0, r9
  FFF08AA8  2E02              bra.b   loc_FFF08AAA  ; XREF OUT: 0xFFF08AAA:loc_FFF08AAA
loc_FFF08AAA:
  ; XREF IN: 0xFFF0896B(Code_Near_Jump), 0xFFF08970(Code_Near_Jump), 0xFFF08983(Code_Near_Jump), 0xFFF0898B(Code_Near_Jump), 0xFFF0899C(Code_Near_Jump), 0xFFF089AB(Code_Near_Jump), 0xFFF089BC(Code_Near_Jump), 0xFFF089CA(Code_Near_Jump), ... (+5)
  FFF08AAA  EF91              mov.l   r9, r1
  FFF08AAC  3F6C1F            rtsd    #7Ch, r6-r12
