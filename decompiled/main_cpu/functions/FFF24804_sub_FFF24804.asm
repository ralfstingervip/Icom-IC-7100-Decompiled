; ============================================================================
; Function: sub_FFF24804
; Address:  0xFFF24804 - 0xFFF24930 (size=300 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24738 (sub_FFF246FB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AC14 (sub_FFF1AC14) [Code_Near_Call]
;   -> 0xFFF24968 (sub_FFF24968) [Code_Near_Call]
; ============================================================================

sub_FFF24804:
  ; XREF IN: 0xFFF24738(Code_Near_Call)
  FFF24804  6E6B              pushm   r6-r11
  FFF24806  6080              sub     #8, sp
  FFF24808  FBA2ABD50000      mov.l   #byte_D5AB, r10  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2480E  FB9280B90000      mov.l   #byte_B980, r9  ; XREF OUT: 0x0000B980:byte_B980
  FFF24814  6607              mov.l   #0, r7
  FFF24816  FBB2F7AE0000      mov.l   #byte_AEF7, r11  ; XREF OUT: 0x0000AEF7:byte_AEF7
loc_FFF2481C:
  ; XREF IN: 0xFFF2492A(Code_Near_Jump)
  FFF2481C  F4A0              btst    #0, [r10].b
  FFF2481E  19                bne.s   loc_FFF24827  ; XREF OUT: 0xFFF24827:loc_FFF24827
  FFF2481F  6605              mov.l   #0, r5
  FFF24821  C3B5              mov.b   r5, [r11]
  FFF24823  F09C              bclr    #4, [r9].b
  FFF24825  2E34              bra.b   loc_FFF24859  ; XREF OUT: 0xFFF24859:loc_FFF24859
loc_FFF24827:
  ; XREF IN: 0xFFF2481E(Code_Near_Jump)
  FFF24827  F494              btst    #4, [r9].b
  FFF24829  17                beq.s   loc_FFF24830  ; XREF OUT: 0xFFF24830:loc_FFF24830
  FFF2482A  6605              mov.l   #0, r5
  FFF2482C  F09C              bclr    #4, [r9].b
  FFF2482E  2E32              bra.b   loc_FFF24860  ; XREF OUT: 0xFFF24860:loc_FFF24860
loc_FFF24830:
  ; XREF IN: 0xFFF24829(Code_Near_Jump)
  FFF24830  58B4              movu.b  [r11], r4
  FFF24832  6104              cmp     #0, r4
  FFF24834  2016              beq.b   loc_FFF2484A  ; XREF OUT: 0xFFF2484A:loc_FFF2484A
  FFF24836  6114              cmp     #1, r4
  FFF24838  2012              beq.b   loc_FFF2484A  ; XREF OUT: 0xFFF2484A:loc_FFF2484A
  FFF2483A  6124              cmp     #2, r4
  FFF2483C  200E              beq.b   loc_FFF2484A  ; XREF OUT: 0xFFF2484A:loc_FFF2484A
  FFF2483E  6134              cmp     #3, r4
  FFF24840  12                beq.s   loc_FFF2484A  ; XREF OUT: 0xFFF2484A:loc_FFF2484A
  FFF24841  6144              cmp     #4, r4
  FFF24843  17                beq.s   loc_FFF2484A  ; XREF OUT: 0xFFF2484A:loc_FFF2484A
  FFF24844  6154              cmp     #5, r4
  FFF24846  200C              beq.b   loc_FFF24852  ; XREF OUT: 0xFFF24852:loc_FFF24852
  FFF24848  2E14              bra.b   loc_FFF2485C  ; XREF OUT: 0xFFF2485C:loc_FFF2485C
loc_FFF2484A:
  ; XREF IN: 0xFFF24834(Code_Near_Jump), 0xFFF24838(Code_Near_Jump), 0xFFF2483C(Code_Near_Jump), 0xFFF24840(Code_Near_Jump), 0xFFF24843(Code_Near_Jump)
  FFF2484A  EF45              mov.l   r4, r5
  FFF2484C  6214              add     #1, r4
  FFF2484E  C3B4              mov.b   r4, [r11]
  FFF24850  2E10              bra.b   loc_FFF24860  ; XREF OUT: 0xFFF24860:loc_FFF24860
loc_FFF24852:
  ; XREF IN: 0xFFF24846(Code_Near_Jump)
  FFF24852  EF45              mov.l   r4, r5
  FFF24854  F8B400            mov.b   #0, [r11]
  FFF24857  F0A8              bclr    #0, [r10].b
loc_FFF24859:
  ; XREF IN: 0xFFF24825(Code_Near_Jump)
  FFF24859  6637              mov.l   #3, r7
  FFF2485B  0D                bra.s   loc_FFF24860  ; XREF OUT: 0xFFF24860:loc_FFF24860
loc_FFF2485C:
  ; XREF IN: 0xFFF24848(Code_Near_Jump)
  FFF2485C  6605              mov.l   #0, r5
  FFF2485E  C3B5              mov.b   r5, [r11]
loc_FFF24860:
  ; XREF IN: 0xFFF2482E(Code_Near_Jump), 0xFFF24850(Code_Near_Jump), 0xFFF2485B(Code_Near_Jump)
  FFF24860  5B58              movu.b  r5, r8
  FFF24862  6118              cmp     #1, r8
  FFF24864  2014              beq.b   loc_FFF24878  ; XREF OUT: 0xFFF24878:loc_FFF24878
  FFF24866  6128              cmp     #2, r8
  FFF24868  2023              beq.b   loc_FFF2488B  ; XREF OUT: 0xFFF2488B:loc_FFF2488B
  FFF2486A  6138              cmp     #3, r8
  FFF2486C  2032              beq.b   loc_FFF2489E  ; XREF OUT: 0xFFF2489E:loc_FFF2489E
  FFF2486E  6148              cmp     #4, r8
  FFF24870  2041              beq.b   loc_FFF248B1  ; XREF OUT: 0xFFF248B1:loc_FFF248B1
  FFF24872  6158              cmp     #5, r8
  FFF24874  204F              beq.b   loc_FFF248C3  ; XREF OUT: 0xFFF248C3:loc_FFF248C3
  FFF24876  2E5E              bra.b   loc_FFF248D4  ; XREF OUT: 0xFFF248D4:loc_FFF248D4
loc_FFF24878:
  ; XREF IN: 0xFFF24864(Code_Near_Jump)
  FFF24878  F90201D1B50000    mov.l   #byte_B5D1, 8+var_4[sp]  ; XREF OUT: 0x0000B5D1:byte_B5D1
  FFF2487F  F802F9B10000      mov.l   #byte_B1F9, 8+var_8[sp]  ; XREF OUT: 0x0000B1F9:byte_B1F9
  FFF24885  FB3A0901          mov.l   #109h, r3
  FFF24889  2E5A              bra.b   loc_FFF248E3  ; XREF OUT: 0xFFF248E3:loc_FFF248E3
loc_FFF2488B:
  ; XREF IN: 0xFFF24868(Code_Near_Jump)
  FFF2488B  F90201DAB60000    mov.l   #byte_B6DA, 8+var_4[sp]  ; XREF OUT: 0x0000B6DA:byte_B6DA
  FFF24892  F80202B30000      mov.l   #byte_B302, 8+var_8[sp]  ; XREF OUT: 0x0000B302:byte_B302
  FFF24898  FB3A3801          mov.l   #138h, r3
  FFF2489C  2E47              bra.b   loc_FFF248E3  ; XREF OUT: 0xFFF248E3:loc_FFF248E3
loc_FFF2489E:
  ; XREF IN: 0xFFF2486C(Code_Near_Jump)
  FFF2489E  F9020112B80000    mov.l   #byte_B812, 8+var_4[sp]  ; XREF OUT: 0x0000B812:byte_B812
  FFF248A5  F8023AB40000      mov.l   #byte_B43A, 8+var_8[sp]  ; XREF OUT: 0x0000B43A:byte_B43A
  FFF248AB  FB3A2A01          mov.l   #12Ah, r3
  FFF248AF  2E34              bra.b   loc_FFF248E3  ; XREF OUT: 0xFFF248E3:loc_FFF248E3
loc_FFF248B1:
  ; XREF IN: 0xFFF24870(Code_Near_Jump)
  FFF248B1  F902013CB90000    mov.l   #byte_B93C, 8+var_4[sp]  ; XREF OUT: 0x0000B93C:byte_B93C
  FFF248B8  F80264B50000      mov.l   #byte_B564, 8+var_8[sp]  ; XREF OUT: 0x0000B564:byte_B564
  FFF248BE  754339            mov.l   #39h, r3 ; '9'
  FFF248C1  2E22              bra.b   loc_FFF248E3  ; XREF OUT: 0xFFF248E3:loc_FFF248E3
loc_FFF248C3:
  ; XREF IN: 0xFFF24874(Code_Near_Jump)
  FFF248C3  F9020175B90000    mov.l   #byte_B975, 8+var_4[sp]  ; XREF OUT: 0x0000B975:byte_B975
  FFF248CA  F8029DB50000      mov.l   #byte_B59D, 8+var_8[sp]  ; XREF OUT: 0x0000B59D:byte_B59D
  FFF248D0  66B3              mov.l   #0Bh, r3
  FFF248D2  2E11              bra.b   loc_FFF248E3  ; XREF OUT: 0xFFF248E3:loc_FFF248E3
loc_FFF248D4:
  ; XREF IN: 0xFFF24876(Code_Near_Jump)
  FFF248D4  F90201C8B50000    mov.l   #byte_B5C8, 8+var_4[sp]  ; XREF OUT: 0x0000B5C8:byte_B5C8
  FFF248DB  F802F0B10000      mov.l   #byte_B1F0, 8+var_8[sp]  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF248E1  6693              mov.l   #9, r3
loc_FFF248E3:
  ; XREF IN: 0xFFF24889(Code_Near_Jump), 0xFFF2489C(Code_Near_Jump), 0xFFF248AF(Code_Near_Jump), 0xFFF248C1(Code_Near_Jump), 0xFFF248D2(Code_Near_Jump)
  FFF248E3  EF02              mov.l   sp, r2
  FFF248E5  710104            add     #8+var_4, sp, r1
  FFF248E8  052C63FF          bsr.a   sub_FFF1AC14  ; XREF OUT: 0xFFF1AC14:sub_FFF1AC14
  FFF248EC  5F16              movu.w  r1, r6
  FFF248EE  6106              cmp     #0, r6
  FFF248F0  2032              beq.b   loc_FFF24922  ; XREF OUT: 0xFFF24922:loc_FFF24922
  FFF248F2  A809              mov.l   8+var_4[sp], r1
  FFF248F4  EC02              mov.l   8+var_8[sp], r2
  FFF248F6  EF63              mov.l   r6, r3
  FFF248F8  7F8F              smovf
  FFF248FA  FB52C8B50000      mov.l   #byte_B5C8, r5  ; XREF OUT: 0x0000B5C8:byte_B5C8
  FFF24900  A80A              mov.l   8+var_4[sp], r2
  FFF24902  EF63              mov.l   r6, r3
  FFF24904  FF0152            sub     r5, r2, r1
  FFF24907  5F11              movu.w  r1, r1
  FFF24909  395F00            bsr.w   sub_FFF24968  ; XREF OUT: 0xFFF24968:sub_FFF24968
  FFF2490C  6108              cmp     #0, r8
  FFF2490E  2012              beq.b   loc_FFF24920  ; XREF OUT: 0xFFF24920:loc_FFF24920
  FFF24910  6158              cmp     #5, r8
  FFF24912  200E              beq.b   loc_FFF24920  ; XREF OUT: 0xFFF24920:loc_FFF24920
  FFF24914  FBF29DB50000      mov.l   #byte_B59D, r15  ; XREF OUT: 0x0000B59D:byte_B59D
  FFF2491A  58F5              movu.b  [r15], r5
  FFF2491C  6215              add     #1, r5
  FFF2491E  C3F5              mov.b   r5, [r15]
loc_FFF24920:
  ; XREF IN: 0xFFF2490E(Code_Near_Jump), 0xFFF24912(Code_Near_Jump)
  FFF24920  6637              mov.l   #3, r7
loc_FFF24922:
  ; XREF IN: 0xFFF248F0(Code_Near_Jump)
  FFF24922  6217              add     #1, r7
  FFF24924  5B77              movu.b  r7, r7
  FFF24926  6137              cmp     #3, r7
  FFF24928  2805              bge.b   loc_FFF2492D  ; XREF OUT: 0xFFF2492D:loc_FFF2492D
  FFF2492A  38F2FE            bra.w   loc_FFF2481C  ; XREF OUT: 0xFFF2481C:loc_FFF2481C
loc_FFF2492D:
  ; XREF IN: 0xFFF24928(Code_Near_Jump)
  FFF2492D  3F6B08            rtsd    #20h, r6-r11
