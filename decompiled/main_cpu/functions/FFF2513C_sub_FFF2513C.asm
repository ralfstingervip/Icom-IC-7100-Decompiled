; ============================================================================
; Function: sub_FFF2513C
; Address:  0xFFF2513C - 0xFFF251DA (size=158 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF251F3 (sub_FFF251DA) [Code_Near_Call]
;   <- 0xFFF51EE6 (sub_FFF51E7A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF2513C:
  ; XREF IN: 0xFFF251F3(Code_Near_Call), 0xFFF51EE6(Code_Near_Call)
  FFF2513C  6E69              pushm   r6-r9
  FFF2513E  6080              sub     #8, sp
  FFF25140  EF36              mov.l   r3, r6
  FFF25142  EF19              mov.l   r1, r9
  FFF25144  EF01              mov.l   sp, r1
  FFF25146  6653              mov.l   #5, r3
  FFF25148  5B66              movu.b  r6, r6
  FFF2514A  EF47              mov.l   r4, r7
  FFF2514C  59081C            movu.b  8+arg_0[sp], r8
  FFF2514F  05BB58FF          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF25153  6684              mov.l   #8, r4
  FFF25155  6106              cmp     #0, r6
  FFF25157  13                beq.s   loc_FFF2515A  ; XREF OUT: 0xFFF2515A:loc_FFF2515A
  FFF25158  6694              mov.l   #9, r4
loc_FFF2515A:
  ; XREF IN: 0xFFF25157(Code_Near_Jump)
  FFF2515A  5B77              movu.b  r7, r7
  FFF2515C  6107              cmp     #0, r7
  FFF2515E  2124              bne.b   loc_FFF25182  ; XREF OUT: 0xFFF25182:loc_FFF25182
  FFF25160  7145FD            add     #-3, r4, r5
  FFF25163  6624              mov.l   #2, r4
  FFF25165  6108              cmp     #0, r8
  FFF25167  13                beq.s   loc_FFF2516A  ; XREF OUT: 0xFFF2516A:loc_FFF2516A
  FFF25168  6664              mov.l   #6, r4
loc_FFF2516A:
  ; XREF IN: 0xFFF25167(Code_Near_Jump)
  FFF2516A  6040              sub     #4, sp
  FFF2516C  8084              mov.b   r4, 0Ch+var_A[sp]
  FFF2516E  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF25171  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF25173  710104            add     #0Ch+var_8, sp, r1
  FFF25176  6644              mov.l   #4, r4
  FFF25178  6613              mov.l   #1, r3
  FFF2517A  EF92              mov.l   r9, r2
  FFF2517C  39C8FE            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF2517F  3F6907            rtsd    #1Ch, r6-r9
loc_FFF25182:
  ; XREF IN: 0xFFF2515E(Code_Near_Jump)
  FFF25182  7146FA            add     #-6, r4, r6
  FFF25185  6040              sub     #4, sp
  FFF25187  6108              cmp     #0, r8
  FFF25189  211F              bne.b   loc_FFF251A8  ; XREF OUT: 0xFFF251A8:loc_FFF251A8
  FFF2518B  3C0202            mov.b   #2, 0Ch+var_A[sp]
  FFF2518E  F8090103          mov.w   #301h, 0Ch+var_C[sp]
  FFF25192  710104            add     #0Ch+var_8, sp, r1
  FFF25195  6644              mov.l   #4, r4
  FFF25197  6613              mov.l   #1, r3
  FFF25199  EF92              mov.l   r9, r2
  FFF2519B  39A9FE            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF2519E  6240              add     #4, sp
  FFF251A0  F994082E          mov.b   #2Eh, 8[r9] ; '.'
  FFF251A4  6625              mov.l   #2, r5
  FFF251A6  2E1D              bra.b   loc_FFF251C3  ; XREF OUT: 0xFFF251C3:loc_FFF251C3
loc_FFF251A8:
  ; XREF IN: 0xFFF25189(Code_Near_Jump)
  FFF251A8  3C0206            mov.b   #6, 0Ch+var_A[sp]
  FFF251AB  F8090103          mov.w   #301h, 0Ch+var_C[sp]
  FFF251AF  710104            add     #0Ch+var_8, sp, r1
  FFF251B2  6644              mov.l   #4, r4
  FFF251B4  6613              mov.l   #1, r3
  FFF251B6  EF92              mov.l   r9, r2
  FFF251B8  398CFE            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF251BB  6240              add     #4, sp
  FFF251BD  F994082E          mov.b   #2Eh, 8[r9] ; '.'
  FFF251C1  6665              mov.l   #6, r5
loc_FFF251C3:
  ; XREF IN: 0xFFF251A6(Code_Near_Jump)
  FFF251C3  6040              sub     #4, sp
  FFF251C5  800D              mov.b   r5, 0Ch+var_B[sp]
  FFF251C7  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF251CA  719209            add     #9, r9, r2
  FFF251CD  710107            add     #0Ch+var_5, sp, r1
  FFF251D0  6603              mov.l   #0, r3
  FFF251D2  5B64              movu.b  r6, r4
  FFF251D4  39AAFE            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF251D7  3F6907            rtsd    #1Ch, r6-r9
