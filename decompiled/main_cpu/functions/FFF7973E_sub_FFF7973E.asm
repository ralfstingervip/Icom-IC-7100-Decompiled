; ============================================================================
; Function: sub_FFF7973E
; Address:  0xFFF7973E - 0xFFF797BA (size=124 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF79819 (sub_FFF797BA) [Code_Near_Call]
;   <- 0xFFF798DD (sub_FFF79885) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A572 (sub_FFF7A572) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
; ============================================================================

sub_FFF7973E:
  ; XREF IN: 0xFFF79819(Code_Near_Call), 0xFFF798DD(Code_Near_Call)
  FFF7973E  6E68              pushm   r6-r8
  FFF79740  60C0              sub     #0Ch, sp
  FFF79742  EF47              mov.l   r4, r7
  FFF79744  EF18              mov.l   r1, r8
  FFF79746  E302              mov.l   r2, 0Ch+var_C[sp]
  FFF79748  A00B              mov.l   r3, 0Ch+var_8[sp]
  FFF7974A  6102              cmp     #0, r2
  FFF7974C  2969              blt.b   loc_FFF797B5  ; XREF OUT: 0xFFF797B5:loc_FFF797B5
  FFF7974E  6107              cmp     #0, r7
  FFF79750  204C              beq.b   loc_FFF7979C  ; XREF OUT: 0xFFF7979C:loc_FFF7979C
  FFF79752  A98D              mov.l   0Ch+arg_0[sp], r5
  FFF79754  6105              cmp     #0, r5
  FFF79756  2046              beq.b   loc_FFF7979C  ; XREF OUT: 0xFFF7979C:loc_FFF7979C
  FFF79758  710108            add     #0Ch+var_4, sp, r1
  FFF7975B  6643              mov.l   #4, r3
  FFF7975D  EF52              mov.l   r5, r2
  FFF7975F  05130E00          bsr.a   sub_FFF7A572  ; XREF OUT: 0xFFF7A572:sub_FFF7A572
  FFF79763  6141              cmp     #4, r1
  FFF79765  2149              bne.b   loc_FFF797AE  ; XREF OUT: 0xFFF797AE:loc_FFF797AE
  FFF79767  EC02              mov.l   0Ch+var_C[sp], r2
  FFF79769  755210            cmp     #10h, r2
  FFF7976C  280C              bge.b   loc_FFF79778  ; XREF OUT: 0xFFF79778:loc_FFF79778
  FFF7976E  06850202          cmp     0Ch+var_4[sp].l, r2
  FFF79772  2806              bge.b   loc_FFF79778  ; XREF OUT: 0xFFF79778:loc_FFF79778
  FFF79774  712601            add     #1, r2, r6
  FFF79777  0B                bra.s   loc_FFF7977A  ; XREF OUT: 0xFFF7977A:loc_FFF7977A
loc_FFF79778:
  ; XREF IN: 0xFFF7976C(Code_Near_Jump), 0xFFF79772(Code_Near_Jump)
  FFF79778  EF26              mov.l   r2, r6
loc_FFF7977A:
  ; XREF IN: 0xFFF79777(Code_Near_Jump)
  FFF7977A  06850602          cmp     0Ch+var_4[sp].l, r6
  FFF7977E  2A30              bgt.b   loc_FFF797AE  ; XREF OUT: 0xFFF797AE:loc_FFF797AE
  FFF79780  EF82              mov.l   r8, r2
  FFF79782  EF71              mov.l   r7, r1
  FFF79784  EF63              mov.l   r6, r3
  FFF79786  05F70D00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF7978A  4761              cmp     r6, r1
  FFF7978C  2122              bne.b   loc_FFF797AE  ; XREF OUT: 0xFFF797AE:loc_FFF797AE
  FFF7978E  A989              mov.l   0Ch+arg_0[sp], r1
  FFF79790  EF02              mov.l   sp, r2
  FFF79792  6643              mov.l   #4, r3
  FFF79794  05E90D00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF79798  6141              cmp     #4, r1
  FFF7979A  2114              bne.b   loc_FFF797AE  ; XREF OUT: 0xFFF797AE:loc_FFF797AE
loc_FFF7979C:
  ; XREF IN: 0xFFF79750(Code_Near_Jump), 0xFFF79756(Code_Near_Jump)
  FFF7979C  AA01              mov.l   0Ch+arg_4[sp], r1
  FFF7979E  6101              cmp     #0, r1
  FFF797A0  2015              beq.b   loc_FFF797B5  ; XREF OUT: 0xFFF797B5:loc_FFF797B5
  FFF797A2  710204            add     #0Ch+var_8, sp, r2
  FFF797A5  6643              mov.l   #4, r3
  FFF797A7  05D60D00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF797AB  6141              cmp     #4, r1
  FFF797AD  10                beq.s   loc_FFF797B5  ; XREF OUT: 0xFFF797B5:loc_FFF797B5
loc_FFF797AE:
  ; XREF IN: 0xFFF79765(Code_Near_Jump), 0xFFF7977E(Code_Near_Jump), 0xFFF7978C(Code_Near_Jump), 0xFFF7979A(Code_Near_Jump)
  FFF797AE  FB1AEAB9          mov.l   #-4616h, r1
  FFF797B2  3F6806            rtsd    #18h, r6-r8
loc_FFF797B5:
  ; XREF IN: 0xFFF7974C(Code_Near_Jump), 0xFFF797A0(Code_Near_Jump), 0xFFF797AD(Code_Near_Jump)
  FFF797B5  EC01              mov.l   0Ch+var_C[sp], r1
  FFF797B7  3F6806            rtsd    #18h, r6-r8
