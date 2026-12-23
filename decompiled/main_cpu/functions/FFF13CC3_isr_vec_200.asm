; ============================================================================
; Function: isr_vec_200
; Address:  0xFFF13CC3 - 0xFFF13E1D (size=346 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00320 (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF65F7B (sub_FFF65F7B) [Code_Near_Call]
; ============================================================================

isr_vec_200:
  ; XREF IN: 0xFFF00320(Code_Near_Jump)
  FFF13CC3  6E67              pushm   r6-r7
  FFF13CC5  6080              sub     #8, sp
  FFF13CC7  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF13CCC  7544FF            mov.l   #-1, r4
  FFF13CCF  F158C8            bclr    #0, 0C8h[r5].b
  FFF13CD2  F25F1E02          bclr    #7, 21Eh[r5].b
  FFF13CD6  C304              mov.b   r4, 8+var_8[sp]
  FFF13CD8  FB6E008308        mov.l   #byte_88300, r6  ; XREF OUT: 0x00088300:byte_88300
loc_FFF13CDD:
  ; XREF IN: 0xFFF13CEC(Code_Near_Jump)
  FFF13CDD  F56509            btst    #5, 9[r6].b
  FFF13CE0  210E              bne.b   loc_FFF13CEE  ; XREF OUT: 0xFFF13CEE:loc_FFF13CEE
  FFF13CE2  5805              movu.b  8+var_8[sp], r5
  FFF13CE4  5802              movu.b  8+var_8[sp], r2
  FFF13CE6  6012              sub     #1, r2
  FFF13CE8  C302              mov.b   r2, 8+var_8[sp]
  FFF13CEA  6105              cmp     #0, r5
  FFF13CEC  21F1              bne.b   loc_FFF13CDD  ; XREF OUT: 0xFFF13CDD:loc_FFF13CDD
loc_FFF13CEE:
  ; XREF IN: 0xFFF13CE0(Code_Near_Jump)
  FFF13CEE  C5601304          mov.b   13h[r6], 8+var_4[sp]
  FFF13CF2  F16604            bset    #6, 4[r6].b
  FFF13CF5  B4ED              movu.b  13h[r6], r5
  FFF13CF7  FB7266D80000      mov.l   #byte_D866, r7  ; XREF OUT: 0x0000D866:byte_D866
  FFF13CFD  C7759D            mov.b   r5, 9Dh[r7]
  FFF13D00  C304              mov.b   r4, 8+var_8[sp]
loc_FFF13D02:
  ; XREF IN: 0xFFF13D11(Code_Near_Jump)
  FFF13D02  F56509            btst    #5, 9[r6].b
  FFF13D05  210E              bne.b   loc_FFF13D13  ; XREF OUT: 0xFFF13D13:loc_FFF13D13
  FFF13D07  5805              movu.b  8+var_8[sp], r5
  FFF13D09  5802              movu.b  8+var_8[sp], r2
  FFF13D0B  6012              sub     #1, r2
  FFF13D0D  C302              mov.b   r2, 8+var_8[sp]
  FFF13D0F  6105              cmp     #0, r5
  FFF13D11  21F1              bne.b   loc_FFF13D02  ; XREF OUT: 0xFFF13D02:loc_FFF13D02
loc_FFF13D13:
  ; XREF IN: 0xFFF13D05(Code_Near_Jump)
  FFF13D13  F16504            bset    #5, 4[r6].b
  FFF13D16  F16304            bset    #3, 4[r6].b
  FFF13D19  C567139E          mov.b   13h[r6], 9Eh[r7]
  FFF13D1D  C304              mov.b   r4, 8+var_8[sp]
loc_FFF13D1F:
  ; XREF IN: 0xFFF13D2E(Code_Near_Jump)
  FFF13D1F  F56509            btst    #5, 9[r6].b
  FFF13D22  210E              bne.b   loc_FFF13D30  ; XREF OUT: 0xFFF13D30:loc_FFF13D30
  FFF13D24  5805              movu.b  8+var_8[sp], r5
  FFF13D26  5802              movu.b  8+var_8[sp], r2
  FFF13D28  6012              sub     #1, r2
  FFF13D2A  C302              mov.b   r2, 8+var_8[sp]
  FFF13D2C  6105              cmp     #0, r5
  FFF13D2E  21F1              bne.b   loc_FFF13D1F  ; XREF OUT: 0xFFF13D1F:loc_FFF13D1F
loc_FFF13D30:
  ; XREF IN: 0xFFF13D22(Code_Near_Jump)
  FFF13D30  F16B09            bclr    #3, 9[r6].b
  FFF13D33  F16301            bset    #3, 1[r6].b
  FFF13D36  C567139F          mov.b   13h[r6], 9Fh[r7]
  FFF13D3A  F16304            bset    #3, 4[r6].b
  FFF13D3D  F16E04            bclr    #6, 4[r6].b
  FFF13D40  C304              mov.b   r4, 8+var_8[sp]
loc_FFF13D42:
  ; XREF IN: 0xFFF13D51(Code_Near_Jump)
  FFF13D42  F56309            btst    #3, 9[r6].b
  FFF13D45  210E              bne.b   loc_FFF13D53  ; XREF OUT: 0xFFF13D53:loc_FFF13D53
  FFF13D47  5805              movu.b  8+var_8[sp], r5
  FFF13D49  5803              movu.b  8+var_8[sp], r3
  FFF13D4B  6013              sub     #1, r3
  FFF13D4D  C303              mov.b   r3, 8+var_8[sp]
  FFF13D4F  6105              cmp     #0, r5
  FFF13D51  21F1              bne.b   loc_FFF13D42  ; XREF OUT: 0xFFF13D42:loc_FFF13D42
loc_FFF13D53:
  ; XREF IN: 0xFFF13D45(Code_Near_Jump)
  FFF13D53  05282205          bsr.a   sub_FFF65F7B  ; XREF OUT: 0xFFF65F7B:sub_FFF65F7B
  FFF13D57  6101              cmp     #0, r1
  FFF13D59  207C              beq.b   loc_FFF13DD5  ; XREF OUT: 0xFFF13DD5:loc_FFF13DD5
  FFF13D5B  FB42928D0000      mov.l   #byte_8D92, r4  ; XREF OUT: 0x00008D92:byte_8D92
  FFF13D61  5845              movu.b  [r4], r5
  FFF13D63  6105              cmp     #0, r5
  FFF13D65  2064              beq.b   loc_FFF13DC9  ; XREF OUT: 0xFFF13DC9:loc_FFF13DC9
  FFF13D67  FBF226EE0307      mov.l   #703EE26h, r15
  FFF13D6D  59F504            movu.b  4[r15], r5
  FFF13D70  6105              cmp     #0, r5
  FFF13D72  2157              bne.b   loc_FFF13DC9  ; XREF OUT: 0xFFF13DC9:loc_FFF13DC9
  FFF13D74  5DF501            movu.w  2[r15], r5
  FFF13D77  FB12BAEB0107      mov.l   #701EBBAh, r1
  FFF13D7D  7615A400          mul     #0A4h, r5
  FFF13D81  4B51              add     r5, r1
  FFF13D83  FB42908D0000      mov.l   #byte_8D90, r4  ; XREF OUT: 0x00008D90:byte_8D90
  FFF13D89  FB32C42C0000      mov.l   #byte_2CC4, r3  ; XREF OUT: 0x00002CC4:byte_2CC4
  FFF13D8F  F81400            mov.b   #0, [r1]
  FFF13D92  C44101            mov.b   [r4], 1[r1]
  FFF13D95  5C34              movu.w  [r3], r4
  FFF13D97  EF72              mov.l   r7, r2
  FFF13D99  FDA845            shar    #8, r4, r5
  FFF13D9C  8095              mov.b   r5, 2[r1]
  FFF13D9E  809C              mov.b   r4, 3[r1]
  FFF13DA0  6241              add     #4, r1
  FFF13DA2  7543A0            mov.l   #-60h, r3
  FFF13DA5  7F8F              smovf
  FFF13DA7  FBF226EE0307      mov.l   #703EE26h, r15
  FFF13DAD  5DF401            movu.w  2[r15], r4
  FFF13DB0  6214              add     #1, r4
  FFF13DB2  D7F401            mov.w   r4, 2[r15]
  FFF13DB5  5F44              movu.w  r4, r4
  FFF13DB7  76042303          cmp     #323h, r4
  FFF13DBB  1E                bne.s   loc_FFF13DC1  ; XREF OUT: 0xFFF13DC1:loc_FFF13DC1
  FFF13DBC  6604              mov.l   #0, r4
  FFF13DBE  D7F401            mov.w   r4, 2[r15]
loc_FFF13DC1:
  ; XREF IN: 0xFFF13DBB(Code_Near_Jump)
  FFF13DC1  06C4F4            cmp     [r15].uw, r4
  FFF13DC4  1D                bne.s   loc_FFF13DC9  ; XREF OUT: 0xFFF13DC9:loc_FFF13DC9
  FFF13DC5  F9F40401          mov.b   #1, 4[r15]
loc_FFF13DC9:
  ; XREF IN: 0xFFF13D65(Code_Near_Jump), 0xFFF13D72(Code_Near_Jump), 0xFFF13DC4(Code_Near_Jump)
  FFF13DC9  FB32C42C0000      mov.l   #byte_2CC4, r3  ; XREF OUT: 0x00002CC4:byte_2CC4
  FFF13DCF  5C35              movu.w  [r3], r5
  FFF13DD1  6215              add     #1, r5
  FFF13DD3  D335              mov.w   r5, [r3]
loc_FFF13DD5:
  ; XREF IN: 0xFFF13D59(Code_Near_Jump)
  FFF13DD5  FBF2A6160100      mov.l   #byte_116A6, r15  ; XREF OUT: 0x000116A6:byte_116A6
  FFF13DDB  58F4              movu.b  [r15], r4
  FFF13DDD  FB323E690000      mov.l   #byte_693E, r3  ; XREF OUT: 0x0000693E:byte_693E
  FFF13DE3  EF45              mov.l   r4, r5
  FFF13DE5  751550            mul     #50h, r5 ; 'P'
  FFF13DE8  6C15              shll    #1, r5
  FFF13DEA  4B53              add     r5, r3
  FFF13DEC  754150            mov.l   #50h, r1 ; 'P'
  FFF13DEF  EF72              mov.l   r7, r2
loc_FFF13DF1:
  ; XREF IN: 0xFFF13DFE(Code_Near_Jump)
  FFF13DF1  B02D              movu.b  1[r2], r5
  FFF13DF3  6C85              shll    #8, r5
  FFF13DF5  4825              add     [r2], r5
  FFF13DF7  FD2135            mov.w   r5, [r3+]
  FFF13DFA  6222              add     #2, r2
  FFF13DFC  6011              sub     #1, r1
  FFF13DFE  21F3              bne.b   loc_FFF13DF1  ; XREF OUT: 0xFFF13DF1:loc_FFF13DF1
  FFF13E00  6214              add     #1, r4
  FFF13E02  C3F4              mov.b   r4, [r15]
  FFF13E04  5B44              movu.b  r4, r4
  FFF13E06  755432            cmp     #32h, r4 ; '2'
  FFF13E09  2905              blt.b   loc_FFF13E0E  ; XREF OUT: 0xFFF13E0E:loc_FFF13E0E
  FFF13E0B  F8F400            mov.b   #0, [r15]
loc_FFF13E0E:
  ; XREF IN: 0xFFF13E09(Code_Near_Jump)
  FFF13E0E  F16D04            bclr    #5, 4[r6].b
  FFF13E11  F16B04            bclr    #3, 4[r6].b
  FFF13E14  F16C09            bclr    #4, 9[r6].b
  FFF13E17  F16B09            bclr    #3, 9[r6].b
  FFF13E1A  3F6704            rtsd    #10h, r6-r7
