; ============================================================================
; Function: sub_FFF331AB
; Address:  0xFFF331AB - 0xFFF3324E (size=163 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33384 (sub_FFF3324E) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF33195 (sub_FFF33195) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; ============================================================================

sub_FFF331AB:
  ; XREF IN: 0xFFF33384(Code_Near_Call)
  FFF331AB  6E6A              pushm   r6-r10
  FFF331AD  60C0              sub     #0Ch, sp
  FFF331AF  5B38              movu.b  r3, r8
  FFF331B1  EF19              mov.l   r1, r9
  FFF331B3  5B46              movu.b  r4, r6
  FFF331B5  590A24            movu.b  0Ch+arg_0[sp], r10
  FFF331B8  6607              mov.l   #0, r7
  FFF331BA  6128              cmp     #2, r8
  FFF331BC  2504              bleu.b  loc_FFF331C0  ; XREF OUT: 0xFFF331C0:loc_FFF331C0
  FFF331BE  6628              mov.l   #2, r8
loc_FFF331C0:
  ; XREF IN: 0xFFF331BC(Code_Near_Jump)
  FFF331C0  EF01              mov.l   sp, r1
  FFF331C2  6633              mov.l   #3, r3
  FFF331C4  054678FE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF331C8  EF02              mov.l   sp, r2
  FFF331CA  710104            add     #0Ch+var_8, sp, r1
  FFF331CD  6633              mov.l   #3, r3
  FFF331CF  05037BFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF331D3  6624              mov.l   #2, r4
  FFF331D5  6651              mov.l   #5, r1
  FFF331D7  4364              sub     r6, r4
  FFF331D9  4361              sub     r6, r1
  FFF331DB  2E0E              bra.b   loc_FFF331E9  ; XREF OUT: 0xFFF331E9:loc_FFF331E9
loc_FFF331DD:
  ; XREF IN: 0xFFF331ED(Code_Near_Jump)
  FFF331DD  710204            add     #0Ch+var_8, sp, r2
  FFF331E0  FEC425            movu.b  [r4, r2], r5
  FFF331E3  755530            cmp     #30h, r5 ; '0'
  FFF331E6  19                bne.s   loc_FFF331EF  ; XREF OUT: 0xFFF331EF:loc_FFF331EF
  FFF331E7  6214              add     #1, r4
loc_FFF331E9:
  ; XREF IN: 0xFFF331DB(Code_Near_Jump)
  FFF331E9  5B44              movu.b  r4, r4
  FFF331EB  4714              cmp     r1, r4
  FFF331ED  23F0              bltu.b  loc_FFF331DD  ; XREF OUT: 0xFFF331DD:loc_FFF331DD
loc_FFF331EF:
  ; XREF IN: 0xFFF331E6(Code_Near_Jump), 0xFFF33206(Code_Near_Jump)
  FFF331EF  5B77              movu.b  r7, r7
  FFF331F1  FF2297            add     r9, r7, r2
  FFF331F4  4714              cmp     r1, r4
  FFF331F6  2412              bgtu.b  loc_FFF33208  ; XREF OUT: 0xFFF33208:loc_FFF33208
  FFF331F8  710304            add     #0Ch+var_8, sp, r3
  FFF331FB  FEC435            movu.b  [r4, r3], r5
  FFF331FE  6214              add     #1, r4
  FFF33200  C325              mov.b   r5, [r2]
  FFF33202  5B44              movu.b  r4, r4
  FFF33204  6217              add     #1, r7
  FFF33206  2EE9              bra.b   loc_FFF331EF  ; XREF OUT: 0xFFF331EF:loc_FFF331EF
loc_FFF33208:
  ; XREF IN: 0xFFF331F6(Code_Near_Jump)
  FFF33208  6116              cmp     #1, r6
  FFF3320A  2110              bne.b   loc_FFF3321A  ; XREF OUT: 0xFFF3321A:loc_FFF3321A
  FFF3320C  F8242E            mov.b   #2Eh, [r2] ; '.'
  FFF3320F  6217              add     #1, r7
  FFF33211  B20D              movu.b  0Ch+var_3[sp], r5
  FFF33213  5B77              movu.b  r7, r7
  FFF33215  FE0795            mov.b   r5, [r7, r9]
  FFF33218  6217              add     #1, r7
loc_FFF3321A:
  ; XREF IN: 0xFFF3320A(Code_Near_Jump)
  FFF3321A  FB62CC5DF8FF      mov.l   #byte_FFF85DCC, r6; BE32 data -> 0xFFF9EBA4  ; XREF OUT: 0xFFF85DCC:byte_FFF85DCC
  FFF33220  6C28              shll    #2, r8
  FFF33222  4B86              add     r8, r6
  FFF33224  610A              cmp     #0, r10
  FFF33226  18                bne.s   loc_FFF3322E  ; XREF OUT: 0xFFF3322E:loc_FFF3322E
  FFF33227  EF91              mov.l   r9, r1
  FFF33229  5B72              movu.b  r7, r2
  FFF3322B  396AFF            bsr.w   sub_FFF33195  ; XREF OUT: 0xFFF33195:sub_FFF33195
loc_FFF3322E:
  ; XREF IN: 0xFFF33226(Code_Near_Jump)
  FFF3322E  EC62              mov.l   [r6], r2
  FFF33230  5B77              movu.b  r7, r7
  FFF33232  FF2197            add     r9, r7, r1
  FFF33235  05D278FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF33239  EC61              mov.l   [r6], r1
  FFF3323B  6602              mov.l   #0, r2
  FFF3323D  FB36FF            mov.l   #-1, r3
  FFF33240  7F80              suntil.b
  FFF33242  FB46FE            mov.l   #-2, r4
  FFF33245  4334              sub     r3, r4
  FFF33247  4B74              add     r7, r4
  FFF33249  5B41              movu.b  r4, r1
  FFF3324B  3F6A08            rtsd    #20h, r6-r10
