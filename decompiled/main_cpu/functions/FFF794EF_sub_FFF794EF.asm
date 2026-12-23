; ============================================================================
; Function: sub_FFF794EF
; Address:  0xFFF794EF - 0xFFF79609 (size=282 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7961D (sub_FFF79609) [Code_Near_Call]
;   <- 0xFFF796AD (sub_FFF79684) [Code_Near_Call]
;   <- 0xFFF796EC (sub_FFF796BD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
; ============================================================================

sub_FFF794EF:
  ; XREF IN: 0xFFF7961D(Code_Near_Call), 0xFFF796AD(Code_Near_Call), 0xFFF796EC(Code_Near_Call)
  FFF794EF  6E69              pushm   r6-r9
  FFF794F1  710080            add     #-80h, sp, sp
  FFF794F4  E010              mov.l   [r1], 80h+var_80[sp]
  FFF794F6  AB1C              mov.l   34h[r1], r4
  FFF794F8  EF28              mov.l   r2, r8
  FFF794FA  EF16              mov.l   r1, r6
  FFF794FC  FB56FF            mov.l   #-1, r5
  FFF794FF  6104              cmp     #0, r4
  FFF79501  13                beq.s   loc_FFF79504  ; XREF OUT: 0xFFF79504:loc_FFF79504
  FFF79502  A8CD              mov.l   0Ch[r4], r5
loc_FFF79504:
  ; XREF IN: 0xFFF79501(Code_Near_Jump)
  FFF79504  A00D              mov.l   r5, 80h+var_7C[sp]
  FFF79506  EC64              mov.l   [r6], r4
  FFF79508  FB32207FF8FF      mov.l   #byte_FFF87F20, r3; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF7950E  FDA447            shar    #4, r4, r7
  FFF79511  6A84              shar    #8, r4
  FFF79513  5B45              movu.b  r4, r5
  FFF79515  6C35              shll    #3, r5
  FFF79517  4B53              add     r5, r3
  FFF79519  EC32              mov.l   [r3], r2
  FFF7951B  FB96FF            mov.l   #-1, r9
  FFF7951E  71010C            add     #80h+var_74, sp, r1
  FFF79521  EF93              mov.l   r9, r3
  FFF79523  64F7              and     #0Fh, r7
  FFF79525  7F87              smovu
  FFF79527  EC65              mov.l   [r6], r5
  FFF79529  64F5              and     #0Fh, r5
  FFF7952B  715430            add     #30h, r5, r4 ; '0'
  FFF7952E  8384              mov.b   r4, 80h+var_72[sp]
  FFF79530  717561            add     #61h, r7, r5 ; 'a'
  FFF79533  61F7              cmp     #0Fh, r7
  FFF79535  1C                bne.s   loc_FFF79539  ; XREF OUT: 0xFFF79539:loc_FFF79539
  FFF79536  75452A            mov.l   #2Ah, r5 ; '*'
loc_FFF79539:
  ; XREF IN: 0xFFF79535(Code_Near_Jump)
  FFF79539  838D              mov.b   r5, 80h+var_71[sp]
  FFF7953B  3C8000            mov.b   #0, 80h+var_70[sp]
  FFF7953E  A96D              mov.l   14h[r6], r5
  FFF79540  71012C            add     #80h+var_54, sp, r1
  FFF79543  EC52              mov.l   [r5], r2
  FFF79545  EF93              mov.l   r9, r3
  FFF79547  7F87              smovu
  FFF79549  71011C            add     #80h+var_64, sp, r1
  FFF7954C  716224            add     #24h, r6, r2 ; '$'
  FFF7954F  EF93              mov.l   r9, r3
  FFF79551  7F87              smovu
  FFF79553  6604              mov.l   #0, r4
  FFF79555  A084              mov.l   r4, 80h+var_78[sp]
  FFF79557  B8E5              movu.w  4[r6], r5
  FFF79559  7C05              btst    #0, r5
  FFF7955B  17                beq.s   loc_FFF79562  ; XREF OUT: 0xFFF79562:loc_FFF79562
  FFF7955C  6614              mov.l   #1, r4
  FFF7955E  A084              mov.l   r4, 80h+var_78[sp]
  FFF79560  B8E5              movu.w  4[r6], r5
loc_FFF79562:
  ; XREF IN: 0xFFF7955B(Code_Near_Jump)
  FFF79562  7C15              btst    #1, r5
  FFF79564  17                beq.s   loc_FFF7956B  ; XREF OUT: 0xFFF7956B:loc_FFF7956B
  FFF79565  7814              bset    #1, r4
  FFF79567  A084              mov.l   r4, 80h+var_78[sp]
  FFF79569  B8E5              movu.w  4[r6], r5
loc_FFF7956B:
  ; XREF IN: 0xFFF79564(Code_Near_Jump)
  FFF7956B  7CA5              btst    #0Ah, r5
  FFF7956D  17                beq.s   loc_FFF79574  ; XREF OUT: 0xFFF79574:loc_FFF79574
  FFF7956E  7824              bset    #2, r4
  FFF79570  A084              mov.l   r4, 80h+var_78[sp]
  FFF79572  B8E5              movu.w  4[r6], r5
loc_FFF79574:
  ; XREF IN: 0xFFF7956D(Code_Near_Jump)
  FFF79574  7C45              btst    #4, r5
  FFF79576  17                beq.s   loc_FFF7957D  ; XREF OUT: 0xFFF7957D:loc_FFF7957D
  FFF79577  7844              bset    #4, r4
  FFF79579  A084              mov.l   r4, 80h+var_78[sp]
  FFF7957B  B8E5              movu.w  4[r6], r5
loc_FFF7957D:
  ; XREF IN: 0xFFF79576(Code_Near_Jump)
  FFF7957D  7C55              btst    #5, r5
  FFF7957F  17                beq.s   loc_FFF79586  ; XREF OUT: 0xFFF79586:loc_FFF79586
  FFF79580  7854              bset    #5, r4
  FFF79582  A084              mov.l   r4, 80h+var_78[sp]
  FFF79584  B8E5              movu.w  4[r6], r5
loc_FFF79586:
  ; XREF IN: 0xFFF7957F(Code_Near_Jump)
  FFF79586  7C65              btst    #6, r5
  FFF79588  15                beq.s   loc_FFF7958D  ; XREF OUT: 0xFFF7958D:loc_FFF7958D
  FFF79589  7864              bset    #6, r4
  FFF7958B  A084              mov.l   r4, 80h+var_78[sp]
loc_FFF7958D:
  ; XREF IN: 0xFFF79588(Code_Near_Jump)
  FFF7958D  D5603A1F          mov.w   74h[r6], 80h+var_42[sp]
  FFF79591  710140            add     #80h+var_40, sp, r1
  FFF79594  716264            add     #64h, r6, r2 ; 'd'
  FFF79597  754310            mov.l   #10h, r3
  FFF7959A  7F8F              smovf
  FFF7959C  6614              mov.l   #1, r4
  FFF7959E  E5601814          mov.l   60h[r6], 80h+var_30[sp]
  FFF795A2  596547            movu.b  47h[r6], r5
  FFF795A5  EF43              mov.l   r4, r3
  FFF795A7  FD6253            shll    r5, r3
  FFF795AA  A50B              mov.l   r3, 80h+var_2C[sp]
  FFF795AC  E5601616          mov.l   58h[r6], 80h+var_28[sp]
  FFF795B0  E5601717          mov.l   5Ch[r6], 80h+var_24[sp]
  FFF795B4  E5601418          mov.l   50h[r6], 80h+var_20[sp]
  FFF795B8  E5601519          mov.l   54h[r6], 80h+var_1C[sp]
  FFF795BC  596545            movu.b  45h[r6], r5
  FFF795BF  EF43              mov.l   r4, r3
  FFF795C1  FD6253            shll    r5, r3
  FFF795C4  A683              mov.l   r3, 80h+var_18[sp]
  FFF795C6  596546            movu.b  46h[r6], r5
  FFF795C9  EF43              mov.l   r4, r3
  FFF795CB  FD6253            shll    r5, r3
  FFF795CE  A68B              mov.l   r3, 80h+var_14[sp]
  FFF795D0  596547            movu.b  47h[r6], r5
  FFF795D3  EF02              mov.l   sp, r2
  FFF795D5  FD6254            shll    r5, r4
  FFF795D8  A704              mov.l   r4, 80h+var_10[sp]
  FFF795DA  E560121D          mov.l   48h[r6], 80h+var_C[sp]
  FFF795DE  E560131E          mov.l   4Ch[r6], 80h+var_8[sp]
  FFF795E2  AC64              mov.l   40h[r6], r4
  FFF795E4  596544            movu.b  44h[r6], r5
  FFF795E7  754380            mov.l   #-80h, r3
  FFF795EA  FD6254            shll    r5, r4
  FFF795ED  A78C              mov.l   r4, 80h+var_4[sp]
  FFF795EF  D5603B1E          mov.w   76h[r6], 80h+var_44[sp]
  FFF795F3  EF81              mov.l   r8, r1
  FFF795F5  05880F00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF795F9  755180            cmp     #-80h, r1
  FFF795FC  1E                bne.s   loc_FFF79602  ; XREF OUT: 0xFFF79602:loc_FFF79602
  FFF795FD  6601              mov.l   #0, r1
  FFF795FF  3F6924            rtsd    #90h, r6-r9
loc_FFF79602:
  ; XREF IN: 0xFFF795FC(Code_Near_Jump)
  FFF79602  FB1AEAB9          mov.l   #-4616h, r1
  FFF79606  3F6924            rtsd    #90h, r6-r9
