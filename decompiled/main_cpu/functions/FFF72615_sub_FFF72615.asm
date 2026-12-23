; ============================================================================
; Function: sub_FFF72615
; Address:  0xFFF72615 - 0xFFF7271A (size=261 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF72744 (sub_FFF7271A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF72119 (sub_FFF72119) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF72615:
  ; XREF IN: 0xFFF72744(Code_Near_Call)
  FFF72615  6E6B              pushm   r6-r11
  FFF72617  7100EC            add     #-14h, sp, sp
  FFF7261A  ED1B0D            mov.l   34h[r1], r11
  FFF7261D  AA9C              mov.l   2Ch[r1], r4
  FFF7261F  EF2A              mov.l   r2, r10
  FFF72621  EF18              mov.l   r1, r8
  FFF72623  EDB91E            mov.l   78h[r11], r9
  FFF72626  6104              cmp     #0, r4
  FFF72628  201A              beq.b   loc_FFF72642  ; XREF OUT: 0xFFF72642:loc_FFF72642
  FFF7262A  ED850A            mov.l   28h[r8], r5
  FFF7262D  4B45              add     r4, r5
  FFF7262F  47A5              cmp     r10, r5
  FFF72631  2411              bgtu.b  loc_FFF72642  ; XREF OUT: 0xFFF72642:loc_FFF72642
  FFF72633  7157FF            add     #-1, r5, r7
  FFF72636  ED850C            mov.l   30h[r8], r5
  FFF72639  6014              sub     #1, r4
  FFF7263B  6C24              shll    #2, r4
  FFF7263D  4B45              add     r4, r5
  FFF7263F  EC54              mov.l   [r5], r4
  FFF72641  0E                bra.s   loc_FFF72647  ; XREF OUT: 0xFFF72647:loc_FFF72647
loc_FFF72642:
  ; XREF IN: 0xFFF72628(Code_Near_Jump), 0xFFF72631(Code_Near_Jump)
  FFF72642  6607              mov.l   #0, r7
  FFF72644  ED8404            mov.l   10h[r8], r4
loc_FFF72647:
  ; XREF IN: 0xFFF72641(Code_Near_Jump)
  FFF72647  A104              mov.l   r4, 14h+var_4[sp]
  FFF72649  F80600            mov.l   #0, 14h+var_14[sp]
loc_FFF7264C:
  ; XREF IN: 0xFFF72691(Code_Near_Jump)
  FFF7264C  47A7              cmp     r10, r7
  FFF7264E  2061              beq.b   loc_FFF726AF  ; XREF OUT: 0xFFF726AF:loc_FFF726AF
  FFF72650  7404FFFFFF7F      cmp     #7FFFFFFFh, r4
  FFF72656  2059              beq.b   loc_FFF726AF  ; XREF OUT: 0xFFF726AF:loc_FFF726AF
  FFF72658  EF42              mov.l   r4, r2
  FFF7265A  EFB1              mov.l   r11, r1
  FFF7265C  EF03              mov.l   sp, r3
  FFF7265E  710410            add     #14h+var_4, sp, r4
  FFF72661  39B8FA            bsr.w   sub_FFF72119  ; XREF OUT: 0xFFF72119:sub_FFF72119
  FFF72664  711600            add     #0, r1, r6
  FFF72667  2130              bne.b   loc_FFF72697  ; XREF OUT: 0xFFF72697:loc_FFF72697
  FFF72669  A904              mov.l   14h+var_4[sp], r4
  FFF7266B  06859417          cmp     5Ch[r9].l, r4
  FFF7266F  230C              bltu.b  loc_FFF7267B  ; XREF OUT: 0xFFF7267B:loc_FFF7267B
  FFF72671  FB42FFFFFF7F      mov.l   #7FFFFFFFh, r4
  FFF72677  A104              mov.l   r4, 14h+var_4[sp]
  FFF72679  2E16              bra.b   loc_FFF7268F  ; XREF OUT: 0xFFF7268F:loc_FFF7268F
loc_FFF7267B:
  ; XREF IN: 0xFFF7266F(Code_Near_Jump)
  FFF7267B  6124              cmp     #2, r4
  FFF7267D  2316              bltu.b  loc_FFF72693  ; XREF OUT: 0xFFF72693:loc_FFF72693
  FFF7267F  06859414          cmp     50h[r9].l, r4
  FFF72683  2210              bgeu.b  loc_FFF72693  ; XREF OUT: 0xFFF72693:loc_FFF72693
  FFF72685  06859418          cmp     60h[r9].l, r4
  FFF72689  1E                bne.s   loc_FFF7268F  ; XREF OUT: 0xFFF7268F:loc_FFF7268F
  FFF7268A  FB6AFFB9          mov.l   #-4601h, r6
  FFF7268E  09                bra.s   loc_FFF72697  ; XREF OUT: 0xFFF72697:loc_FFF72697
loc_FFF7268F:
  ; XREF IN: 0xFFF72679(Code_Near_Jump), 0xFFF72689(Code_Near_Jump)
  FFF7268F  6217              add     #1, r7
  FFF72691  2EBB              bra.b   loc_FFF7264C  ; XREF OUT: 0xFFF7264C:loc_FFF7264C
loc_FFF72693:
  ; XREF IN: 0xFFF7267D(Code_Near_Jump), 0xFFF72683(Code_Near_Jump)
  FFF72693  FB6AFDB9          mov.l   #-4603h, r6
loc_FFF72697:
  ; XREF IN: 0xFFF72667(Code_Near_Jump), 0xFFF7268E(Code_Near_Jump)
  FFF72697  F9860B00          mov.l   #0, 2Ch[r8]
  FFF7269B  F9860A00          mov.l   #0, 28h[r8]
  FFF7269F  EC05              mov.l   14h+var_14[sp], r5
  FFF726A1  6105              cmp     #0, r5
  FFF726A3  17                beq.s   loc_FFF726AA  ; XREF OUT: 0xFFF726AA:loc_FFF726AA
  FFF726A4  EF01              mov.l   sp, r1
  FFF726A6  05474C00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF726AA:
  ; XREF IN: 0xFFF726A3(Code_Near_Jump)
  FFF726AA  EF61              mov.l   r6, r1
  FFF726AC  3F6B0B            rtsd    #2Ch, r6-r11 ; ','
loc_FFF726AF:
  ; XREF IN: 0xFFF7264E(Code_Near_Jump), 0xFFF72656(Code_Near_Jump)
  FFF726AF  ED850C            mov.l   30h[r8], r5
  FFF726B2  6646              mov.l   #4, r6
  FFF726B4  E354              mov.l   r4, [r5]
  FFF726B6  E7870A            mov.l   r7, 28h[r8]
  FFF726B9  6637              mov.l   #3, r7
loc_FFF726BB:
  ; XREF IN: 0xFFF72700(Code_Near_Jump)
  FFF726BB  A902              mov.l   14h+var_4[sp], r2
  FFF726BD  7402FFFFFF7F      cmp     #7FFFFFFFh, r2
  FFF726C3  2042              beq.b   loc_FFF72705  ; XREF OUT: 0xFFF72705:loc_FFF72705
  FFF726C5  EFB1              mov.l   r11, r1
  FFF726C7  EF03              mov.l   sp, r3
  FFF726C9  710410            add     #14h+var_4, sp, r4
  FFF726CC  394DFA            bsr.w   sub_FFF72119  ; XREF OUT: 0xFFF72119:sub_FFF72119
  FFF726CF  6101              cmp     #0, r1
  FFF726D1  2134              bne.b   loc_FFF72705  ; XREF OUT: 0xFFF72705:loc_FFF72705
  FFF726D3  A904              mov.l   14h+var_4[sp], r4
  FFF726D5  06859417          cmp     5Ch[r9].l, r4
  FFF726D9  230C              bltu.b  loc_FFF726E5  ; XREF OUT: 0xFFF726E5:loc_FFF726E5
  FFF726DB  FB42FFFFFF7F      mov.l   #7FFFFFFFh, r4
  FFF726E1  A104              mov.l   r4, 14h+var_4[sp]
  FFF726E3  2E12              bra.b   loc_FFF726F5  ; XREF OUT: 0xFFF726F5:loc_FFF726F5
loc_FFF726E5:
  ; XREF IN: 0xFFF726D9(Code_Near_Jump)
  FFF726E5  6124              cmp     #2, r4
  FFF726E7  231E              bltu.b  loc_FFF72705  ; XREF OUT: 0xFFF72705:loc_FFF72705
  FFF726E9  06859414          cmp     50h[r9].l, r4
  FFF726ED  2218              bgeu.b  loc_FFF72705  ; XREF OUT: 0xFFF72705:loc_FFF72705
  FFF726EF  06859418          cmp     60h[r9].l, r4
  FFF726F3  2012              beq.b   loc_FFF72705  ; XREF OUT: 0xFFF72705:loc_FFF72705
loc_FFF726F5:
  ; XREF IN: 0xFFF726E3(Code_Near_Jump)
  FFF726F5  ED850C            mov.l   30h[r8], r5
  FFF726F8  4B65              add     r6, r5
  FFF726FA  E354              mov.l   r4, [r5]
  FFF726FC  6246              add     #4, r6
  FFF726FE  6017              sub     #1, r7
  FFF72700  21BB              bne.b   loc_FFF726BB  ; XREF OUT: 0xFFF726BB:loc_FFF726BB
  FFF72702  6646              mov.l   #4, r6
  FFF72704  0B                bra.s   loc_FFF72707  ; XREF OUT: 0xFFF72707:loc_FFF72707
loc_FFF72705:
  ; XREF IN: 0xFFF726C3(Code_Near_Jump), 0xFFF726D1(Code_Near_Jump), 0xFFF726E7(Code_Near_Jump), 0xFFF726ED(Code_Near_Jump), 0xFFF726F3(Code_Near_Jump)
  FFF72705  6826              shlr    #2, r6
loc_FFF72707:
  ; XREF IN: 0xFFF72704(Code_Near_Jump)
  FFF72707  E7860B            mov.l   r6, 2Ch[r8]
  FFF7270A  EC05              mov.l   14h+var_14[sp], r5
  FFF7270C  6105              cmp     #0, r5
  FFF7270E  17                beq.s   loc_FFF72715  ; XREF OUT: 0xFFF72715:loc_FFF72715
  FFF7270F  EF01              mov.l   sp, r1
  FFF72711  05DC4B00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF72715:
  ; XREF IN: 0xFFF7270E(Code_Near_Jump)
  FFF72715  6601              mov.l   #0, r1
  FFF72717  3F6B0B            rtsd    #2Ch, r6-r11
