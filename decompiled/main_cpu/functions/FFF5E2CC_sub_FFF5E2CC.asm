; ============================================================================
; Function: sub_FFF5E2CC
; Address:  0xFFF5E2CC - 0xFFF5E429 (size=349 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E4FB (sub_FFF5E4A0) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF5E2BC (sub_FFF5E2BC) [Code_Near_Call]
;   -> 0xFFF64B10 (sub_FFF64B10) [Code_Near_Call]
;   -> 0xFFF6522B (sub_FFF6522B) [Code_Near_Call]
;   -> 0xFFF64B1E (sub_FFF64B1E) [Code_Near_Call]
;   -> 0xFFF64AAD (sub_FFF64AAD) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF63147 (sub_FFF63147) [Code_Near_Call]
;   -> 0xFFF5EAF7 (sub_FFF5EAF7) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF95: 'C:\\IC-7100'
; ============================================================================

sub_FFF5E2CC:
  ; XREF IN: 0xFFF5E4FB(Code_Near_Call)
  FFF5E2CC  6E6B              pushm   r6-r11
  FFF5E2CE  6080              sub     #8, sp
  FFF5E2D0  EF28              mov.l   r2, r8
  FFF5E2D2  EF3A              mov.l   r3, r10
  FFF5E2D4  EF19              mov.l   r1, r9
  FFF5E2D6  FB2295EFF9FF      mov.l   #aCIc7100_0, r2; "C:\\IC-7100"  ; XREF OUT: 0xFFF9EF95:aCIc7100_0
  FFF5E2DC  EF81              mov.l   r8, r1
  FFF5E2DE  66B3              mov.l   #0Bh, r3
  FFF5E2E0  EF46              mov.l   r4, r6
  FFF5E2E2  7F87              smovu
  FFF5E2E4  FBB6FF            mov.l   #-1, r11
  FFF5E2E7  EF81              mov.l   r8, r1
  FFF5E2E9  6602              mov.l   #0, r2
  FFF5E2EB  EFB3              mov.l   r11, r3
  FFF5E2ED  7F80              suntil.b
  FFF5E2EF  FB22C0EFF9FF      mov.l   #asc_FFF9EFC0, r2; "\\"  ; XREF OUT: 0xFFF9EFC0:asc_FFF9EFC0
  FFF5E2F5  6011              sub     #1, r1
  FFF5E2F7  7F87              smovu
  FFF5E2F9  EF81              mov.l   r8, r1
  FFF5E2FB  6602              mov.l   #0, r2
  FFF5E2FD  EFB3              mov.l   r11, r3
  FFF5E2FF  7F80              suntil.b
  FFF5E301  EF62              mov.l   r6, r2
  FFF5E303  6011              sub     #1, r1
  FFF5E305  7F87              smovu
  FFF5E307  EF81              mov.l   r8, r1
  FFF5E309  6602              mov.l   #0, r2
  FFF5E30B  EFB3              mov.l   r11, r3
  FFF5E30D  7F80              suntil.b
  FFF5E30F  FB22C0EFF9FF      mov.l   #asc_FFF9EFC0, r2; "\\"  ; XREF OUT: 0xFFF9EFC0:asc_FFF9EFC0
  FFF5E315  6011              sub     #1, r1
  FFF5E317  7F87              smovu
  FFF5E319  5B95              movu.b  r9, r5
  FFF5E31B  FB721C77F8FF      mov.l   #unk_FFF8771C, r7  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5E321  751548            mul     #48h, r5 ; 'H'
  FFF5E324  4B57              add     r5, r7
  FFF5E326  A974              mov.l   10h[r7], r4
  FFF5E328  EC45              mov.l   [r4], r5
  FFF5E32A  06857510          cmp     40h[r7].l, r5
  FFF5E32E  2134              bne.b   loc_FFF5E362  ; XREF OUT: 0xFFF5E362:loc_FFF5E362
  FFF5E330  A87C              mov.l   4[r7], r4
  FFF5E332  5845              movu.b  [r4], r5
  FFF5E334  75551A            cmp     #1Ah, r5
  FFF5E337  1F                bne.s   loc_FFF5E33E  ; XREF OUT: 0xFFF5E33E:loc_FFF5E33E
  FFF5E338  FB86F5            mov.l   #-0Bh, r8
  FFF5E33B  38E900            bra.w   loc_FFF5E424  ; XREF OUT: 0xFFF5E424:loc_FFF5E424
loc_FFF5E33E:
  ; XREF IN: 0xFFF5E337(Code_Near_Jump)
  FFF5E33E  6215              add     #1, r5
  FFF5E340  C345              mov.b   r5, [r4]
  FFF5E342  A87C              mov.l   4[r7], r4
  FFF5E344  AA0B              mov.l   8+arg_0[sp], r3
  FFF5E346  5845              movu.b  [r4], r5
  FFF5E348  715540            add     #40h, r5, r5 ; '@'
  FFF5E34B  C7A508            mov.b   r5, 8[r10]
  FFF5E34E  F9A40900          mov.b   #0, 9[r10]
  FFF5E352  6103              cmp     #0, r3
  FFF5E354  200E              beq.b   loc_FFF5E362  ; XREF OUT: 0xFFF5E362:loc_FFF5E362
  FFF5E356  A87D              mov.l   4[r7], r5
  FFF5E358  5854              movu.b  [r5], r4
  FFF5E35A  714440            add     #40h, r4, r4 ; '@'
  FFF5E35D  8234              mov.b   r4, 8[r3]
  FFF5E35F  3C3900            mov.b   #0, 9[r3]
loc_FFF5E362:
  ; XREF IN: 0xFFF5E32E(Code_Near_Jump), 0xFFF5E354(Code_Near_Jump)
  FFF5E362  EF81              mov.l   r8, r1
  FFF5E364  6602              mov.l   #0, r2
  FFF5E366  EFB3              mov.l   r11, r3
  FFF5E368  7F80              suntil.b
  FFF5E36A  EFA2              mov.l   r10, r2
  FFF5E36C  6011              sub     #1, r1
  FFF5E36E  7F87              smovu
  FFF5E370  A97C              mov.l   14h[r7], r4
  FFF5E372  EC45              mov.l   [r4], r5
  FFF5E374  06857511          cmp     44h[r7].l, r5
  FFF5E378  2905              blt.b   loc_FFF5E37D  ; XREF OUT: 0xFFF5E37D:loc_FFF5E37D
  FFF5E37A  38A700            bra.w   loc_FFF5E421  ; XREF OUT: 0xFFF5E421:loc_FFF5E421
loc_FFF5E37D:
  ; XREF IN: 0xFFF5E378(Code_Near_Jump)
  FFF5E37D  AA82              mov.l   8+arg_4[sp], r2
  FFF5E37F  EF81              mov.l   r8, r1
  FFF5E381  F82401            mov.b   #1, [r2]
  FFF5E384  3938FF            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E387  711800            add     #0, r1, r8
  FFF5E38A  3B9A00            bne.w   loc_FFF5E424  ; XREF OUT: 0xFFF5E424:loc_FFF5E424
  FFF5E38D  A87D              mov.l   4[r7], r5
  FFF5E38F  5871              movu.b  [r7], r1
  FFF5E391  5854              movu.b  [r5], r4
  FFF5E393  6104              cmp     #0, r4
  FFF5E395  18                bne.s   loc_FFF5E39D  ; XREF OUT: 0xFFF5E39D:loc_FFF5E39D
  FFF5E396  057A6700          bsr.a   sub_FFF64B10  ; XREF OUT: 0xFFF64B10:sub_FFF64B10
  FFF5E39A  6602              mov.l   #0, r2
  FFF5E39C  0F                bra.s   loc_FFF5E3A3  ; XREF OUT: 0xFFF5E3A3:loc_FFF5E3A3
loc_FFF5E39D:
  ; XREF IN: 0xFFF5E395(Code_Near_Jump)
  FFF5E39D  05736700          bsr.a   sub_FFF64B10  ; XREF OUT: 0xFFF64B10:sub_FFF64B10
  FFF5E3A1  6612              mov.l   #1, r2
loc_FFF5E3A3:
  ; XREF IN: 0xFFF5E39C(Code_Near_Jump)
  FFF5E3A3  05886E00          bsr.a   sub_FFF6522B  ; XREF OUT: 0xFFF6522B:sub_FFF6522B
  FFF5E3A7  5871              movu.b  [r7], r1
  FFF5E3A9  05756700          bsr.a   sub_FFF64B1E  ; XREF OUT: 0xFFF64B1E:sub_FFF64B1E
  FFF5E3AD  A975              mov.l   10h[r7], r5
  FFF5E3AF  AA83              mov.l   8+arg_4[sp], r3
  FFF5E3B1  F85600            mov.l   #0, [r5]
  FFF5E3B4  A9F5              mov.l   18h[r7], r5
  FFF5E3B6  EF16              mov.l   r1, r6
  FFF5E3B8  E13504            mov.l   10h[r3], [r5]
  FFF5E3BB  A8FD              mov.l   0Ch[r7], r5
  FFF5E3BD  F85401            mov.b   #1, [r5]
  FFF5E3C0  5871              movu.b  [r7], r1
  FFF5E3C2  05EB6600          bsr.a   sub_FFF64AAD  ; XREF OUT: 0xFFF64AAD:sub_FFF64AAD
  FFF5E3C6  A87D              mov.l   4[r7], r5
  FFF5E3C8  5854              movu.b  [r5], r4
  FFF5E3CA  6104              cmp     #0, r4
  FFF5E3CC  17                beq.s   loc_FFF5E3D3  ; XREF OUT: 0xFFF5E3D3:loc_FFF5E3D3
  FFF5E3CD  EC65              mov.l   [r6], r5
  FFF5E3CF  6215              add     #1, r5
  FFF5E3D1  E365              mov.l   r5, [r6]
loc_FFF5E3D3:
  ; XREF IN: 0xFFF5E3CC(Code_Near_Jump)
  FFF5E3D3  AB79              mov.l   34h[r7], r1
  FFF5E3D5  EFA2              mov.l   r10, r2
  FFF5E3D7  EFB3              mov.l   r11, r3
  FFF5E3D9  7F87              smovu
  FFF5E3DB  3E0100            mov.l   #0, 8+var_4[sp]
  FFF5E3DE  AA0A              mov.l   8+arg_0[sp], r2
  FFF5E3E0  710104            add     #8+var_4, sp, r1
  FFF5E3E3  6222              add     #2, r2
  FFF5E3E5  6663              mov.l   #6, r3
  FFF5E3E7  05D3CAFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF5E3EB  A87D              mov.l   4[r7], r5
  FFF5E3ED  A80C              mov.l   8+var_4[sp], r4
  FFF5E3EF  4854              add     [r5], r4
  FFF5E3F1  A00C              mov.l   r4, 8+var_4[sp]
  FFF5E3F3  A9F4              mov.l   18h[r7], r4
  FFF5E3F5  E040              mov.l   [r4], 8+var_8[sp]
  FFF5E3F7  6040              sub     #4, sp
  FFF5E3F9  A97D              mov.l   14h[r7], r5
  FFF5E3FB  A80B              mov.l   0Ch+var_8[sp], r3
  FFF5E3FD  A884              mov.l   0Ch+var_4[sp], r4
  FFF5E3FF  EC52              mov.l   [r5], r2
  FFF5E401  ABF1              mov.l   38h[r7], r1
  FFF5E403  F809F401          mov.w   #1F4h, 0Ch+var_C[sp]
  FFF5E407  05404D00          bsr.a   sub_FFF63147  ; XREF OUT: 0xFFF63147:sub_FFF63147
  FFF5E40B  6240              add     #4, sp
  FFF5E40D  A97C              mov.l   14h[r7], r4
  FFF5E40F  EF12              mov.l   r1, r2
  FFF5E411  EC45              mov.l   [r4], r5
  FFF5E413  6215              add     #1, r5
  FFF5E415  E345              mov.l   r5, [r4]
  FFF5E417  A97D              mov.l   14h[r7], r5
  FFF5E419  5873              movu.b  [r7], r3
  FFF5E41B  EC51              mov.l   [r5], r1
  FFF5E41D  39DA06            bsr.w   sub_FFF5EAF7  ; XREF OUT: 0xFFF5EAF7:sub_FFF5EAF7
  FFF5E420  0C                bra.s   loc_FFF5E424  ; XREF OUT: 0xFFF5E424:loc_FFF5E424
loc_FFF5E421:
  ; XREF IN: 0xFFF5E37A(Code_Near_Jump)
  FFF5E421  FB86F4            mov.l   #-0Ch, r8
loc_FFF5E424:
  ; XREF IN: 0xFFF5E33B(Code_Near_Jump), 0xFFF5E38A(Code_Near_Jump), 0xFFF5E420(Code_Near_Jump)
  FFF5E424  EF81              mov.l   r8, r1
  FFF5E426  3F6B08            rtsd    #20h, r6-r11
