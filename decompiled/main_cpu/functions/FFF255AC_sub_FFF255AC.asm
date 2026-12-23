; ============================================================================
; Function: sub_FFF255AC
; Address:  0xFFF255AC - 0xFFF256AA (size=254 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26645 (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF255AC:
  ; XREF IN: 0xFFF26645(Code_Near_Call)
  FFF255AC  6E69              pushm   r6-r9
  FFF255AE  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF255B4  EF19              mov.l   r1, r9
  FFF255B6  5841              movu.b  [r4], r1
  FFF255B8  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF255BE  EF14              mov.l   r1, r4
  FFF255C0  751424            mul     #24h, r4 ; '$'
  FFF255C3  4B45              add     r4, r5
  FFF255C5  B15F              movu.b  5[r5], r7
  FFF255C7  660F              mov.l   #0, r15
  FFF255C9  64F7              and     #0Fh, r7
  FFF255CB  EFF2              mov.l   r15, r2
  FFF255CD  EFF3              mov.l   r15, r3
  FFF255CF  EFF6              mov.l   r15, r6
  FFF255D1  EFF8              mov.l   r15, r8
  FFF255D3  6187              cmp     #8, r7
  FFF255D5  2019              beq.b   loc_FFF255EE  ; XREF OUT: 0xFFF255EE:loc_FFF255EE
  FFF255D7  EF14              mov.l   r1, r4
  FFF255D9  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF255DF  751424            mul     #24h, r4 ; '$'
  FFF255E2  4B45              add     r4, r5
  FFF255E4  F55705            btst    #7, 5[r5].b
  FFF255E7  FCDB52            scgeu.l r5
  FFF255EA  EF5F              mov.l   r5, r15
  FFF255EC  2E28              bra.b   loc_FFF25614  ; XREF OUT: 0xFFF25614:loc_FFF25614
loc_FFF255EE:
  ; XREF IN: 0xFFF255D5(Code_Near_Jump)
  FFF255EE  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF255F4  F451              btst    #1, [r5].b
  FFF255F6  200F              beq.b   loc_FFF25605  ; XREF OUT: 0xFFF25605:loc_FFF25605
  FFF255F8  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF255FE  F457              btst    #7, [r5].b
  FFF25600  FCDB20            sceq.l  r2
  FFF25603  2E11              bra.b   loc_FFF25614  ; XREF OUT: 0xFFF25614:loc_FFF25614
loc_FFF25605:
  ; XREF IN: 0xFFF255F6(Code_Near_Jump)
  FFF25605  F452              btst    #2, [r5].b
  FFF25607  200D              beq.b   loc_FFF25614  ; XREF OUT: 0xFFF25614:loc_FFF25614
  FFF25609  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF2560F  F457              btst    #7, [r5].b
  FFF25611  FCDB30            sceq.l  r3
loc_FFF25614:
  ; XREF IN: 0xFFF255EC(Code_Near_Jump), 0xFFF25603(Code_Near_Jump), 0xFFF25607(Code_Near_Jump)
  FFF25614  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2561A  594595            movu.b  95h[r4], r5
  FFF2561D  6115              cmp     #1, r5
  FFF2561F  1C                bne.s   loc_FFF25623  ; XREF OUT: 0xFFF25623:loc_FFF25623
  FFF25620  6616              mov.l   #1, r6
  FFF25622  0E                bra.s   loc_FFF25628  ; XREF OUT: 0xFFF25628:loc_FFF25628
loc_FFF25623:
  ; XREF IN: 0xFFF2561F(Code_Near_Jump)
  FFF25623  6125              cmp     #2, r5
  FFF25625  1B                bne.s   loc_FFF25628  ; XREF OUT: 0xFFF25628:loc_FFF25628
  FFF25626  6618              mov.l   #1, r8
loc_FFF25628:
  ; XREF IN: 0xFFF25622(Code_Near_Jump), 0xFFF25625(Code_Near_Jump)
  FFF25628  5B99              movu.b  r9, r9
  FFF2562A  6109              cmp     #0, r9
  FFF2562C  2013              beq.b   loc_FFF2563F  ; XREF OUT: 0xFFF2563F:loc_FFF2563F
  FFF2562E  6621              mov.l   #2, r1
  FFF25630  6102              cmp     #0, r2
  FFF25632  15                beq.s   loc_FFF25637  ; XREF OUT: 0xFFF25637:loc_FFF25637
  FFF25633  6611              mov.l   #1, r1
  FFF25635  2E4D              bra.b   loc_FFF25682  ; XREF OUT: 0xFFF25682:loc_FFF25682
loc_FFF25637:
  ; XREF IN: 0xFFF25632(Code_Near_Jump)
  FFF25637  6103              cmp     #0, r3
  FFF25639  2049              beq.b   loc_FFF25682  ; XREF OUT: 0xFFF25682:loc_FFF25682
  FFF2563B  6601              mov.l   #0, r1
  FFF2563D  2E45              bra.b   loc_FFF25682  ; XREF OUT: 0xFFF25682:loc_FFF25682
loc_FFF2563F:
  ; XREF IN: 0xFFF2562C(Code_Near_Jump)
  FFF2563F  FB52C5B6F9FF      mov.l   #unk_FFF9B6C5, r5  ; XREF OUT: 0xFFF9B6C5:unk_FFF9B6C5
  FFF25645  FEC751            movu.b  [r7, r5], r1
  FFF25648  6102              cmp     #0, r2
  FFF2564A  14                beq.s   loc_FFF2564E  ; XREF OUT: 0xFFF2564E:loc_FFF2564E
  FFF2564B  6681              mov.l   #8, r1
  FFF2564D  0E                bra.s   loc_FFF25653  ; XREF OUT: 0xFFF25653:loc_FFF25653
loc_FFF2564E:
  ; XREF IN: 0xFFF2564A(Code_Near_Jump)
  FFF2564E  6103              cmp     #0, r3
  FFF25650  13                beq.s   loc_FFF25653  ; XREF OUT: 0xFFF25653:loc_FFF25653
  FFF25651  6601              mov.l   #0, r1
loc_FFF25653:
  ; XREF IN: 0xFFF2564D(Code_Near_Jump), 0xFFF25650(Code_Near_Jump)
  FFF25653  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25659  F13754            bset    #7, 54h[r3].b
  FFF2565C  593454            movu.b  54h[r3], r4
  FFF2565F  75211F            and     #1Fh, r1
  FFF25662  76248300          and     #83h, r4
  FFF25666  6C21              shll    #2, r1
  FFF25668  5714              or      r1, r4
  FFF2566A  C73454            mov.b   r4, 54h[r3]
  FFF2566D  7C06              btst    #0, r6
  FFF2566F  FCE53254          bmgeu   #1, 54h[r3].b
  FFF25673  7C08              btst    #0, r8
  FFF25675  FCE13254          bmgeu   #0, 54h[r3].b
  FFF25679  7C0F              btst    #0, r15
  FFF2567B  FCFD3255          bmgeu   #7, 55h[r3].b
  FFF2567F  3F6904            rtsd    #10h, r6-r9
loc_FFF25682:
  ; XREF IN: 0xFFF25635(Code_Near_Jump), 0xFFF25639(Code_Near_Jump), 0xFFF2563D(Code_Near_Jump)
  FFF25682  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25688  F1372F            bset    #7, 2Fh[r3].b
  FFF2568B  59342F            movu.b  2Fh[r3], r4
  FFF2568E  6431              and     #3, r1
  FFF25690  76249F00          and     #9Fh, r4
  FFF25694  6C51              shll    #5, r1
  FFF25696  5714              or      r1, r4
  FFF25698  C7342F            mov.b   r4, 2Fh[r3]
  FFF2569B  7C06              btst    #0, r6
  FFF2569D  FCF1322F          bmgeu   #4, 2Fh[r3].b
  FFF256A1  7C08              btst    #0, r8
  FFF256A3  FCED322F          bmgeu   #3, 2Fh[r3].b
  FFF256A7  3F6904            rtsd    #10h, r6-r9
