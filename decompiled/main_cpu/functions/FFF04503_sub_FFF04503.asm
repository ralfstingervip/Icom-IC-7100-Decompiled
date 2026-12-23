; ============================================================================
; Function: sub_FFF04503
; Address:  0xFFF04503 - 0xFFF04637 (size=308 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF35692 (sub_FFF35692) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
; ============================================================================

sub_FFF04503:
  ; XREF IN: 0xFFF7D004(Data_Offset)
  FFF04503  6E6C              pushm   r6-r12
  FFF04505  6608              mov.l   #0, r8
  FFF04507  5B19              movu.b  r1, r9
  FFF04509  EF8B              mov.l   r8, r11
  FFF0450B  6109              cmp     #0, r9
  FFF0450D  2122              bne.b   loc_FFF0452F  ; XREF OUT: 0xFFF0452F:loc_FFF0452F
  FFF0450F  FB423FD50000      mov.l   #byte_D53F, r4  ; XREF OUT: 0x0000D53F:byte_D53F
  FFF04515  FBA2202C0000      mov.l   #byte_2C20, r10  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0451B  6601              mov.l   #0, r1
  FFF0451D  FBC2202C0000      mov.l   #byte_2C20, r12  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04523  C04A              mov.b   [r4], [r10]
  FFF04525  C54A0101          mov.b   1[r4], 1[r10]
  FFF04529  C7C109            mov.b   r1, 9[r12]
  FFF0452C  388400            bra.w   loc_FFF045B0  ; XREF OUT: 0xFFF045B0:loc_FFF045B0
loc_FFF0452F:
  ; XREF IN: 0xFFF0450D(Code_Near_Jump)
  FFF0452F  FBC2202C0000      mov.l   #byte_2C20, r12  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04535  59C409            movu.b  9[r12], r4
  FFF04538  FBA2202C0000      mov.l   #byte_2C20, r10  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0453E  6414              and     #1, r4
  FFF04540  FF27A4            add     r10, r4, r7
  FFF04543  5876              movu.b  [r7], r6
  FFF04545  054D1103          bsr.a   sub_FFF35692  ; XREF OUT: 0xFFF35692:sub_FFF35692
  FFF04549  5DC503            movu.w  6[r12], r5
  FFF0454C  4751              cmp     r5, r1
  FFF0454E  2B0E              ble.b   loc_FFF0455C  ; XREF OUT: 0xFFF0455C:loc_FFF0455C
  FFF04550  C7C603            mov.b   r6, 3[r12]
  FFF04553  D7C103            mov.w   r1, 6[r12]
  FFF04556  F9C40800          mov.b   #0, 8[r12]
  FFF0455A  2E13              bra.b   loc_FFF0456D  ; XREF OUT: 0xFFF0456D:loc_FFF0456D
loc_FFF0455C:
  ; XREF IN: 0xFFF0454E(Code_Near_Jump)
  FFF0455C  4751              cmp     r5, r1
  FFF0455E  280F              bge.b   loc_FFF0456D  ; XREF OUT: 0xFFF0456D:loc_FFF0456D
  FFF04560  59C508            movu.b  8[r12], r5
  FFF04563  6105              cmp     #0, r5
  FFF04565  18                bne.s   loc_FFF0456D  ; XREF OUT: 0xFFF0456D:loc_FFF0456D
  FFF04566  C7C604            mov.b   r6, 4[r12]
  FFF04569  F9C40801          mov.b   #1, 8[r12]
loc_FFF0456D:
  ; XREF IN: 0xFFF0455A(Code_Near_Jump), 0xFFF0455E(Code_Near_Jump), 0xFFF04565(Code_Near_Jump)
  FFF0456D  59C302            movu.b  2[r12], r3
  FFF04570  4736              cmp     r3, r6
  FFF04572  2818              bge.b   loc_FFF0458A  ; XREF OUT: 0xFFF0458A:loc_FFF0458A
  FFF04574  6216              add     #1, r6
  FFF04576  5F64              movu.w  r6, r4
  FFF04578  FC1743            min     r4, r3
  FFF0457B  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF04581  C373              mov.b   r3, [r7]
  FFF04583  3D450A            mov.w   #0Ah, 0Ah[r4]
  FFF04586  6618              mov.l   #1, r8
  FFF04588  2E1D              bra.b   loc_FFF045A5  ; XREF OUT: 0xFFF045A5:loc_FFF045A5
loc_FFF0458A:
  ; XREF IN: 0xFFF04572(Code_Near_Jump)
  FFF0458A  59C508            movu.b  8[r12], r5
  FFF0458D  6105              cmp     #0, r5
  FFF0458F  1C                bne.s   loc_FFF04593  ; XREF OUT: 0xFFF04593:loc_FFF04593
  FFF04590  C7C604            mov.b   r6, 4[r12]
loc_FFF04593:
  ; XREF IN: 0xFFF0458F(Code_Near_Jump)
  FFF04593  59C503            movu.b  3[r12], r5
  FFF04596  59C109            movu.b  9[r12], r1
  FFF04599  49C504            add     4[r12], r5
  FFF0459C  6815              shlr    #1, r5
  FFF0459E  C375              mov.b   r5, [r7]
  FFF045A0  6131              cmp     #3, r1
  FFF045A2  19                bne.s   loc_FFF045AB  ; XREF OUT: 0xFFF045AB:loc_FFF045AB
  FFF045A3  661B              mov.l   #1, r11
loc_FFF045A5:
  ; XREF IN: 0xFFF04588(Code_Near_Jump)
  FFF045A5  6108              cmp     #0, r8
  FFF045A7  214E              bne.b   loc_FFF045F5  ; XREF OUT: 0xFFF045F5:loc_FFF045F5
  FFF045A9  2E65              bra.b   loc_FFF0460E  ; XREF OUT: 0xFFF0460E:loc_FFF0460E
loc_FFF045AB:
  ; XREF IN: 0xFFF045A2(Code_Near_Jump)
  FFF045AB  6211              add     #1, r1
  FFF045AD  C7C109            mov.b   r1, 9[r12]
loc_FFF045B0:
  ; XREF IN: 0xFFF0452C(Code_Near_Jump)
  FFF045B0  5B11              movu.b  r1, r1
  FFF045B2  EF15              mov.l   r1, r5
  FFF045B4  6415              and     #1, r5
  FFF045B6  FF22A5            add     r10, r5, r2
  FFF045B9  5825              movu.b  [r2], r5
  FFF045BB  6219              add     #1, r9
  FFF045BD  7153F0            add     #-10h, r5, r3
  FFF045C0  6121              cmp     #2, r1
  FFF045C2  2804              bge.b   loc_FFF045C6  ; XREF OUT: 0xFFF045C6:loc_FFF045C6
  FFF045C4  6603              mov.l   #0, r3
loc_FFF045C6:
  ; XREF IN: 0xFFF045C2(Code_Near_Jump)
  FFF045C6  FD744300          max     #0, r3
  FFF045CA  715410            add     #10h, r5, r4
  FFF045CD  6121              cmp     #2, r1
  FFF045CF  2805              bge.b   loc_FFF045D4  ; XREF OUT: 0xFFF045D4:loc_FFF045D4
  FFF045D1  7544FF            mov.l   #-1, r4
loc_FFF045D4:
  ; XREF IN: 0xFFF045CF(Code_Near_Jump)
  FFF045D4  FD7854FF00        min     #0FFh, r4
  FFF045D9  C7C402            mov.b   r4, 2[r12]
  FFF045DC  6605              mov.l   #0, r5
  FFF045DE  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF045E4  D7C503            mov.w   r5, 6[r12]
  FFF045E7  C7C508            mov.b   r5, 8[r12]
  FFF045EA  C74907            mov.b   r9, 7[r4]
  FFF045ED  3D4564            mov.w   #64h, 0Ah[r4] ; 'd'
  FFF045F0  C323              mov.b   r3, [r2]
  FFF045F2  C7C303            mov.b   r3, 3[r12]
loc_FFF045F5:
  ; XREF IN: 0xFFF045A7(Code_Near_Jump)
  FFF045F5  FB523FD50000      mov.l   #byte_D53F, r5  ; XREF OUT: 0x0000D53F:byte_D53F
  FFF045FB  C0A5              mov.b   [r10], [r5]
  FFF045FD  C5A50101          mov.b   1[r10], 1[r5]
  FFF04601  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04607  F055              bset    #5, [r5].b
  FFF04609  F054              bset    #4, [r5].b
  FFF0460B  39DE01            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
loc_FFF0460E:
  ; XREF IN: 0xFFF045A9(Code_Near_Jump)
  FFF0460E  610B              cmp     #0, r11
  FFF04610  2024              beq.b   loc_FFF04634  ; XREF OUT: 0xFFF04634:loc_FFF04634
  FFF04612  5DC403            movu.w  6[r12], r4
  FFF04615  FB3221D50000      mov.l   #byte_D521, r3  ; XREF OUT: 0x0000D521:byte_D521
  FFF0461B  6621              mov.l   #2, r1
  FFF0461D  06C53403          cmp     6[r3].uw, r4
  FFF04621  2B10              ble.b   loc_FFF04631  ; XREF OUT: 0xFFF04631:loc_FFF04631
  FFF04623  FB523FD50000      mov.l   #byte_D53F, r5  ; XREF OUT: 0x0000D53F:byte_D53F
  FFF04629  C0A5              mov.b   [r10], [r5]
  FFF0462B  C5A50101          mov.b   1[r10], 1[r5]
  FFF0462F  6611              mov.l   #1, r1
loc_FFF04631:
  ; XREF IN: 0xFFF04621(Code_Near_Jump)
  FFF04631  39CB01            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF04634:
  ; XREF IN: 0xFFF04610(Code_Near_Jump)
  FFF04634  3F6C07            rtsd    #1Ch, r6-r12
