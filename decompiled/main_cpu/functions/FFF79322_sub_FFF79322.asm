; ============================================================================
; Function: sub_FFF79322
; Address:  0xFFF79322 - 0xFFF7945D (size=315 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF5FCAF (sub_FFF5FC53) [Code_Near_Call]
;   <- 0xFFF5FE92 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF608D3 (sub_FFF60775) [Code_Near_Call]
;   <- 0xFFF60A80 (sub_FFF60775) [Code_Near_Call]
;   <- 0xFFF60D47 (sub_FFF60D43) [Code_Near_Call]
;   <- 0xFFF7A0D5 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A76D (sub_FFF7A755) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF76D76 (sub_FFF76D76) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF77D9A (sub_FFF77D9A) [Code_Near_Call]
;   -> 0xFFF7A572 (sub_FFF7A572) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF79322:
  ; XREF IN: 0xFFF5FCAF(Code_Near_Call), 0xFFF5FE92(Code_Near_Call), 0xFFF608D3(Code_Near_Call), 0xFFF60A80(Code_Near_Call), 0xFFF60D47(Code_Near_Call), 0xFFF7A0D5(Code_Near_Call), 0xFFF7A76D(Code_Near_Call)
  FFF79322  6E6B              pushm   r6-r11
  FFF79324  710088            add     #-78h, sp, sp
  FFF79327  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7932D  EC4A              mov.l   [r4], r10
  FFF7932F  6609              mov.l   #0, r9
  FFF79331  E309              mov.l   r9, 78h+var_78[sp]
  FFF79333  E70901            mov.l   r9, 78h+var_74[sp]
  FFF79336  EF16              mov.l   r1, r6
  FFF79338  ECA1              mov.l   [r10], r1
  FFF7933A  EF2B              mov.l   r2, r11
  FFF7933C  05F91100          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF79340  7506FF            cmp     #-1, r6
  FFF79343  213F              bne.b   loc_FFF79382  ; XREF OUT: 0xFFF79382:loc_FFF79382
  FFF79345  EF01              mov.l   sp, r1
  FFF79347  392FDA            bsr.w   sub_FFF76D76  ; XREF OUT: 0xFFF76D76:sub_FFF76D76
  FFF7934A  711600            add     #0, r1, r6
  FFF7934D  3BEF00            bne.w   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF79350  EC04              mov.l   78h+var_78[sp], r4
  FFF79352  A945              mov.l   10h[r4], r5
  FFF79354  7505FF            cmp     #-1, r5
  FFF79357  3AE100            beq.w   loc_FFF79438  ; XREF OUT: 0xFFF79438:loc_FFF79438
  FFF7935A  6105              cmp     #0, r5
  FFF7935C  2122              bne.b   loc_FFF7937E  ; XREF OUT: 0xFFF7937E:loc_FFF7937E
  FFF7935E  EDA104            mov.l   10h[r10], r1
  FFF79361  6101              cmp     #0, r1
  FFF79363  3AD500            beq.w   loc_FFF79438  ; XREF OUT: 0xFFF79438:loc_FFF79438
  FFF79366  A915              mov.l   10h[r1], r5
  FFF79368  710204            add     #78h+var_74, sp, r2
  FFF7936B  EC54              mov.l   [r5], r4
  FFF7936D  EF19              mov.l   r1, r9
  FFF7936F  7F14              jsr     r4
  FFF79371  711600            add     #0, r1, r6
  FFF79374  3BC800            bne.w   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF79377  A809              mov.l   78h+var_74[sp], r1
  FFF79379  39A2E0            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF7937C  2E1C              bra.b   loc_FFF79398  ; XREF OUT: 0xFFF79398:loc_FFF79398
loc_FFF7937E:
  ; XREF IN: 0xFFF7935C(Code_Near_Jump)
  FFF7937E  A00D              mov.l   r5, 78h+var_74[sp]
  FFF79380  2E18              bra.b   loc_FFF79398  ; XREF OUT: 0xFFF79398:loc_FFF79398
loc_FFF79382:
  ; XREF IN: 0xFFF79343(Code_Near_Jump)
  FFF79382  710308            add     #78h+var_70, sp, r3
  FFF79385  6642              mov.l   #4, r2
  FFF79387  EF61              mov.l   r6, r1
  FFF79389  3911EA            bsr.w   sub_FFF77D9A  ; XREF OUT: 0xFFF77D9A:sub_FFF77D9A
  FFF7938C  711600            add     #0, r1, r6
  FFF7938F  3BAD00            bne.w   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF79392  A885              mov.l   78h+var_70[sp], r5
  FFF79394  E5500101          mov.l   4[r5], 78h+var_74[sp]
loc_FFF79398:
  ; XREF IN: 0xFFF7937C(Code_Near_Jump), 0xFFF79380(Code_Near_Jump)
  FFF79398  A80C              mov.l   78h+var_74[sp], r4
  FFF7939A  5845              movu.b  [r4], r5
  FFF7939C  6125              cmp     #2, r5
  FFF7939E  3B9A00            bne.w   loc_FFF79438  ; XREF OUT: 0xFFF79438:loc_FFF79438
  FFF793A1  71010C            add     #78h+var_6C, sp, r1
  FFF793A4  754334            mov.l   #34h, r3 ; '4'
  FFF793A7  EFB2              mov.l   r11, r2
  FFF793A9  05C91100          bsr.a   sub_FFF7A572  ; XREF OUT: 0xFFF7A572:sub_FFF7A572
  FFF793AD  EF16              mov.l   r1, r6
  FFF793AF  755134            cmp     #34h, r1 ; '4'
  FFF793B2  3B8A00            bne.w   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF793B5  710540            add     #78h+var_38, sp, r5
  FFF793B8  A809              mov.l   78h+var_74[sp], r1
  FFF793BA  ED0805            mov.l   78h+var_64[sp], r8
  FFF793BD  9B07              mov.w   78h+var_60[sp], r7
  FFF793BF  A10D              mov.l   r5, 78h+var_64[sp]
  FFF793C1  3D0C37            mov.w   #37h, 78h+var_60[sp] ; '7'
  FFF793C4  3923E0            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF793C7  A809              mov.l   78h+var_74[sp], r1
  FFF793C9  71020C            add     #78h+var_6C, sp, r2
  FFF793CC  AB1D              mov.l   34h[r1], r5
  FFF793CE  A954              mov.l   10h[r5], r4
  FFF793D0  AB4D              mov.l   34h[r4], r5
  FFF793D2  7F15              jsr     r5
  FFF793D4  EF16              mov.l   r1, r6
  FFF793D6  6109              cmp     #0, r9
  FFF793D8  200D              beq.b   loc_FFF793E5  ; XREF OUT: 0xFFF793E5:loc_FFF793E5
  FFF793DA  A809              mov.l   78h+var_74[sp], r1
  FFF793DC  6622              mov.l   #2, r2
  FFF793DE  394AE2            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF793E1  3E0100            mov.l   #0, 78h+var_74[sp]
  FFF793E4  0E                bra.s   loc_FFF793EA  ; XREF OUT: 0xFFF793EA:loc_FFF793EA
loc_FFF793E5:
  ; XREF IN: 0xFFF793D8(Code_Near_Jump)
  FFF793E5  A809              mov.l   78h+var_74[sp], r1
  FFF793E7  3934E0            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
loc_FFF793EA:
  ; XREF IN: 0xFFF793E4(Code_Near_Jump)
  FFF793EA  6106              cmp     #0, r6
  FFF793EC  2950              blt.b   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF793EE  6106              cmp     #0, r6
  FFF793F0  2B40              ble.b   loc_FFF79430  ; XREF OUT: 0xFFF79430:loc_FFF79430
  FFF793F2  9B05              mov.w   78h+var_60[sp], r5
  FFF793F4  4757              cmp     r5, r7
  FFF793F6  2A07              bgt.b   loc_FFF793FD  ; XREF OUT: 0xFFF793FD:loc_FFF793FD
  FFF793F8  7175FF            add     #-1, r7, r5
  FFF793FB  9305              mov.w   r5, 78h+var_60[sp]
loc_FFF793FD:
  ; XREF IN: 0xFFF793F6(Code_Near_Jump)
  FFF793FD  DF53              mov.w   r5, r3
  FFF793FF  6213              add     #1, r3
  FFF79401  710240            add     #78h+var_38, sp, r2
  FFF79404  EF81              mov.l   r8, r1
  FFF79406  05771100          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF7940A  9B04              mov.w   78h+var_60[sp], r4
  FFF7940C  EF16              mov.l   r1, r6
  FFF7940E  6214              add     #1, r4
  FFF79410  4741              cmp     r4, r1
  FFF79412  212A              bne.b   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF79414  E70805            mov.l   r8, 78h+var_64[sp]
  FFF79417  71020C            add     #78h+var_6C, sp, r2
  FFF7941A  754334            mov.l   #34h, r3 ; '4'
  FFF7941D  EFB1              mov.l   r11, r1
  FFF7941F  055E1100          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF79423  EF16              mov.l   r1, r6
  FFF79425  755134            cmp     #34h, r1 ; '4'
  FFF79428  2114              bne.b   loc_FFF7943C  ; XREF OUT: 0xFFF7943C:loc_FFF7943C
  FFF7942A  AB8E              mov.l   78h+var_3C[sp], r6
  FFF7942C  AB84              mov.l   78h+var_40[sp], r4
  FFF7942E  4346              sub     r4, r6
loc_FFF79430:
  ; XREF IN: 0xFFF793F0(Code_Near_Jump)
  FFF79430  ECA1              mov.l   [r10], r1
  FFF79432  05191100          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF79436  2E22              bra.b   loc_FFF79458  ; XREF OUT: 0xFFF79458:loc_FFF79458
loc_FFF79438:
  ; XREF IN: 0xFFF79357(Code_Near_Jump), 0xFFF79363(Code_Near_Jump), 0xFFF7939E(Code_Near_Jump)
  FFF79438  FB6AEDB9          mov.l   #-4613h, r6
loc_FFF7943C:
  ; XREF IN: 0xFFF7934D(Code_Near_Jump), 0xFFF79374(Code_Near_Jump), 0xFFF7938F(Code_Near_Jump), 0xFFF793B2(Code_Near_Jump), 0xFFF793EC(Code_Near_Jump), 0xFFF79412(Code_Near_Jump), 0xFFF79428(Code_Near_Jump)
  FFF7943C  6109              cmp     #0, r9
  FFF7943E  200C              beq.b   loc_FFF7944A  ; XREF OUT: 0xFFF7944A:loc_FFF7944A
  FFF79440  A809              mov.l   78h+var_74[sp], r1
  FFF79442  6101              cmp     #0, r1
  FFF79444  16                beq.s   loc_FFF7944A  ; XREF OUT: 0xFFF7944A:loc_FFF7944A
  FFF79445  6602              mov.l   #0, r2
  FFF79447  39E1E1            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF7944A:
  ; XREF IN: 0xFFF7943E(Code_Near_Jump), 0xFFF79444(Code_Near_Jump)
  FFF7944A  ECA1              mov.l   [r10], r1
  FFF7944C  05FF1000          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF79450  6106              cmp     #0, r6
  FFF79452  2906              blt.b   loc_FFF79458  ; XREF OUT: 0xFFF79458:loc_FFF79458
  FFF79454  FB6AEAB9          mov.l   #-4616h, r6
loc_FFF79458:
  ; XREF IN: 0xFFF79436(Code_Near_Jump), 0xFFF79452(Code_Near_Jump)
  FFF79458  EF61              mov.l   r6, r1
  FFF7945A  3F6B24            rtsd    #90h, r6-r11
