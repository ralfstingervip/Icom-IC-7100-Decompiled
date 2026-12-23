; ============================================================================
; Function: sub_FFF761A6
; Address:  0xFFF761A6 - 0xFFF762B6 (size=272 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7642F (sub_FFF763C8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF75E4E (sub_FFF75E4E) [Code_Near_Call]
;   -> 0xFFF76129 (sub_FFF76129) [Code_Near_Call]
; ============================================================================

sub_FFF761A6:
  ; XREF IN: 0xFFF7642F(Code_Near_Call)
  FFF761A6  6E6B              pushm   r6-r11
  FFF761A8  6040              sub     #4, sp
  FFF761AA  EF47              mov.l   r4, r7
  FFF761AC  EF38              mov.l   r3, r8
  FFF761AE  EF04              mov.l   sp, r4
  FFF761B0  6613              mov.l   #1, r3
  FFF761B2  EF2A              mov.l   r2, r10
  FFF761B4  EF1B              mov.l   r1, r11
  FFF761B6  3998FC            bsr.w   sub_FFF75E4E  ; XREF OUT: 0xFFF75E4E:sub_FFF75E4E
  FFF761B9  6101              cmp     #0, r1
  FFF761BB  2805              bge.b   loc_FFF761C0  ; XREF OUT: 0xFFF761C0:loc_FFF761C0
  FFF761BD  38F600            bra.w   loc_FFF762B3  ; XREF OUT: 0xFFF762B3:loc_FFF762B3
loc_FFF761C0:
  ; XREF IN: 0xFFF761BB(Code_Near_Jump)
  FFF761C0  EC05              mov.l   4+var_4[sp], r5
  FFF761C2  715401            add     #1, r5, r4
  FFF761C5  E304              mov.l   r4, 4+var_4[sp]
  FFF761C7  C17510            mov.b   10h[r7], [r5]
  FFF761CA  EC03              mov.l   4+var_4[sp], r3
  FFF761CC  5885              movu.b  [r8], r5
  FFF761CE  713401            add     #1, r3, r4
  FFF761D1  6115              cmp     #1, r5
  FFF761D3  2010              beq.b   loc_FFF761E3  ; XREF OUT: 0xFFF761E3:loc_FFF761E3
  FFF761D5  6125              cmp     #2, r5
  FFF761D7  211E              bne.b   loc_FFF761F5  ; XREF OUT: 0xFFF761F5:loc_FFF761F5
  FFF761D9  E304              mov.l   r4, 4+var_4[sp]
  FFF761DB  F834FF            mov.b   #-1, [r3]
  FFF761DE  EC03              mov.l   4+var_4[sp], r3
  FFF761E0  713401            add     #1, r3, r4
loc_FFF761E3:
  ; XREF IN: 0xFFF761D3(Code_Near_Jump)
  FFF761E3  E304              mov.l   r4, 4+var_4[sp]
  FFF761E5  F834FF            mov.b   #-1, [r3]
  FFF761E8  EC05              mov.l   4+var_4[sp], r5
  FFF761EA  715401            add     #1, r5, r4
  FFF761ED  E304              mov.l   r4, 4+var_4[sp]
  FFF761EF  F854FF            mov.b   #-1, [r5]
  FFF761F2  38BF00            bra.w   loc_FFF762B1  ; XREF OUT: 0xFFF762B1:loc_FFF762B1
loc_FFF761F5:
  ; XREF IN: 0xFFF761D7(Code_Near_Jump)
  FFF761F5  754FFF            mov.l   #-1, r15
  FFF761F8  E304              mov.l   r4, 4+var_4[sp]
  FFF761FA  C33F              mov.b   r15, [r3]
  FFF761FC  EC05              mov.l   4+var_4[sp], r5
  FFF761FE  EF81              mov.l   r8, r1
  FFF76200  715401            add     #1, r5, r4
  FFF76203  E304              mov.l   r4, 4+var_4[sp]
  FFF76205  C35F              mov.b   r15, [r5]
  FFF76207  EC05              mov.l   4+var_4[sp], r5
  FFF76209  715401            add     #1, r5, r4
  FFF7620C  E304              mov.l   r4, 4+var_4[sp]
  FFF7620E  C35F              mov.b   r15, [r5]
  FFF76210  EC05              mov.l   4+var_4[sp], r5
  FFF76212  715401            add     #1, r5, r4
  FFF76215  E304              mov.l   r4, 4+var_4[sp]
  FFF76217  C35F              mov.b   r15, [r5]
  FFF76219  EC05              mov.l   4+var_4[sp], r5
  FFF7621B  715401            add     #1, r5, r4
  FFF7621E  E304              mov.l   r4, 4+var_4[sp]
  FFF76220  C35F              mov.b   r15, [r5]
  FFF76222  EC05              mov.l   4+var_4[sp], r5
  FFF76224  715401            add     #1, r5, r4
  FFF76227  E304              mov.l   r4, 4+var_4[sp]
  FFF76229  C35F              mov.b   r15, [r5]
  FFF7622B  EC05              mov.l   4+var_4[sp], r5
  FFF7622D  715401            add     #1, r5, r4
  FFF76230  E304              mov.l   r4, 4+var_4[sp]
  FFF76232  F8540F            mov.b   #0Fh, [r5]
  FFF76235  A8FE              mov.l   0Ch[r7], r6
  FFF76237  6617              mov.l   #1, r7
  FFF76239  EF62              mov.l   r6, r2
  FFF7623B  39EEFE            bsr.w   sub_FFF76129  ; XREF OUT: 0xFFF76129:sub_FFF76129
  FFF7623E  FD6267            shll    r6, r7
  FFF76241  FD748704          div     #4, r7
  FFF76245  6626              mov.l   #2, r6
  FFF76247  EF18              mov.l   r1, r8
  FFF76249  EF79              mov.l   r7, r9
loc_FFF7624B:
  ; XREF IN: 0xFFF76272(Code_Near_Jump), 0xFFF76287(Code_Near_Jump)
  FFF7624B  6018              sub     #1, r8
  FFF7624D  203C              beq.b   loc_FFF76289  ; XREF OUT: 0xFFF76289:loc_FFF76289
  FFF7624F  EC04              mov.l   4+var_4[sp], r4
  FFF76251  6216              add     #1, r6
  FFF76253  C346              mov.b   r6, [r4]
  FFF76255  EC04              mov.l   4+var_4[sp], r4
  FFF76257  FD8865            shlr    #8, r6, r5
  FFF7625A  804D              mov.b   r5, 1[r4]
  FFF7625C  EC04              mov.l   4+var_4[sp], r4
  FFF7625E  FD9065            shlr    #10h, r6, r5
  FFF76261  80C5              mov.b   r5, 2[r4]
  FFF76263  EC04              mov.l   4+var_4[sp], r4
  FFF76265  FD9865            shlr    #18h, r6, r5
  FFF76268  80CD              mov.b   r5, 3[r4]
  FFF7626A  EC04              mov.l   4+var_4[sp], r4
  FFF7626C  6244              add     #4, r4
  FFF7626E  E304              mov.l   r4, 4+var_4[sp]
  FFF76270  4776              cmp     r7, r6
  FFF76272  23D9              bltu.b  loc_FFF7624B  ; XREF OUT: 0xFFF7624B:loc_FFF7624B
  FFF76274  621A              add     #1, r10
  FFF76276  6613              mov.l   #1, r3
  FFF76278  EFB1              mov.l   r11, r1
  FFF7627A  EFA2              mov.l   r10, r2
  FFF7627C  EF04              mov.l   sp, r4
  FFF7627E  39D0FB            bsr.w   sub_FFF75E4E  ; XREF OUT: 0xFFF75E4E:sub_FFF75E4E
  FFF76281  6101              cmp     #0, r1
  FFF76283  2930              blt.b   loc_FFF762B3  ; XREF OUT: 0xFFF762B3:loc_FFF762B3
  FFF76285  4B97              add     r9, r7
  FFF76287  2EC4              bra.b   loc_FFF7624B  ; XREF OUT: 0xFFF7624B:loc_FFF7624B
loc_FFF76289:
  ; XREF IN: 0xFFF7624D(Code_Near_Jump)
  FFF76289  EC05              mov.l   4+var_4[sp], r5
  FFF7628B  754FFF            mov.l   #-1, r15
  FFF7628E  715401            add     #1, r5, r4
  FFF76291  E304              mov.l   r4, 4+var_4[sp]
  FFF76293  C35F              mov.b   r15, [r5]
  FFF76295  EC05              mov.l   4+var_4[sp], r5
  FFF76297  715401            add     #1, r5, r4
  FFF7629A  E304              mov.l   r4, 4+var_4[sp]
  FFF7629C  C35F              mov.b   r15, [r5]
  FFF7629E  EC05              mov.l   4+var_4[sp], r5
  FFF762A0  715401            add     #1, r5, r4
  FFF762A3  E304              mov.l   r4, 4+var_4[sp]
  FFF762A5  C35F              mov.b   r15, [r5]
  FFF762A7  EC05              mov.l   4+var_4[sp], r5
  FFF762A9  715401            add     #1, r5, r4
  FFF762AC  E304              mov.l   r4, 4+var_4[sp]
  FFF762AE  F8540F            mov.b   #0Fh, [r5]
loc_FFF762B1:
  ; XREF IN: 0xFFF761F2(Code_Near_Jump)
  FFF762B1  6601              mov.l   #0, r1
loc_FFF762B3:
  ; XREF IN: 0xFFF761BD(Code_Near_Jump), 0xFFF76283(Code_Near_Jump)
  FFF762B3  3F6B07            rtsd    #1Ch, r6-r11
