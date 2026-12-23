; ============================================================================
; Function: sub_FFF799CF
; Address:  0xFFF799CF - 0xFFF79A57 (size=136 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF798F3 (sub_FFF798F3) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
; ============================================================================

sub_FFF799CF:
  FFF799CF  6E6B              pushm   r6-r11
  FFF799D1  6040              sub     #4, sp
  FFF799D3  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF799D9  6607              mov.l   #0, r7
  FFF799DB  EF48              mov.l   r4, r8
  FFF799DD  EF3A              mov.l   r3, r10
  FFF799DF  EF2B              mov.l   r2, r11
  FFF799E1  EF16              mov.l   r1, r6
  FFF799E3  EC59              mov.l   [r5], r9
  FFF799E5  E307              mov.l   r7, 4+var_4[sp]
  FFF799E7  FD74C130          tst     #30h, r1 ; '0'
  FFF799EB  2065              beq.b   loc_FFF79A50  ; XREF OUT: 0xFFF79A50:loc_FFF79A50
  FFF799ED  7C16              btst    #1, r6
  FFF799EF  13                beq.s   loc_FFF799F2  ; XREF OUT: 0xFFF799F2:loc_FFF799F2
  FFF799F0  7806              bset    #0, r6
loc_FFF799F2:
  ; XREF IN: 0xFFF799EF(Code_Near_Jump)
  FFF799F2  EC91              mov.l   [r9], r1
  FFF799F4  05410B00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF799F8  7C46              btst    #4, r6
  FFF799FA  2022              beq.b   loc_FFF79A1C  ; XREF OUT: 0xFFF79A1C:loc_FFF79A1C
  FFF799FC  7EA0              push.l  sp
  FFF799FE  AA0D              mov.l   8+arg_0[sp], r5
  FFF79A00  7EA5              push.l  r5
  FFF79A02  7EA8              push.l  r8
  FFF79A04  719124            add     #24h, r9, r1 ; '$'
  FFF79A07  EF62              mov.l   r6, r2
  FFF79A09  EFB3              mov.l   r11, r3
  FFF79A0B  EFA4              mov.l   r10, r4
  FFF79A0D  39E6FE            bsr.w   sub_FFF798F3  ; XREF OUT: 0xFFF798F3:sub_FFF798F3
  FFF79A10  62C0              add     #0Ch, sp
  FFF79A12  AA05              mov.l   4+arg_0[sp], r5
  FFF79A14  4B18              add     r1, r8
  FFF79A16  4315              sub     r1, r5
  FFF79A18  A205              mov.l   r5, 4+arg_0[sp]
  FFF79A1A  EF17              mov.l   r1, r7
loc_FFF79A1C:
  ; XREF IN: 0xFFF799FA(Code_Near_Jump)
  FFF79A1C  7C56              btst    #5, r6
  FFF79A1E  201A              beq.b   loc_FFF79A38  ; XREF OUT: 0xFFF79A38:loc_FFF79A38
  FFF79A20  7EA0              push.l  sp
  FFF79A22  AA0D              mov.l   8+arg_0[sp], r5
  FFF79A24  7EA5              push.l  r5
  FFF79A26  7EA8              push.l  r8
  FFF79A28  71911C            add     #1Ch, r9, r1
  FFF79A2B  EF62              mov.l   r6, r2
  FFF79A2D  EFB3              mov.l   r11, r3
  FFF79A2F  EFA4              mov.l   r10, r4
  FFF79A31  39C2FE            bsr.w   sub_FFF798F3  ; XREF OUT: 0xFFF798F3:sub_FFF798F3
  FFF79A34  62C0              add     #0Ch, sp
  FFF79A36  4B17              add     r1, r7
loc_FFF79A38:
  ; XREF IN: 0xFFF79A1E(Code_Near_Jump)
  FFF79A38  EC91              mov.l   [r9], r1
  FFF79A3A  05110B00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF79A3E  AA09              mov.l   4+arg_4[sp], r1
  FFF79A40  EF02              mov.l   sp, r2
  FFF79A42  6643              mov.l   #4, r3
  FFF79A44  05390B00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF79A48  6141              cmp     #4, r1
  FFF79A4A  1E                bne.s   loc_FFF79A50  ; XREF OUT: 0xFFF79A50:loc_FFF79A50
  FFF79A4B  EF71              mov.l   r7, r1
  FFF79A4D  3F6B07            rtsd    #1Ch, r6-r11
loc_FFF79A50:
  ; XREF IN: 0xFFF799EB(Code_Near_Jump), 0xFFF79A4A(Code_Near_Jump)
  FFF79A50  FB1AEAB9          mov.l   #-4616h, r1
  FFF79A54  3F6B07            rtsd    #1Ch, r6-r11
