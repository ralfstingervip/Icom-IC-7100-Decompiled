; ============================================================================
; Function: sub_FFF2C2D2
; Address:  0xFFF2C2D2 - 0xFFF2C3FB (size=297 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0FD5E (sub_FFF0FD07) [Code_Near_Call]
;   <- 0xFFF1FB43 (sub_FFF1FB33) [Code_Near_Call]
;   <- 0xFFF1FB63 (sub_FFF1FB53) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF2CACF (sub_FFF2CACF) [Code_Near_Call]
;   -> 0xFFF2CA39 (sub_FFF2CA39) [Code_Near_Call]
;   -> 0xFFF2CBB1 (sub_FFF2CBB1) [Code_Near_Call]
;   -> 0xFFF2CBC6 (sub_FFF2CBC6) [Code_Near_Call]
;   -> 0xFFF554C7 (sub_FFF554C7) [Code_Near_Call]
;   -> 0xFFF555B3 (sub_FFF555B3) [Code_Near_Call]
;   -> 0xFFF0FED0 (sub_FFF0FED0) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF2BE00 (sub_FFF2BE00) [Code_Near_Call]
; ============================================================================

sub_FFF2C2D2:
  ; XREF IN: 0xFFF0FD5E(Code_Near_Call), 0xFFF1FB43(Code_Near_Call), 0xFFF1FB63(Code_Near_Call)
  FFF2C2D2  6E6A              pushm   r6-r10
  FFF2C2D4  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF2C2DA  5C54              movu.w  [r5], r4
  FFF2C2DC  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C2E2  5C5A              movu.w  [r5], r10
  FFF2C2E4  FB321C1DF8FF      mov.l   #unk_FFF81D1C, r3  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2C2EA  FDC5A9            shll    #5, r10, r9
  FFF2C2ED  FF2739            add     r3, r9, r7
  FFF2C2F0  5B18              movu.b  r1, r8
  FFF2C2F2  5B2F              movu.b  r2, r15
  FFF2C2F4  6606              mov.l   #0, r6
  FFF2C2F6  457418            cmp     18h[r7], r4
  FFF2C2F9  2905              blt.b   loc_FFF2C2FE  ; XREF OUT: 0xFFF2C2FE:loc_FFF2C2FE
  FFF2C2FB  38FB00            bra.w   loc_FFF2C3F6  ; XREF OUT: 0xFFF2C3F6:loc_FFF2C3F6
loc_FFF2C2FE:
  ; XREF IN: 0xFFF2C2F9(Code_Near_Jump)
  FFF2C2FE  755A81            cmp     #-7Fh, r10
  FFF2C301  16                beq.s   loc_FFF2C307  ; XREF OUT: 0xFFF2C307:loc_FFF2C307
  FFF2C302  755AF4            cmp     #-0Ch, r10
  FFF2C305  2137              bne.b   loc_FFF2C33C  ; XREF OUT: 0xFFF2C33C:loc_FFF2C33C
loc_FFF2C307:
  ; XREF IN: 0xFFF2C301(Code_Near_Jump)
  FFF2C307  EC71              mov.l   [r7], r1
  FFF2C309  6108              cmp     #0, r8
  FFF2C30B  1B                bne.s   loc_FFF2C30E  ; XREF OUT: 0xFFF2C30E:loc_FFF2C30E
  FFF2C30C  7E1F              neg     r15
loc_FFF2C30E:
  ; XREF IN: 0xFFF2C30B(Code_Near_Jump)
  FFF2C30E  DC12              mov.w   [r1], r2
  FFF2C310  6603              mov.l   #0, r3
  FFF2C312  7602FF7F          cmp     #7FFFh, r2
  FFF2C316  2018              beq.b   loc_FFF2C32E  ; XREF OUT: 0xFFF2C32E:loc_FFF2C32E
  FFF2C318  B9F4              movu.w  0Ch[r7], r4
  FFF2C31A  4B2F              add     r2, r15
  FFF2C31C  DFF3              mov.w   r15, r3
  FFF2C31E  DF45              mov.w   r4, r5
  FFF2C320  4753              cmp     r5, r3
  FFF2C322  290A              blt.b   loc_FFF2C32C  ; XREF OUT: 0xFFF2C32C:loc_FFF2C32C
  FFF2C324  BA74              movu.w  10h[r7], r4
  FFF2C326  DF45              mov.w   r4, r5
  FFF2C328  4735              cmp     r3, r5
  FFF2C32A  2804              bge.b   loc_FFF2C32E  ; XREF OUT: 0xFFF2C32E:loc_FFF2C32E
loc_FFF2C32C:
  ; XREF IN: 0xFFF2C322(Code_Near_Jump)
  FFF2C32C  EF43              mov.l   r4, r3
loc_FFF2C32E:
  ; XREF IN: 0xFFF2C316(Code_Near_Jump), 0xFFF2C32A(Code_Near_Jump)
  FFF2C32E  DF33              mov.w   r3, r3
  FFF2C330  4732              cmp     r3, r2
  FFF2C332  3ABE00            beq.w   loc_FFF2C3F0  ; XREF OUT: 0xFFF2C3F0:loc_FFF2C3F0
  FFF2C335  D313              mov.w   r3, [r1]
  FFF2C337  6616              mov.l   #1, r6
  FFF2C339  38BA00            bra.w   loc_FFF2C3F3  ; XREF OUT: 0xFFF2C3F3:loc_FFF2C3F3
loc_FFF2C33C:
  ; XREF IN: 0xFFF2C305(Code_Near_Jump)
  FFF2C33C  755A99            cmp     #-67h, r10
  FFF2C33F  2112              bne.b   loc_FFF2C351  ; XREF OUT: 0xFFF2C351:loc_FFF2C351
  FFF2C341  EF42              mov.l   r4, r2
  FFF2C343  EC71              mov.l   [r7], r1
  FFF2C345  EF84              mov.l   r8, r4
  FFF2C347  EFF3              mov.l   r15, r3
  FFF2C349  5B22              movu.b  r2, r2
  FFF2C34B  398407            bsr.w   sub_FFF2CACF  ; XREF OUT: 0xFFF2CACF:sub_FFF2CACF
  FFF2C34E  38A000            bra.w   loc_FFF2C3EE  ; XREF OUT: 0xFFF2C3EE:loc_FFF2C3EE
loc_FFF2C351:
  ; XREF IN: 0xFFF2C33F(Code_Near_Jump)
  FFF2C351  755AAC            cmp     #-54h, r10
  FFF2C354  2027              beq.b   loc_FFF2C37B  ; XREF OUT: 0xFFF2C37B:loc_FFF2C37B
  FFF2C356  755AAD            cmp     #-53h, r10
  FFF2C359  2022              beq.b   loc_FFF2C37B  ; XREF OUT: 0xFFF2C37B:loc_FFF2C37B
  FFF2C35B  755AAE            cmp     #-52h, r10
  FFF2C35E  201D              beq.b   loc_FFF2C37B  ; XREF OUT: 0xFFF2C37B:loc_FFF2C37B
  FFF2C360  755AAF            cmp     #-51h, r10
  FFF2C363  2018              beq.b   loc_FFF2C37B  ; XREF OUT: 0xFFF2C37B:loc_FFF2C37B
  FFF2C365  755A7B            cmp     #7Bh, r10 ; '{'
  FFF2C368  201E              beq.b   loc_FFF2C386  ; XREF OUT: 0xFFF2C386:loc_FFF2C386
  FFF2C36A  755A7E            cmp     #7Eh, r10 ; '~'
  FFF2C36D  2024              beq.b   loc_FFF2C391  ; XREF OUT: 0xFFF2C391:loc_FFF2C391
  FFF2C36F  755AF9            cmp     #-7, r10
  FFF2C372  202A              beq.b   loc_FFF2C39C  ; XREF OUT: 0xFFF2C39C:loc_FFF2C39C
  FFF2C374  755AFC            cmp     #-4, r10
  FFF2C377  2031              beq.b   loc_FFF2C3A8  ; XREF OUT: 0xFFF2C3A8:loc_FFF2C3A8
  FFF2C379  2E3B              bra.b   loc_FFF2C3B4  ; XREF OUT: 0xFFF2C3B4:loc_FFF2C3B4
loc_FFF2C37B:
  ; XREF IN: 0xFFF2C354(Code_Near_Jump), 0xFFF2C359(Code_Near_Jump), 0xFFF2C35E(Code_Near_Jump), 0xFFF2C363(Code_Near_Jump)
  FFF2C37B  EF83              mov.l   r8, r3
  FFF2C37D  EFF2              mov.l   r15, r2
  FFF2C37F  5B41              movu.b  r4, r1
  FFF2C381  39B806            bsr.w   sub_FFF2CA39  ; XREF OUT: 0xFFF2CA39:sub_FFF2CA39
  FFF2C384  2E6A              bra.b   loc_FFF2C3EE  ; XREF OUT: 0xFFF2C3EE:loc_FFF2C3EE
loc_FFF2C386:
  ; XREF IN: 0xFFF2C368(Code_Near_Jump)
  FFF2C386  EF82              mov.l   r8, r2
  FFF2C388  EFF3              mov.l   r15, r3
  FFF2C38A  5B41              movu.b  r4, r1
  FFF2C38C  392508            bsr.w   sub_FFF2CBB1  ; XREF OUT: 0xFFF2CBB1:sub_FFF2CBB1
  FFF2C38F  2E5F              bra.b   loc_FFF2C3EE  ; XREF OUT: 0xFFF2C3EE:loc_FFF2C3EE
loc_FFF2C391:
  ; XREF IN: 0xFFF2C36D(Code_Near_Jump)
  FFF2C391  EF82              mov.l   r8, r2
  FFF2C393  EFF3              mov.l   r15, r3
  FFF2C395  5B41              movu.b  r4, r1
  FFF2C397  392F08            bsr.w   sub_FFF2CBC6  ; XREF OUT: 0xFFF2CBC6:sub_FFF2CBC6
  FFF2C39A  2E54              bra.b   loc_FFF2C3EE  ; XREF OUT: 0xFFF2C3EE:loc_FFF2C3EE
loc_FFF2C39C:
  ; XREF IN: 0xFFF2C372(Code_Near_Jump)
  FFF2C39C  EF82              mov.l   r8, r2
  FFF2C39E  EFF3              mov.l   r15, r3
  FFF2C3A0  EF41              mov.l   r4, r1
  FFF2C3A2  05259102          bsr.a   sub_FFF554C7  ; XREF OUT: 0xFFF554C7:sub_FFF554C7
  FFF2C3A6  2E48              bra.b   loc_FFF2C3EE  ; XREF OUT: 0xFFF2C3EE:loc_FFF2C3EE
loc_FFF2C3A8:
  ; XREF IN: 0xFFF2C377(Code_Near_Jump)
  FFF2C3A8  EF82              mov.l   r8, r2
  FFF2C3AA  EFF3              mov.l   r15, r3
  FFF2C3AC  EF41              mov.l   r4, r1
  FFF2C3AE  05059202          bsr.a   sub_FFF555B3  ; XREF OUT: 0xFFF555B3:sub_FFF555B3
  FFF2C3B2  2E3C              bra.b   loc_FFF2C3EE  ; XREF OUT: 0xFFF2C3EE:loc_FFF2C3EE
loc_FFF2C3B4:
  ; XREF IN: 0xFFF2C379(Code_Near_Jump)
  FFF2C3B4  4B4A              add     r4, r10
  FFF2C3B6  5FA5              movu.w  r10, r5
  FFF2C3B8  FDC551            shll    #5, r5, r1
  FFF2C3BB  4B31              add     r3, r1
  FFF2C3BD  451419            cmp     19h[r1], r4
  FFF2C3C0  14                beq.s   loc_FFF2C3C4  ; XREF OUT: 0xFFF2C3C4:loc_FFF2C3C4
  FFF2C3C1  FF2139            add     r3, r9, r1
loc_FFF2C3C4:
  ; XREF IN: 0xFFF2C3C0(Code_Near_Jump)
  FFF2C3C4  B115              movu.b  4[r1], r5
  FFF2C3C6  EC16              mov.l   [r1], r6
  FFF2C3C8  6040              sub     #4, sp
  FFF2C3CA  6125              cmp     #2, r5
  FFF2C3CC  2112              bne.b   loc_FFF2C3DE  ; XREF OUT: 0xFFF2C3DE:loc_FFF2C3DE
  FFF2C3CE  BA13              movu.w  10h[r1], r3
  FFF2C3D0  B992              movu.w  0Ch[r1], r2
  FFF2C3D2  C308              mov.b   r8, 4+var_4[sp]
  FFF2C3D4  EF61              mov.l   r6, r1
  FFF2C3D6  EFF4              mov.l   r15, r4
  FFF2C3D8  05F83AFE          bsr.a   sub_FFF0FED0  ; XREF OUT: 0xFFF0FED0:sub_FFF0FED0
  FFF2C3DC  2E10              bra.b   loc_FFF2C3EC  ; XREF OUT: 0xFFF2C3EC:loc_FFF2C3EC
loc_FFF2C3DE:
  ; XREF IN: 0xFFF2C3CC(Code_Near_Jump)
  FFF2C3DE  B413              movu.b  10h[r1], r3
  FFF2C3E0  B312              movu.b  0Ch[r1], r2
  FFF2C3E2  C308              mov.b   r8, 4+var_4[sp]
  FFF2C3E4  EFF4              mov.l   r15, r4
  FFF2C3E6  EF61              mov.l   r6, r1
  FFF2C3E8  05A33AFE          bsr.a   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
loc_FFF2C3EC:
  ; XREF IN: 0xFFF2C3DC(Code_Near_Jump)
  FFF2C3EC  6240              add     #4, sp
loc_FFF2C3EE:
  ; XREF IN: 0xFFF2C34E(Code_Near_Jump), 0xFFF2C384(Code_Near_Jump), 0xFFF2C38F(Code_Near_Jump), 0xFFF2C39A(Code_Near_Jump), 0xFFF2C3A6(Code_Near_Jump), 0xFFF2C3B2(Code_Near_Jump)
  FFF2C3EE  EF16              mov.l   r1, r6
loc_FFF2C3F0:
  ; XREF IN: 0xFFF2C332(Code_Near_Jump)
  FFF2C3F0  6106              cmp     #0, r6
  FFF2C3F2  14                beq.s   loc_FFF2C3F6  ; XREF OUT: 0xFFF2C3F6:loc_FFF2C3F6
loc_FFF2C3F3:
  ; XREF IN: 0xFFF2C339(Code_Near_Jump)
  FFF2C3F3  390DFA            bsr.w   sub_FFF2BE00  ; XREF OUT: 0xFFF2BE00:sub_FFF2BE00
loc_FFF2C3F6:
  ; XREF IN: 0xFFF2C2FB(Code_Near_Jump), 0xFFF2C3F2(Code_Near_Jump)
  FFF2C3F6  EF61              mov.l   r6, r1
  FFF2C3F8  3F6A05            rtsd    #14h, r6-r10
