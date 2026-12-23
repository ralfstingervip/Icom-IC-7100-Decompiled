; ============================================================================
; Function: sub_FFF763C8
; Address:  0xFFF763C8 - 0xFFF7644F (size=135 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7678E (sub_FFF76584) [Code_Near_Call]
;   <- 0xFFF767AB (sub_FFF76584) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF75DEC (sub_FFF75DEC) [Code_Near_Call]
;   -> 0xFFF75FF7 (sub_FFF75FF7) [Code_Near_Call]
;   -> 0xFFF75E4E (sub_FFF75E4E) [Code_Near_Call]
;   -> 0xFFF7614D (sub_FFF7614D) [Code_Near_Call]
;   -> 0xFFF761A6 (sub_FFF761A6) [Code_Near_Call]
;   -> 0xFFF762B6 (sub_FFF762B6) [Code_Near_Call]
; ============================================================================

sub_FFF763C8:
  ; XREF IN: 0xFFF7678E(Code_Near_Call), 0xFFF767AB(Code_Near_Call)
  FFF763C8  6E69              pushm   r6-r9
  FFF763CA  7100DC            add     #-24h, sp, sp
  FFF763CD  7EA0              push.l  sp
  FFF763CF  ED0810            mov.l   28h+arg_4[sp], r8
  FFF763D2  7EA8              push.l  r8
  FFF763D4  3918FA            bsr.w   sub_FFF75DEC  ; XREF OUT: 0xFFF75DEC:sub_FFF75DEC
  FFF763D7  6280              add     #8, sp
  FFF763D9  6101              cmp     #0, r1
  FFF763DB  2971              blt.b   loc_FFF7644C  ; XREF OUT: 0xFFF7644C:loc_FFF7644C
  FFF763DD  ED090E            mov.l   24h+arg_0[sp], r9
  FFF763E0  A889              mov.l   24h+var_18[sp], r1
  FFF763E2  EF83              mov.l   r8, r3
  FFF763E4  EF92              mov.l   r9, r2
  FFF763E6  3911FC            bsr.w   sub_FFF75FF7  ; XREF OUT: 0xFFF75FF7:sub_FFF75FF7
  FFF763E9  5895              movu.b  [r9], r5
  FFF763EB  6135              cmp     #3, r5
  FFF763ED  2135              bne.b   loc_FFF76422  ; XREF OUT: 0xFFF76422:loc_FFF76422
  FFF763EF  6613              mov.l   #1, r3
  FFF763F1  710420            add     #24h+var_4, sp, r4
  FFF763F4  EF01              mov.l   sp, r1
  FFF763F6  EF32              mov.l   r3, r2
  FFF763F8  3956FA            bsr.w   sub_FFF75E4E  ; XREF OUT: 0xFFF75E4E:sub_FFF75E4E
  FFF763FB  6101              cmp     #0, r1
  FFF763FD  294F              blt.b   loc_FFF7644C  ; XREF OUT: 0xFFF7644C:loc_FFF7644C
  FFF763FF  ED8303            mov.l   0Ch[r8], r3
  FFF76402  AA01              mov.l   24h+var_4[sp], r1
  FFF76404  EF92              mov.l   r9, r2
  FFF76406  3947FD            bsr.w   sub_FFF7614D  ; XREF OUT: 0xFFF7614D:sub_FFF7614D
  FFF76409  710420            add     #24h+var_4, sp, r4
  FFF7640C  EF01              mov.l   sp, r1
  FFF7640E  6613              mov.l   #1, r3
  FFF76410  6662              mov.l   #6, r2
  FFF76412  393CFA            bsr.w   sub_FFF75E4E  ; XREF OUT: 0xFFF75E4E:sub_FFF75E4E
  FFF76415  6101              cmp     #0, r1
  FFF76417  2935              blt.b   loc_FFF7644C  ; XREF OUT: 0xFFF7644C:loc_FFF7644C
  FFF76419  AA01              mov.l   24h+var_4[sp], r1
  FFF7641B  EF83              mov.l   r8, r3
  FFF7641D  EF92              mov.l   r9, r2
  FFF7641F  39D8FB            bsr.w   sub_FFF75FF7  ; XREF OUT: 0xFFF75FF7:sub_FFF75FF7
loc_FFF76422:
  ; XREF IN: 0xFFF763ED(Code_Near_Jump)
  FFF76422  ED9605            mov.l   14h[r9], r6
  FFF76425  6627              mov.l   #2, r7
loc_FFF76427:
  ; XREF IN: 0xFFF7643C(Code_Near_Jump)
  FFF76427  EF84              mov.l   r8, r4
  FFF76429  EF93              mov.l   r9, r3
  FFF7642B  EF62              mov.l   r6, r2
  FFF7642D  EF01              mov.l   sp, r1
  FFF7642F  3977FD            bsr.w   sub_FFF761A6  ; XREF OUT: 0xFFF761A6:sub_FFF761A6
  FFF76432  6101              cmp     #0, r1
  FFF76434  2918              blt.b   loc_FFF7644C  ; XREF OUT: 0xFFF7644C:loc_FFF7644C
  FFF76436  06899609          add     24h[r9].l, r6
  FFF7643A  6017              sub     #1, r7
  FFF7643C  21EB              bne.b   loc_FFF76427  ; XREF OUT: 0xFFF76427:loc_FFF76427
  FFF7643E  EF01              mov.l   sp, r1
  FFF76440  EF84              mov.l   r8, r4
  FFF76442  EF93              mov.l   r9, r3
  FFF76444  EF62              mov.l   r6, r2
  FFF76446  3970FE            bsr.w   sub_FFF762B6  ; XREF OUT: 0xFFF762B6:sub_FFF762B6
  FFF76449  3F690D            rtsd    #34h, r6-r9 ; '4'
loc_FFF7644C:
  ; XREF IN: 0xFFF763DB(Code_Near_Jump), 0xFFF763FD(Code_Near_Jump), 0xFFF76417(Code_Near_Jump), 0xFFF76434(Code_Near_Jump)
  FFF7644C  3F690D            rtsd    #34h, r6-r9
