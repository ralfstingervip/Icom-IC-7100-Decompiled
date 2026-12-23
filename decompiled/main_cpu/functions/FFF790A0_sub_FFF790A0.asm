; ============================================================================
; Function: sub_FFF790A0
; Address:  0xFFF790A0 - 0xFFF79182 (size=226 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF5FDE8 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FEBC (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FEF5 (sub_FFF5FEEE) [Code_Near_Call]
;   <- 0xFFF60D94 (sub_FFF60D8D) [Code_Near_Call]
;   <- 0xFFF79A67 (sub_FFF79A5C) [Code_Near_Call]
;   <- 0xFFF79A87 (sub_FFF79A7C) [Code_Near_Call]
;   <- 0xFFF79AAA (sub_FFF79AA1) [Code_Near_Call]
;   <- 0xFFF79FE5 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A012 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A6EC (sub_FFF7A6E3) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF78326 (sub_FFF78326) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF790A0:
  ; XREF IN: 0xFFF5FDE8(Code_Near_Call), 0xFFF5FEBC(Code_Near_Call), 0xFFF5FEF5(Code_Near_Call), 0xFFF60D94(Code_Near_Call), 0xFFF79A67(Code_Near_Call), 0xFFF79A87(Code_Near_Call), 0xFFF79AAA(Code_Near_Call), 0xFFF79FE5(Code_Near_Call), ... (+2)
  FFF790A0  6E68              pushm   r6-r8
  FFF790A2  720034FF          add     #-0CCh, sp, sp
  FFF790A6  E301              mov.l   r1, 0CCh+var_CC[sp]
  FFF790A8  EF28              mov.l   r2, r8
  FFF790AA  EC02              mov.l   0CCh+var_CC[sp], r2
  FFF790AC  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF790B2  3E8100            mov.l   #0, 0CCh+var_88[sp]
  FFF790B5  710104            add     #0CCh+var_C8, sp, r1
  FFF790B8  754337            mov.l   #37h, r3 ; '7'
  FFF790BB  EC57              mov.l   [r5], r7
  FFF790BD  05CB1400          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF790C1  711600            add     #0, r1, r6
  FFF790C4  3BB900            bne.w   loc_FFF7917D  ; XREF OUT: 0xFFF7917D:loc_FFF7917D
  FFF790C7  710504            add     #0CCh+var_C8, sp, r5
  FFF790CA  E305              mov.l   r5, 0CCh+var_CC[sp]
  FFF790CC  EC71              mov.l   [r7], r1
  FFF790CE  05671400          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF790D2  6601              mov.l   #0, r1
  FFF790D4  3994EF            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF790D7  71053C            add     #0CCh+var_90, sp, r5
  FFF790DA  7EA5              push.l  r5
  FFF790DC  710444            add     #0D0h+var_8C, sp, r4
  FFF790DF  710348            add     #0D0h+var_88, sp, r3
  FFF790E2  710104            add     #0D0h+var_CC, sp, r1
  FFF790E5  6602              mov.l   #0, r2
  FFF790E7  399BF6            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF790EA  6240              add     #4, sp
  FFF790EC  711600            add     #0, r1, r6
  FFF790EF  2175              bne.b   loc_FFF79164  ; XREF OUT: 0xFFF79164:loc_FFF79164
  FFF790F1  AC04              mov.l   0CCh+var_8C[sp], r4
  FFF790F3  710148            add     #0CCh+var_84, sp, r1
  FFF790F6  A8C5              mov.l   8[r4], r5
  FFF790F8  754338            mov.l   #38h, r3 ; '8'
  FFF790FB  6215              add     #1, r5
  FFF790FD  A0C5              mov.l   r5, 8[r4]
  FFF790FF  6602              mov.l   #0, r2
  FFF79101  7F88              sstr.b
  FFF79103  710548            add     #0CCh+var_84, sp, r5
  FFF79106  7EA5              push.l  r5
  FFF79108  72058400          add     #0D0h+var_4C, sp, r5
  FFF7910C  7EA5              push.l  r5
  FFF7910E  72058C00          add     #0D4h+var_48, sp, r5
  FFF79112  7EA5              push.l  r5
  FFF79114  AC82              mov.l   0D8h+var_90[sp], r2
  FFF79116  71030C            add     #0D8h+var_CC, sp, r3
  FFF79119  71014C            add     #0D8h+var_8C, sp, r1
  FFF7911C  6604              mov.l   #0, r4
  FFF7911E  3908F2            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF79121  62C0              add     #0Ch, sp
  FFF79123  711600            add     #0, r1, r6
  FFF79126  213E              bne.b   loc_FFF79164  ; XREF OUT: 0xFFF79164:loc_FFF79164
  FFF79128  6605              mov.l   #0, r5
  FFF7912A  AC04              mov.l   0CCh+var_8C[sp], r4
  FFF7912C  E70528            mov.l   r5, 0CCh+var_2C[sp]
  FFF7912F  D70552            mov.w   r5, 0CCh+var_28[sp]
  FFF79132  A945              mov.l   10h[r4], r5
  FFF79134  ED0120            mov.l   0CCh+var_4C[sp], r1
  FFF79137  AAD4              mov.l   28h[r5], r4
  FFF79139  72029800          add     #0CCh+var_34, sp, r2
  FFF7913D  7F14              jsr     r4
  FFF7913F  EF16              mov.l   r1, r6
  FFF79141  ED0120            mov.l   0CCh+var_4C[sp], r1
  FFF79144  6622              mov.l   #2, r2
  FFF79146  39E2E4            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF79149  6106              cmp     #0, r6
  FFF7914B  2119              bne.b   loc_FFF79164  ; XREF OUT: 0xFFF79164:loc_FFF79164
  FFF7914D  72029800          add     #0CCh+var_34, sp, r2
  FFF79151  754334            mov.l   #34h, r3 ; '4'
  FFF79154  EF81              mov.l   r8, r1
  FFF79156  05271400          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF7915A  6606              mov.l   #0, r6
  FFF7915C  755134            cmp     #34h, r1 ; '4'
  FFF7915F  15                beq.s   loc_FFF79164  ; XREF OUT: 0xFFF79164:loc_FFF79164
  FFF79160  FB6AEAB9          mov.l   #-4616h, r6
loc_FFF79164:
  ; XREF IN: 0xFFF790EF(Code_Near_Jump), 0xFFF79126(Code_Near_Jump), 0xFFF7914B(Code_Near_Jump), 0xFFF7915F(Code_Near_Jump)
  FFF79164  AC09              mov.l   0CCh+var_88[sp], r1
  FFF79166  6101              cmp     #0, r1
  FFF79168  14                beq.s   loc_FFF7916C  ; XREF OUT: 0xFFF7916C:loc_FFF7916C
  FFF79169  392EDD            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
loc_FFF7916C:
  ; XREF IN: 0xFFF79168(Code_Near_Jump)
  FFF7916C  AC04              mov.l   0CCh+var_8C[sp], r4
  FFF7916E  6104              cmp     #0, r4
  FFF79170  17                beq.s   loc_FFF79177  ; XREF OUT: 0xFFF79177:loc_FFF79177
  FFF79171  A8C5              mov.l   8[r4], r5
  FFF79173  6015              sub     #1, r5
  FFF79175  A0C5              mov.l   r5, 8[r4]
loc_FFF79177:
  ; XREF IN: 0xFFF79170(Code_Near_Jump)
  FFF79177  EC71              mov.l   [r7], r1
  FFF79179  05D21300          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF7917D:
  ; XREF IN: 0xFFF790C4(Code_Near_Jump)
  FFF7917D  EF61              mov.l   r6, r1
  FFF7917F  3F6836            rtsd    #0D8h, r6-r8
