; ============================================================================
; Function: sub_FFF2739D
; Address:  0xFFF2739D - 0xFFF27510 (size=371 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF27510 (sub_FFF27510) [Code_Near_Call]
; ============================================================================

sub_FFF2739D:
  ; XREF IN: 0xFFF84920(Data_Offset)
  FFF2739D  6601              mov.l   #0, r1
  FFF2739F  0B                bra.s   loc_FFF273A2  ; XREF OUT: 0xFFF273A2:loc_FFF273A2
loc_FFF273A0:
  ; XREF IN: 0xFFF8493C(Data_Offset)
  FFF273A0  6611              mov.l   #1, r1
loc_FFF273A2:
  ; XREF IN: 0xFFF2739F(Code_Near_Jump)
  FFF273A2  6E6A              pushm   r6-r10
  FFF273A4  6080              sub     #8, sp
  FFF273A6  FB72A2B20000      mov.l   #byte_B2A2, r7  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF273AC  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF273B2  717A0A            add     #0Ah, r7, r10
  FFF273B5  5B19              movu.b  r1, r9
  FFF273B7  F5570E            btst    #7, 0Eh[r5].b
  FFF273BA  FCDB52            scgeu.l r5
  FFF273BD  EFA1              mov.l   r10, r1
  FFF273BF  6623              mov.l   #2, r3
  FFF273C1  754220            mov.l   #20h, r2 ; ' '
  FFF273C4  EF58              mov.l   r5, r8
  FFF273C6  7F88              sstr.b
  FFF273C8  717644            add     #44h, r7, r6 ; 'D'
  FFF273CB  EF61              mov.l   r6, r1
  FFF273CD  75431C            mov.l   #1Ch, r3
  FFF273D0  754220            mov.l   #20h, r2 ; ' '
  FFF273D3  7F88              sstr.b
  FFF273D5  6108              cmp     #0, r8
  FFF273D7  203A              beq.b   loc_FFF27411  ; XREF OUT: 0xFFF27411:loc_FFF27411
  FFF273D9  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF273DF  EF61              mov.l   r6, r1
  FFF273E1  FB628ED10000      mov.l   #byte_D18E, r6  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF273E7  F9449D02          mov.b   #2, 9Dh[r4]
  FFF273EB  EF62              mov.l   r6, r2
  FFF273ED  6673              mov.l   #7, r3
  FFF273EF  7F8F              smovf
  FFF273F1  71714B            add     #4Bh, r7, r1 ; 'K'
  FFF273F4  716246            add     #46h, r6, r2 ; 'F'
  FFF273F7  6673              mov.l   #7, r3
  FFF273F9  7F8F              smovf
  FFF273FB  717152            add     #52h, r7, r1 ; 'R'
  FFF273FE  72628C00          add     #8Ch, r6, r2
  FFF27402  6673              mov.l   #7, r3
  FFF27404  7F8F              smovf
  FFF27406  717159            add     #59h, r7, r1 ; 'Y'
  FFF27409  7262D200          add     #0D2h, r6, r2
  FFF2740D  6673              mov.l   #7, r3
  FFF2740F  7F8F              smovf
loc_FFF27411:
  ; XREF IN: 0xFFF273D7(Code_Near_Jump)
  FFF27411  FB42DA8C0000      mov.l   #byte_8CDA, r4  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF27417  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF2741D  F446              btst    #6, [r4].b
  FFF2741F  FCFC72            bmgeu   #7, [r7].b
  FFF27422  F457              btst    #7, [r5].b
  FFF27424  2010              beq.b   loc_FFF27434  ; XREF OUT: 0xFFF27434:loc_FFF27434
  FFF27426  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF2742C  B04D              movu.b  1[r4], r5
  FFF2742E  6105              cmp     #0, r5
  FFF27430  14                beq.s   loc_FFF27434  ; XREF OUT: 0xFFF27434:loc_FFF27434
  FFF27431  F076              bset    #6, [r7].b
  FFF27433  0B                bra.s   loc_FFF27436  ; XREF OUT: 0xFFF27436:loc_FFF27436
loc_FFF27434:
  ; XREF IN: 0xFFF27424(Code_Near_Jump), 0xFFF27430(Code_Near_Jump)
  FFF27434  F07E              bclr    #6, [r7].b
loc_FFF27436:
  ; XREF IN: 0xFFF27433(Code_Near_Jump)
  FFF27436  6109              cmp     #0, r9
  FFF27438  2032              beq.b   loc_FFF2746A  ; XREF OUT: 0xFFF2746A:loc_FFF2746A
  FFF2743A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27440  59513F            movu.b  3Fh[r5], r1
  FFF27443  EF15              mov.l   r1, r5
  FFF27445  751523            mul     #23h, r5 ; '#'
  FFF27448  F075              bset    #5, [r7].b
  FFF2744A  FD74950F          divu    #0Fh, r5
  FFF2744E  827D              mov.b   r5, 9[r7]
  FFF27450  057935FF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF27454  C301              mov.b   r1, 1Ch+var_1C[sp]
  FFF27456  6040              sub     #4, sp
  FFF27458  F8090601          mov.w   #106h, 20h+var_20[sp]
  FFF2745C  EFA2              mov.l   r10, r2
  FFF2745E  710104            add     #20h+var_1C, sp, r1
  FFF27461  6624              mov.l   #2, r4
  FFF27463  6613              mov.l   #1, r3
  FFF27465  3919DC            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27468  6240              add     #4, sp
loc_FFF2746A:
  ; XREF IN: 0xFFF27438(Code_Near_Jump)
  FFF2746A  6108              cmp     #0, r8
  FFF2746C  1D                bne.s   loc_FFF27471  ; XREF OUT: 0xFFF27471:loc_FFF27471
  FFF2746D  6109              cmp     #0, r9
  FFF2746F  2132              bne.b   loc_FFF274A1  ; XREF OUT: 0xFFF274A1:loc_FFF274A1
loc_FFF27471:
  ; XREF IN: 0xFFF2746C(Code_Near_Jump)
  FFF27471  754F12            mov.l   #12h, r15
  FFF27474  66D1              mov.l   #0Dh, r1
  FFF27476  6108              cmp     #0, r8
  FFF27478  16                beq.s   loc_FFF2747E  ; XREF OUT: 0xFFF2747E:loc_FFF2747E
  FFF27479  669F              mov.l   #9, r15
  FFF2747B  75411A            mov.l   #1Ah, r1
loc_FFF2747E:
  ; XREF IN: 0xFFF27478(Code_Near_Jump)
  FFF2747E  754235            mov.l   #35h, r2 ; '5'
  FFF27481  71730D            add     #0Dh, r7, r3
  FFF27484  FB424FAA0000      mov.l   #byte_AA4F, r4  ; XREF OUT: 0x0000AA4F:byte_AA4F
loc_FFF2748A:
  ; XREF IN: 0xFFF2749A(Code_Near_Jump)
  FFF2748A  FD3845            movu.b  [r4+], r5
  FFF2748D  FC27F5            divu    r15, r5
  FFF27490  5B55              movu.b  r5, r5
  FFF27492  FC1715            min     r1, r5
  FFF27495  FD2035            mov.b   r5, [r3+]
  FFF27498  6012              sub     #1, r2
  FFF2749A  21F0              bne.b   loc_FFF2748A  ; XREF OUT: 0xFFF2748A:loc_FFF2748A
  FFF2749C  F979212214        mov.w   #1422h, 42h[r7]
loc_FFF274A1:
  ; XREF IN: 0xFFF2746F(Code_Near_Jump)
  FFF274A1  FB428CB10000      mov.l   #byte_B18C, r4  ; XREF OUT: 0x0000B18C:byte_B18C
  FFF274A7  5845              movu.b  [r4], r5
  FFF274A9  6105              cmp     #0, r5
  FFF274AB  205F              beq.b   loc_FFF2750A  ; XREF OUT: 0xFFF2750A:loc_FFF2750A
  FFF274AD  710104            add     #1Ch+var_18, sp, r1
  FFF274B0  6613              mov.l   #1, r3
  FFF274B2  6602              mov.l   #0, r2
  FFF274B4  7F88              sstr.b
  FFF274B6  FB428CB10000      mov.l   #byte_B18C, r4  ; XREF OUT: 0x0000B18C:byte_B18C
  FFF274BC  B04D              movu.b  1[r4], r5
  FFF274BE  6115              cmp     #1, r5
  FFF274C0  2022              beq.b   loc_FFF274E2  ; XREF OUT: 0xFFF274E2:loc_FFF274E2
  FFF274C2  6125              cmp     #2, r5
  FFF274C4  2023              beq.b   loc_FFF274E7  ; XREF OUT: 0xFFF274E7:loc_FFF274E7
  FFF274C6  6135              cmp     #3, r5
  FFF274C8  2024              beq.b   loc_FFF274EC  ; XREF OUT: 0xFFF274EC:loc_FFF274EC
  FFF274CA  6145              cmp     #4, r5
  FFF274CC  2025              beq.b   loc_FFF274F1  ; XREF OUT: 0xFFF274F1:loc_FFF274F1
loc_FFF274CE:
  ; XREF IN: 0xFFF274E5(Code_Near_Jump), 0xFFF274EA(Code_Near_Jump), 0xFFF274EF(Code_Near_Jump), 0xFFF274F4(Code_Near_Jump)
  FFF274CE  B0C5              movu.b  2[r4], r5
  FFF274D0  6115              cmp     #1, r5
  FFF274D2  2024              beq.b   loc_FFF274F6  ; XREF OUT: 0xFFF274F6:loc_FFF274F6
  FFF274D4  6125              cmp     #2, r5
  FFF274D6  2025              beq.b   loc_FFF274FB  ; XREF OUT: 0xFFF274FB:loc_FFF274FB
  FFF274D8  6135              cmp     #3, r5
  FFF274DA  2025              beq.b   loc_FFF274FF  ; XREF OUT: 0xFFF274FF:loc_FFF274FF
  FFF274DC  6145              cmp     #4, r5
  FFF274DE  2025              beq.b   loc_FFF27503  ; XREF OUT: 0xFFF27503:loc_FFF27503
  FFF274E0  2E26              bra.b   loc_FFF27506  ; XREF OUT: 0xFFF27506:loc_FFF27506
loc_FFF274E2:
  ; XREF IN: 0xFFF274C0(Code_Near_Jump)
  FFF274E2  F10404            bset    #4, 1Ch+var_18[sp].b
  FFF274E5  2EE9              bra.b   loc_FFF274CE  ; XREF OUT: 0xFFF274CE:loc_FFF274CE
loc_FFF274E7:
  ; XREF IN: 0xFFF274C4(Code_Near_Jump)
  FFF274E7  F10504            bset    #5, 1Ch+var_18[sp].b
  FFF274EA  2EE4              bra.b   loc_FFF274CE  ; XREF OUT: 0xFFF274CE:loc_FFF274CE
loc_FFF274EC:
  ; XREF IN: 0xFFF274C8(Code_Near_Jump)
  FFF274EC  F10604            bset    #6, 1Ch+var_18[sp].b
  FFF274EF  2EDF              bra.b   loc_FFF274CE  ; XREF OUT: 0xFFF274CE:loc_FFF274CE
loc_FFF274F1:
  ; XREF IN: 0xFFF274CC(Code_Near_Jump)
  FFF274F1  F10704            bset    #7, 1Ch+var_18[sp].b
  FFF274F4  2EDA              bra.b   loc_FFF274CE  ; XREF OUT: 0xFFF274CE:loc_FFF274CE
loc_FFF274F6:
  ; XREF IN: 0xFFF274D2(Code_Near_Jump)
  FFF274F6  F10304            bset    #3, 1Ch+var_18[sp].b
  FFF274F9  2E0D              bra.b   loc_FFF27506  ; XREF OUT: 0xFFF27506:loc_FFF27506
loc_FFF274FB:
  ; XREF IN: 0xFFF274D6(Code_Near_Jump)
  FFF274FB  F10204            bset    #2, 1Ch+var_18[sp].b
  FFF274FE  08                bra.s   loc_FFF27506  ; XREF OUT: 0xFFF27506:loc_FFF27506
loc_FFF274FF:
  ; XREF IN: 0xFFF274DA(Code_Near_Jump)
  FFF274FF  F10104            bset    #1, 1Ch+var_18[sp].b
  FFF27502  0C                bra.s   loc_FFF27506  ; XREF OUT: 0xFFF27506:loc_FFF27506
loc_FFF27503:
  ; XREF IN: 0xFFF274DE(Code_Near_Jump)
  FFF27503  F10004            bset    #0, 1Ch+var_18[sp].b
loc_FFF27506:
  ; XREF IN: 0xFFF274E0(Code_Near_Jump), 0xFFF274F9(Code_Near_Jump), 0xFFF274FE(Code_Near_Jump), 0xFFF27502(Code_Near_Jump)
  FFF27506  C507040C          mov.b   1Ch+var_18[sp], 0Ch[r7]
loc_FFF2750A:
  ; XREF IN: 0xFFF274AB(Code_Near_Jump)
  FFF2750A  390600            bsr.w   sub_FFF27510  ; XREF OUT: 0xFFF27510:sub_FFF27510
  FFF2750D  3F6A07            rtsd    #1Ch, r6-r10
