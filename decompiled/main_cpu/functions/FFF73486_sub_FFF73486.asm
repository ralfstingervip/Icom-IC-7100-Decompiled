; ============================================================================
; Function: sub_FFF73486
; Address:  0xFFF73486 - 0xFFF7355F (size=217 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF71F09 (sub_FFF71F09) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF723E2 (sub_FFF723E2) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF73486:
  ; XREF IN: 0xFFF87DD8(Data_Offset)
  FFF73486  6E6A              pushm   r6-r10
  FFF73488  7100DC            add     #-24h, sp, sp
  FFF7348B  EF2A              mov.l   r2, r10
  FFF7348D  EF19              mov.l   r1, r9
  FFF7348F  ED181E            mov.l   78h[r1], r8
  FFF73492  6607              mov.l   #0, r7
  FFF73494  7CF2              btst    #0Fh, r2
  FFF73496  3BBA00            bne.w   loc_FFF73550  ; XREF OUT: 0xFFF73550:loc_FFF73550
  FFF73499  5D9502            movu.w  4[r9], r5
  FFF7349C  7C05              btst    #0, r5
  FFF7349E  3BB200            bne.w   loc_FFF73550  ; XREF OUT: 0xFFF73550:loc_FFF73550
  FFF734A1  F80600            mov.l   #0, 24h+var_24[sp]
  FFF734A4  ED851C            mov.l   70h[r8], r5
  FFF734A7  6135              cmp     #3, r5
  FFF734A9  2176              bne.b   loc_FFF7351F  ; XREF OUT: 0xFFF7351F:loc_FFF7351F
  FFF734AB  F9020452526141    mov.l   #41615252h, 24h+var_14[sp]
  FFF734B2  F9020572724161    mov.l   #61417272h, 24h+var_10[sp]
  FFF734B9  F90208000055AA    mov.l   #-55AB0000h, 24h+var_4[sp]
  FFF734C0  E5901406          mov.l   50h[r9], 24h+var_C[sp]
  FFF734C4  E5801507          mov.l   54h[r8], 24h+var_8[sp]
  FFF734C8  5D860E            movu.w  1Ch[r8], r6
  FFF734CB  ED8526            mov.l   98h[r8], r5
  FFF734CE  EF04              mov.l   sp, r4
  FFF734D0  FD6256            shll    r5, r6
  FFF734D3  ED851F            mov.l   7Ch[r8], r5
  FFF734D6  EF62              mov.l   r6, r2
  FFF734D8  FD6052            shlr    r5, r2
  FFF734DB  6613              mov.l   #1, r3
  FFF734DD  EF91              mov.l   r9, r1
  FFF734DF  39D6EB            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF734E2  ED8523            mov.l   8Ch[r8], r5
  FFF734E5  EF17              mov.l   r1, r7
  FFF734E7  6015              sub     #1, r5
  FFF734E9  5356              and     r5, r6
  FFF734EB  6101              cmp     #0, r1
  FFF734ED  2132              bne.b   loc_FFF7351F  ; XREF OUT: 0xFFF7351F:loc_FFF7351F
  FFF734EF  72650002          add     #200h, r6, r5
  FFF734F3  06850502          cmp     24h+var_1C[sp].l, r5
  FFF734F7  2508              bleu.b  loc_FFF734FF  ; XREF OUT: 0xFFF734FF:loc_FFF734FF
  FFF734F9  FB7AFDB9          mov.l   #-4603h, r7
  FFF734FD  2E3F              bra.b   loc_FFF7353C  ; XREF OUT: 0xFFF7353C:loc_FFF7353C
loc_FFF734FF:
  ; XREF IN: 0xFFF734F7(Code_Near_Jump)
  FFF734FF  EF01              mov.l   sp, r1
  FFF73501  05843E00          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF73505  A809              mov.l   24h+var_20[sp], r1
  FFF73507  710310            add     #24h+var_14, sp, r3
  FFF7350A  FB22AE6FF9FF      mov.l   #unk_FFF96FAE, r2  ; XREF OUT: 0xFFF96FAE:unk_FFF96FAE
  FFF73510  4B61              add     r6, r1
  FFF73512  39F7E9            bsr.w   sub_FFF71F09  ; XREF OUT: 0xFFF71F09:sub_FFF71F09
  FFF73515  EF01              mov.l   sp, r1
  FFF73517  FB2A2004          mov.l   #420h, r2
  FFF7351B  05853E00          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
loc_FFF7351F:
  ; XREF IN: 0xFFF734A9(Code_Near_Jump), 0xFFF734ED(Code_Near_Jump)
  FFF7351F  6107              cmp     #0, r7
  FFF73521  211B              bne.b   loc_FFF7353C  ; XREF OUT: 0xFFF7353C:loc_FFF7353C
  FFF73523  5D9502            movu.w  4[r9], r5
  FFF73526  7C35              btst    #3, r5
  FFF73528  2114              bne.b   loc_FFF7353C  ; XREF OUT: 0xFFF7353C:loc_FFF7353C
  FFF7352A  ED851C            mov.l   70h[r8], r5
  FFF7352D  6115              cmp     #1, r5
  FFF7352F  200D              beq.b   loc_FFF7353C  ; XREF OUT: 0xFFF7353C:loc_FFF7353C
  FFF73531  EF02              mov.l   sp, r2
  FFF73533  6623              mov.l   #2, r3
  FFF73535  EF91              mov.l   r9, r1
  FFF73537  39ABEE            bsr.w   sub_FFF723E2  ; XREF OUT: 0xFFF723E2:sub_FFF723E2
  FFF7353A  EF17              mov.l   r1, r7
loc_FFF7353C:
  ; XREF IN: 0xFFF734FD(Code_Near_Jump), 0xFFF73521(Code_Near_Jump), 0xFFF73528(Code_Near_Jump), 0xFFF7352F(Code_Near_Jump)
  FFF7353C  EC05              mov.l   24h+var_24[sp], r5
  FFF7353E  6105              cmp     #0, r5
  FFF73540  17                beq.s   loc_FFF73547  ; XREF OUT: 0xFFF73547:loc_FFF73547
  FFF73541  EF01              mov.l   sp, r1
  FFF73543  05AA3D00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF73547:
  ; XREF IN: 0xFFF73540(Code_Near_Jump)
  FFF73547  6107              cmp     #0, r7
  FFF73549  17                beq.s   loc_FFF73550  ; XREF OUT: 0xFFF73550:loc_FFF73550
  FFF7354A  EF71              mov.l   r7, r1
  FFF7354C  7C0A              btst    #0, r10
  FFF7354E  200E              beq.b   loc_FFF7355C  ; XREF OUT: 0xFFF7355C:loc_FFF7355C
loc_FFF73550:
  ; XREF IN: 0xFFF73496(Code_Near_Jump), 0xFFF7349E(Code_Near_Jump), 0xFFF73549(Code_Near_Jump)
  FFF73550  EF81              mov.l   r8, r1
  FFF73552  05457300          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF73556  6601              mov.l   #0, r1
  FFF73558  F9961E00          mov.l   #0, 78h[r9]
loc_FFF7355C:
  ; XREF IN: 0xFFF7354E(Code_Near_Jump)
  FFF7355C  3F6A0E            rtsd    #38h, r6-r10
