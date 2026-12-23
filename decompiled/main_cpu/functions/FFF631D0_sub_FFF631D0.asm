; ============================================================================
; Function: sub_FFF631D0
; Address:  0xFFF631D0 - 0xFFF632BA (size=234 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63899 (sub_FFF6386A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF64E63 (sub_FFF64E63) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
; ============================================================================

sub_FFF631D0:
  ; XREF IN: 0xFFF63899(Code_Near_Call)
  FFF631D0  6E6B              pushm   r6-r11
  FFF631D2  6080              sub     #8, sp
  FFF631D4  5B15              movu.b  r1, r5
  FFF631D6  EF46              mov.l   r4, r6
  FFF631D8  F83600            mov.l   #0, [r3]
  FFF631DB  FB821C78F8FF      mov.l   #unk_FFF8781C, r8  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF631E1  751544            mul     #44h, r5 ; 'D'
  FFF631E4  FB422C190000      mov.l   #byte_192C, r4  ; XREF OUT: 0x0000192C:byte_192C
  FFF631EA  4B58              add     r5, r8
  FFF631EC  EC45              mov.l   [r4], r5
  FFF631EE  6609              mov.l   #0, r9
  FFF631F0  EF3A              mov.l   r3, r10
  FFF631F2  EF2B              mov.l   r2, r11
  FFF631F4  EF97              mov.l   r9, r7
  FFF631F6  6105              cmp     #0, r5
  FFF631F8  15                beq.s   loc_FFF631FD  ; XREF OUT: 0xFFF631FD:loc_FFF631FD
  FFF631F9  E3A5              mov.l   r5, [r10]
  FFF631FB  2E20              bra.b   loc_FFF6321B  ; XREF OUT: 0xFFF6321B:loc_FFF6321B
loc_FFF631FD:
  ; XREF IN: 0xFFF631F8(Code_Near_Jump)
  FFF631FD  EF01              mov.l   sp, r1
  FFF631FF  05AB3300          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF63203  ED8501            mov.l   4[r8], r5
  FFF63206  EF02              mov.l   sp, r2
  FFF63208  5853              movu.b  [r5], r3
  FFF6320A  EF61              mov.l   r6, r1
  FFF6320C  05571C00          bsr.a   sub_FFF64E63  ; XREF OUT: 0xFFF64E63:sub_FFF64E63
  FFF63210  716203            add     #3, r6, r2
  FFF63213  6663              mov.l   #6, r3
  FFF63215  EFA1              mov.l   r10, r1
  FFF63217  05A37CFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
loc_FFF6321B:
  ; XREF IN: 0xFFF631FB(Code_Near_Jump)
  FFF6321B  ED8505            mov.l   14h[r8], r5
  FFF6321E  EC52              mov.l   [r5], r2
  FFF63220  6102              cmp     #0, r2
  FFF63222  2805              bge.b   loc_FFF63227  ; XREF OUT: 0xFFF63227:loc_FFF63227
  FFF63224  388D00            bra.w   loc_FFF632B1  ; XREF OUT: 0xFFF632B1:loc_FFF632B1
loc_FFF63227:
  ; XREF IN: 0xFFF63222(Code_Near_Jump)
  FFF63227  ED8404            mov.l   10h[r8], r4
  FFF6322A  EC45              mov.l   [r4], r5
  FFF6322C  6105              cmp     #0, r5
  FFF6322E  2805              bge.b   loc_FFF63233  ; XREF OUT: 0xFFF63233:loc_FFF63233
  FFF63230  388100            bra.w   loc_FFF632B1  ; XREF OUT: 0xFFF632B1:loc_FFF632B1
loc_FFF63233:
  ; XREF IN: 0xFFF6322E(Code_Near_Jump)
  FFF63233  6102              cmp     #0, r2
  FFF63235  2A05              bgt.b   loc_FFF6323A  ; XREF OUT: 0xFFF6323A:loc_FFF6323A
  FFF63237  388000            bra.w   loc_FFF632B7  ; XREF OUT: 0xFFF632B7:loc_FFF632B7
loc_FFF6323A:
  ; XREF IN: 0xFFF63235(Code_Near_Jump)
  FFF6323A  6012              sub     #1, r2
  FFF6323C  ED810D            mov.l   34h[r8], r1
  FFF6323F  ECA3              mov.l   [r10], r3
loc_FFF63241:
  ; XREF IN: 0xFFF6326C(Code_Near_Jump), 0xFFF63271(Code_Near_Jump)
  FFF63241  DF99              mov.w   r9, r9
  FFF63243  DF22              mov.w   r2, r2
  FFF63245  4729              cmp     r2, r9
  FFF63247  2A2C              bgt.b   loc_FFF63273  ; XREF OUT: 0xFFF63273:loc_FFF63273
  FFF63249  FF2592            add     r9, r2, r5
  FFF6324C  FD748502          div     #2, r5
  FFF63250  DF57              mov.w   r5, r7
  FFF63252  FDC375            shll    #3, r7, r5
  FFF63255  4B15              add     r1, r5
  FFF63257  A85D              mov.l   4[r5], r5
  FFF63259  762500FF          and     #-100h, r5
  FFF6325D  4735              cmp     r3, r5
  FFF6325F  1E                bne.s   loc_FFF63265  ; XREF OUT: 0xFFF63265:loc_FFF63265
  FFF63260  F8B401            mov.b   #1, [r11]
  FFF63263  2E10              bra.b   loc_FFF63273  ; XREF OUT: 0xFFF63273:loc_FFF63273
loc_FFF63265:
  ; XREF IN: 0xFFF6325F(Code_Near_Jump)
  FFF63265  4735              cmp     r3, r5
  FFF63267  2207              bgeu.b  loc_FFF6326E  ; XREF OUT: 0xFFF6326E:loc_FFF6326E
  FFF63269  717901            add     #1, r7, r9
  FFF6326C  2ED5              bra.b   loc_FFF63241  ; XREF OUT: 0xFFF63241:loc_FFF63241
loc_FFF6326E:
  ; XREF IN: 0xFFF63267(Code_Near_Jump)
  FFF6326E  7172FF            add     #-1, r7, r2
  FFF63271  2ED0              bra.b   loc_FFF63241  ; XREF OUT: 0xFFF63241:loc_FFF63241
loc_FFF63273:
  ; XREF IN: 0xFFF63247(Code_Near_Jump), 0xFFF63263(Code_Near_Jump)
  FFF63273  58B5              movu.b  [r11], r5
  FFF63275  ED8F01            mov.l   4[r8], r15
  FFF63278  6105              cmp     #0, r5
  FFF6327A  2031              beq.b   loc_FFF632AB  ; XREF OUT: 0xFFF632AB:loc_FFF632AB
  FFF6327C  ED8505            mov.l   14h[r8], r5
  FFF6327F  ED820D            mov.l   34h[r8], r2
  FFF63282  EC51              mov.l   [r5], r1
  FFF63284  ECA4              mov.l   [r10], r4
  FFF63286  2E12              bra.b   loc_FFF63298  ; XREF OUT: 0xFFF63298:loc_FFF63298
loc_FFF63288:
  ; XREF IN: 0xFFF6329C(Code_Near_Jump)
  FFF63288  FDC375            shll    #3, r7, r5
  FFF6328B  4B25              add     r2, r5
  FFF6328D  A85D              mov.l   4[r5], r5
  FFF6328F  762500FF          and     #-100h, r5
  FFF63293  4745              cmp     r4, r5
  FFF63295  19                bne.s   loc_FFF6329E  ; XREF OUT: 0xFFF6329E:loc_FFF6329E
  FFF63296  6217              add     #1, r7
loc_FFF63298:
  ; XREF IN: 0xFFF63286(Code_Near_Jump)
  FFF63298  DF77              mov.w   r7, r7
  FFF6329A  4717              cmp     r1, r7
  FFF6329C  29EC              blt.b   loc_FFF63288  ; XREF OUT: 0xFFF63288:loc_FFF63288
loc_FFF6329E:
  ; XREF IN: 0xFFF63295(Code_Near_Jump)
  FFF6329E  6017              sub     #1, r7
  FFF632A0  6C37              shll    #3, r7
  FFF632A2  4B72              add     r7, r2
  FFF632A4  A82D              mov.l   4[r2], r5
  FFF632A6  C3F5              mov.b   r5, [r15]
  FFF632A8  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF632AB:
  ; XREF IN: 0xFFF6327A(Code_Near_Jump)
  FFF632AB  F8F400            mov.b   #0, [r15]
  FFF632AE  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF632B1:
  ; XREF IN: 0xFFF63224(Code_Near_Jump), 0xFFF63230(Code_Near_Jump)
  FFF632B1  F8B401            mov.b   #1, [r11]
  FFF632B4  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF632B7:
  ; XREF IN: 0xFFF63237(Code_Near_Jump)
  FFF632B7  3F6B08            rtsd    #20h, r6-r11
