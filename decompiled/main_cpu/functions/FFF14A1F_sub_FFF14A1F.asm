; ============================================================================
; Function: sub_FFF14A1F
; Address:  0xFFF14A1F - 0xFFF14ACF (size=176 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26916 (sub_FFF268D9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF14B34 (sub_FFF14B34) [Code_Near_Call]
;   -> 0xFFF16649 (sub_FFF16649) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF14A1F:
  ; XREF IN: 0xFFF26916(Code_Near_Call)
  FFF14A1F  6E69              pushm   r6-r9
  FFF14A21  6040              sub     #4, sp
  FFF14A23  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF14A29  F457              btst    #7, [r5].b
  FFF14A2B  FCDB52            scgeu.l r5
  FFF14A2E  FB321CA80000      mov.l   #byte_A81C, r3  ; XREF OUT: 0x0000A81C:byte_A81C
  FFF14A34  4435              cmp     [r3], r5
  FFF14A36  2116              bne.b   loc_FFF14A4C  ; XREF OUT: 0xFFF14A4C:loc_FFF14A4C
  FFF14A38  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF14A3E  5945AE            movu.b  0AEh[r4], r5
  FFF14A41  FB923FB40000      mov.l   #byte_B43F, r9  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF14A47  6215              add     #1, r5
  FFF14A49  C395              mov.b   r5, [r9]
  FFF14A4B  0A                bra.s   loc_FFF14A55  ; XREF OUT: 0xFFF14A55:loc_FFF14A55
loc_FFF14A4C:
  ; XREF IN: 0xFFF14A36(Code_Near_Jump)
  FFF14A4C  FB923FB40000      mov.l   #byte_B43F, r9  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF14A52  F89400            mov.b   #0, [r9]
loc_FFF14A55:
  ; XREF IN: 0xFFF14A4B(Code_Near_Jump)
  FFF14A55  6648              mov.l   #4, r8
  FFF14A57  FB72FA050000      mov.l   #byte_5FA, r7  ; XREF OUT: 0x000005FA:byte_5FA
  FFF14A5D  FB6240B40000      mov.l   #byte_B440, r6  ; XREF OUT: 0x0000B440:byte_B440
loc_FFF14A63:
  ; XREF IN: 0xFFF14A6F(Code_Near_Jump)
  FFF14A63  FD3872            movu.b  [r7+], r2
  FFF14A66  EF61              mov.l   r6, r1
  FFF14A68  39CC00            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF14A6B  6216              add     #1, r6
  FFF14A6D  6018              sub     #1, r8
  FFF14A6F  21F4              bne.b   loc_FFF14A63  ; XREF OUT: 0xFFF14A63:loc_FFF14A63
  FFF14A71  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF14A77  5945AF            movu.b  0AFh[r4], r5
  FFF14A7A  6105              cmp     #0, r5
  FFF14A7C  2040              beq.b   loc_FFF14ABC  ; XREF OUT: 0xFFF14ABC:loc_FFF14ABC
  FFF14A7E  FB42FA050000      mov.l   #byte_5FA, r4  ; XREF OUT: 0x000005FA:byte_5FA
  FFF14A84  5845              movu.b  [r4], r5
  FFF14A86  EF01              mov.l   sp, r1
  FFF14A88  63A5              mul     #0Ah, r5
  FFF14A8A  494501            add     1[r4], r5
  FFF14A8D  C305              mov.b   r5, 4+var_4[sp]
  FFF14A8F  B0C5              movu.b  2[r4], r5
  FFF14A91  63A5              mul     #0Ah, r5
  FFF14A93  494503            add     3[r4], r5
  FFF14A96  800D              mov.b   r5, 4+var_3[sp]
  FFF14A98  39B11B            bsr.w   sub_FFF16649  ; XREF OUT: 0xFFF16649:sub_FFF16649
  FFF14A9B  F9940501          mov.b   #1, 5[r9]
  FFF14A9F  FB3245B40000      mov.l   #byte_B445, r3  ; XREF OUT: 0x0000B445:byte_B445
  FFF14AA5  FB42EEDDF9FF      mov.l   #asc_FFF9DDEE, r4; "("  ; XREF OUT: 0xFFF9DDEE:asc_FFF9DDEE
  FFF14AAB  C043              mov.b   [r4], [r3]
  FFF14AAD  713401            add     #1, r3, r4
  FFF14AB0  D004              mov.w   4+var_4[sp], [r4]
  FFF14AB2  FB42F0DDF9FF      mov.l   #asc_FFF9DDF0, r4; ")"  ; XREF OUT: 0xFFF9DDF0:asc_FFF9DDF0
  FFF14AB8  C44303            mov.b   [r4], 3[r3]
  FFF14ABB  0D                bra.s   loc_FFF14AC0  ; XREF OUT: 0xFFF14AC0:loc_FFF14AC0
loc_FFF14ABC:
  ; XREF IN: 0xFFF14A7C(Code_Near_Jump)
  FFF14ABC  F9940500          mov.b   #0, 5[r9]
loc_FFF14AC0:
  ; XREF IN: 0xFFF14ABB(Code_Near_Jump)
  FFF14AC0  FB2249B40000      mov.l   #byte_B449, r2  ; XREF OUT: 0x0000B449:byte_B449
  FFF14AC6  6621              mov.l   #2, r1
  FFF14AC8  05570501          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF14ACC  3F6905            rtsd    #14h, r6-r9
