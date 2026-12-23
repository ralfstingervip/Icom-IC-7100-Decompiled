; ============================================================================
; Function: sub_FFF2D9B5
; Address:  0xFFF2D9B5 - 0xFFF2DA5A (size=165 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2DC9D (sub_FFF2DC9D) [Code_Near_Call]
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
;   -> 0xFFF295CD (sub_FFF295CD) [Code_Near_Call]
; ============================================================================

sub_FFF2D9B5:
  ; XREF IN: 0xFFF85B94(Data_Offset)
  FFF2D9B5  6E6A              pushm   r6-r10
  FFF2D9B7  7100EC            add     #-14h, sp, sp
  FFF2D9BA  5B38              movu.b  r3, r8
  FFF2D9BC  EF4A              mov.l   r4, r10
  FFF2D9BE  EF26              mov.l   r2, r6
  FFF2D9C0  EF1F              mov.l   r1, r15
  FFF2D9C2  6625              mov.l   #2, r5
  FFF2D9C4  6108              cmp     #0, r8
  FFF2D9C6  13                beq.s   loc_FFF2D9C9  ; XREF OUT: 0xFFF2D9C9:loc_FFF2D9C9
  FFF2D9C7  6615              mov.l   #1, r5
loc_FFF2D9C9:
  ; XREF IN: 0xFFF2D9C6(Code_Near_Jump)
  FFF2D9C9  EF57              mov.l   r5, r7
  FFF2D9CB  F8A402            mov.b   #2, [r10]
  FFF2D9CE  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D9D4  EF01              mov.l   sp, r1
  FFF2D9D6  6613              mov.l   #1, r3
  FFF2D9D8  EFF2              mov.l   r15, r2
  FFF2D9DA  595901            movu.b  1[r5], r9
  FFF2D9DD  39C002            bsr.w   sub_FFF2DC9D  ; XREF OUT: 0xFFF2DC9D:sub_FFF2DC9D
  FFF2D9E0  710104            add     #14h+var_10, sp, r1
  FFF2D9E3  6613              mov.l   #1, r3
  FFF2D9E5  EF62              mov.l   r6, r2
  FFF2D9E7  39B602            bsr.w   sub_FFF2DC9D  ; XREF OUT: 0xFFF2DC9D:sub_FFF2DC9D
  FFF2D9EA  EC01              mov.l   14h+var_14[sp], r1
  FFF2D9EC  6602              mov.l   #0, r2
  FFF2D9EE  055A0BFE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2D9F2  8201              mov.b   r1, 14h+var_C[sp]
  FFF2D9F4  A809              mov.l   14h+var_10[sp], r1
  FFF2D9F6  6602              mov.l   #0, r2
  FFF2D9F8  05500BFE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2D9FC  8209              mov.b   r1, 14h+var_B[sp]
  FFF2D9FE  710408            add     #14h+var_C, sp, r4
  FFF2DA01  FEC845            movu.b  [r8, r4], r5
  FFF2DA04  EF16              mov.l   r1, r6
  FFF2DA06  7C75              btst    #7, r5
  FFF2DA08  214D              bne.b   loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
  FFF2DA0A  6108              cmp     #0, r8
  FFF2DA0C  200F              beq.b   loc_FFF2DA1B  ; XREF OUT: 0xFFF2DA1B:loc_FFF2DA1B
  FFF2DA0E  450608            cmp     14h+var_C[sp], r6
  FFF2DA11  2144              bne.b   loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
  FFF2DA13  EC04              mov.l   14h+var_14[sp], r4
  FFF2DA15  06850401          cmp     14h+var_10[sp].l, r4
  FFF2DA19  243C              bgtu.b  loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
loc_FFF2DA1B:
  ; XREF IN: 0xFFF2DA0C(Code_Near_Jump)
  FFF2DA1B  71020C            add     #14h+var_8, sp, r2
  FFF2DA1E  710110            add     #14h+var_4, sp, r1
  FFF2DA21  EF93              mov.l   r9, r3
  FFF2DA23  05AABBFF          bsr.a   sub_FFF295CD  ; XREF OUT: 0xFFF295CD:sub_FFF295CD
  FFF2DA27  A904              mov.l   14h+var_4[sp], r4
  FFF2DA29  6104              cmp     #0, r4
  FFF2DA2B  10                beq.s   loc_FFF2DA33  ; XREF OUT: 0xFFF2DA33:loc_FFF2DA33
  FFF2DA2C  FE6805            mov.l   [r8, sp], r5
  FFF2DA2F  4745              cmp     r4, r5
  FFF2DA31  2524              bleu.b  loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
loc_FFF2DA33:
  ; XREF IN: 0xFFF2DA2B(Code_Near_Jump)
  FFF2DA33  A88C              mov.l   14h+var_8[sp], r4
  FFF2DA35  6104              cmp     #0, r4
  FFF2DA37  10                beq.s   loc_FFF2DA3F  ; XREF OUT: 0xFFF2DA3F:loc_FFF2DA3F
  FFF2DA38  FE6805            mov.l   [r8, sp], r5
  FFF2DA3B  4745              cmp     r4, r5
  FFF2DA3D  2218              bgeu.b  loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
loc_FFF2DA3F:
  ; XREF IN: 0xFFF2DA37(Code_Near_Jump)
  FFF2DA3F  6607              mov.l   #0, r7
  FFF2DA41  F8A404            mov.b   #4, [r10]
  FFF2DA44  6108              cmp     #0, r8
  FFF2DA46  210F              bne.b   loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
  FFF2DA48  450608            cmp     14h+var_C[sp], r6
  FFF2DA4B  18                bne.s   loc_FFF2DA53  ; XREF OUT: 0xFFF2DA53:loc_FFF2DA53
  FFF2DA4C  A80C              mov.l   14h+var_10[sp], r4
  FFF2DA4E  068404            cmp     [sp].l, r4
  FFF2DA51  2204              bgeu.b  loc_FFF2DA55  ; XREF OUT: 0xFFF2DA55:loc_FFF2DA55
loc_FFF2DA53:
  ; XREF IN: 0xFFF2DA4B(Code_Near_Jump)
  FFF2DA53  6617              mov.l   #1, r7
loc_FFF2DA55:
  ; XREF IN: 0xFFF2DA08(Code_Near_Jump), 0xFFF2DA11(Code_Near_Jump), 0xFFF2DA19(Code_Near_Jump), 0xFFF2DA31(Code_Near_Jump), 0xFFF2DA3D(Code_Near_Jump), 0xFFF2DA46(Code_Near_Jump), 0xFFF2DA51(Code_Near_Jump)
  FFF2DA55  5B71              movu.b  r7, r1
  FFF2DA57  3F6A0A            rtsd    #28h, r6-r10
