; ============================================================================
; Function: sub_FFF1A450
; Address:  0xFFF1A450 - 0xFFF1A4C1 (size=333 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF28D81 (sub_FFF28C7C) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF0EF02 (sub_FFF0EF02) [Code_Near_Call]
;   -> 0xFFF03190 (sub_FFF03190) [Code_Near_Call]
;   -> 0xFFF1A4ED (sub_FFF1A4ED) [Code_Near_Call]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
;   -> 0xFFF005CF (sub_FFF005CF) [Code_Near_Call]
;   -> 0xFFF1A3B6 (sub_FFF1A3B6) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF1A450..0xFFF1A4C1 ---
sub_FFF1A450:
  ; XREF IN: 0xFFF28D81(Code_Near_Call)
  FFF1A450  7EA6              push.l  r6
  FFF1A452  05B04AFF          bsr.a   sub_FFF0EF02  ; XREF OUT: 0xFFF0EF02:sub_FFF0EF02
  FFF1A456  755112            cmp     #12h, r1
  FFF1A459  FCDB50            sceq.l  r5
  FFF1A45C  EF56              mov.l   r5, r6
  FFF1A45E  05328DFE          bsr.a   sub_FFF03190  ; XREF OUT: 0xFFF03190:sub_FFF03190
  FFF1A462  6121              cmp     #2, r1
  FFF1A464  FCDB50            sceq.l  r5
  FFF1A467  FB42EFAA0000      mov.l   #byte_AAEF, r4  ; XREF OUT: 0x0000AAEF:byte_AAEF
  FFF1A46D  C345              mov.b   r5, [r4]
  FFF1A46F  397E00            bsr.w   sub_FFF1A4ED  ; XREF OUT: 0xFFF1A4ED:sub_FFF1A4ED
  FFF1A472  6121              cmp     #2, r1
  FFF1A474  211A              bne.b   loc_FFF1A48E  ; XREF OUT: 0xFFF1A48E:loc_FFF1A48E
  FFF1A476  FB52E4DA0000      mov.l   #byte_DAE4, r5  ; XREF OUT: 0x0000DAE4:byte_DAE4
  FFF1A47C  F456              btst    #6, [r5].b
  FFF1A47E  FCDB52            scgeu.l r5
  FFF1A481  210D              bne.b   loc_FFF1A48E  ; XREF OUT: 0xFFF1A48E:loc_FFF1A48E
  FFF1A483  6631              mov.l   #3, r1
  FFF1A485  393C00            bsr.w   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
  FFF1A488  66A1              mov.l   #0Ah, r1
  FFF1A48A  054561FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
loc_FFF1A48E:
  ; XREF IN: 0xFFF1A474(Code_Near_Jump), 0xFFF1A481(Code_Near_Jump)
  FFF1A48E  FB32F0AA0000      mov.l   #byte_AAF0, r3  ; XREF OUT: 0x0000AAF0:byte_AAF0
  FFF1A494  4436              cmp     [r3], r6
  FFF1A496  2023              beq.b   loc_FFF1A4B9  ; XREF OUT: 0xFFF1A4B9:loc_FFF1A4B9
  FFF1A498  C336              mov.b   r6, [r3]
  FFF1A49A  6106              cmp     #0, r6
  FFF1A49C  201D              beq.b   loc_FFF1A4B9  ; XREF OUT: 0xFFF1A4B9:loc_FFF1A4B9
  FFF1A49E  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1A4A4  FB42B9AA0000      mov.l   #byte_AAB9, r4  ; XREF OUT: 0x0000AAB9:byte_AAB9
  FFF1A4AA  3C5B00            mov.b   #0, 0Bh[r5]
  FFF1A4AD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1A4B3  C5433501          mov.b   35h[r4], 1[r3]
  FFF1A4B7  F054              bset    #4, [r5].b
loc_FFF1A4B9:
  ; XREF IN: 0xFFF1A496(Code_Near_Jump), 0xFFF1A49C(Code_Near_Jump)
  FFF1A4B9  39FDFE            bsr.w   sub_FFF1A3B6  ; XREF OUT: 0xFFF1A3B6:sub_FFF1A3B6
  FFF1A4BC  7EB6              pop     r6
  FFF1A4BE  3848FF            bra.w   loc_FFF1A406  ; XREF OUT: 0xFFF1A406:loc_FFF1A406
; --- Chunk 0xFFF1A272..0xFFF1A328 ---
loc_FFF1A272:
  ; XREF IN: 0xFFF1A428(Code_Near_Jump)
  FFF1A272  6E6B              pushm   r6-r11
  FFF1A274  EF19              mov.l   r1, r9
  FFF1A276  058C4CFF          bsr.a   sub_FFF0EF02  ; XREF OUT: 0xFFF0EF02:sub_FFF0EF02
  FFF1A27A  FBB26E2D0000      mov.l   #byte_2D6E, r11  ; XREF OUT: 0x00002D6E:byte_2D6E
  FFF1A280  59B5A0            movu.b  0A0h[r11], r5
  FFF1A283  EF18              mov.l   r1, r8
  FFF1A285  6115              cmp     #1, r5
  FFF1A287  2023              beq.b   loc_FFF1A2AA  ; XREF OUT: 0xFFF1A2AA:loc_FFF1A2AA
  FFF1A289  FB126E2D0000      mov.l   #byte_2D6E, r1  ; XREF OUT: 0x00002D6E:byte_2D6E
  FFF1A28F  754335            mov.l   #35h, r3 ; '5'
  FFF1A292  6602              mov.l   #0, r2
  FFF1A294  7F88              sstr.b
  FFF1A296  6602              mov.l   #0, r2
  FFF1A298  C7B235            mov.b   r2, 35h[r11]
  FFF1A29B  FB12A42D0000      mov.l   #byte_2DA4, r1  ; XREF OUT: 0x00002DA4:byte_2DA4
  FFF1A2A1  75436A            mov.l   #6Ah, r3 ; 'j'
  FFF1A2A4  7F88              sstr.b
  FFF1A2A6  F9B4A001          mov.b   #1, 0A0h[r11]
loc_FFF1A2AA:
  ; XREF IN: 0xFFF1A287(Code_Near_Jump)
  FFF1A2AA  59B735            movu.b  35h[r11], r7
  FFF1A2AD  755812            cmp     #12h, r8
  FFF1A2B0  214B              bne.b   loc_FFF1A2FB  ; XREF OUT: 0xFFF1A2FB:loc_FFF1A2FB
  FFF1A2B2  EF75              mov.l   r7, r5
  FFF1A2B4  FB626E2D0000      mov.l   #byte_2D6E, r6  ; XREF OUT: 0x00002D6E:byte_2D6E
  FFF1A2BA  751535            mul     #35h, r5 ; '5'
  FFF1A2BD  754A35            mov.l   #35h, r10 ; '5'
  FFF1A2C0  4B56              add     r5, r6
  FFF1A2C2  EFA1              mov.l   r10, r1
  FFF1A2C4  EF63              mov.l   r6, r3
  FFF1A2C6  FB22A42D0000      mov.l   #byte_2DA4, r2  ; XREF OUT: 0x00002DA4:byte_2DA4
loc_FFF1A2CC:
  ; XREF IN: 0xFFF1A2D8(Code_Near_Jump)
  FFF1A2CC  5C25              movu.w  [r2], r5
  FFF1A2CE  FD3834            movu.b  [r3+], r4
  FFF1A2D1  4345              sub     r4, r5
  FFF1A2D3  FD2125            mov.w   r5, [r2+]
  FFF1A2D6  6011              sub     #1, r1
  FFF1A2D8  21F4              bne.b   loc_FFF1A2CC  ; XREF OUT: 0xFFF1A2CC:loc_FFF1A2CC
  FFF1A2DA  EF61              mov.l   r6, r1
  FFF1A2DC  754335            mov.l   #35h, r3 ; '5'
  FFF1A2DF  EF92              mov.l   r9, r2
  FFF1A2E1  7F8F              smovf
  FFF1A2E3  EFA2              mov.l   r10, r2
  FFF1A2E5  EF63              mov.l   r6, r3
  FFF1A2E7  FBF2A42D0000      mov.l   #byte_2DA4, r15  ; XREF OUT: 0x00002DA4:byte_2DA4
loc_FFF1A2ED:
  ; XREF IN: 0xFFF1A2F9(Code_Near_Jump)
  FFF1A2ED  5CF5              movu.w  [r15], r5
  FFF1A2EF  FD3834            movu.b  [r3+], r4
  FFF1A2F2  4B45              add     r4, r5
  FFF1A2F4  FD21F5            mov.w   r5, [r15+]
  FFF1A2F7  6012              sub     #1, r2
  FFF1A2F9  21F4              bne.b   loc_FFF1A2ED  ; XREF OUT: 0xFFF1A2ED:loc_FFF1A2ED
loc_FFF1A2FB:
  ; XREF IN: 0xFFF1A2B0(Code_Near_Jump)
  FFF1A2FB  6217              add     #1, r7
  FFF1A2FD  5B77              movu.b  r7, r7
  FFF1A2FF  6117              cmp     #1, r7
  FFF1A301  2904              blt.b   loc_FFF1A305  ; XREF OUT: 0xFFF1A305:loc_FFF1A305
  FFF1A303  6607              mov.l   #0, r7
loc_FFF1A305:
  ; XREF IN: 0xFFF1A301(Code_Near_Jump)
  FFF1A305  C7B735            mov.b   r7, 35h[r11]
  FFF1A308  FB124FAA0000      mov.l   #byte_AA4F, r1  ; XREF OUT: 0x0000AA4F:byte_AA4F
  FFF1A30E  754335            mov.l   #35h, r3 ; '5'
  FFF1A311  EF92              mov.l   r9, r2
  FFF1A313  7F8F              smovf
  FFF1A315  755812            cmp     #12h, r8
  FFF1A318  210D              bne.b   loc_FFF1A325  ; XREF OUT: 0xFFF1A325:loc_FFF1A325
  FFF1A31A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1A320  F054              bset    #4, [r5].b
  FFF1A322  3F6B06            rtsd    #18h, r6-r11
loc_FFF1A325:
  ; XREF IN: 0xFFF1A318(Code_Near_Jump)
  FFF1A325  3F6B06            rtsd    #18h, r6-r11
; --- Chunk 0xFFF1A406..0xFFF1A42C ---
loc_FFF1A406:
  ; XREF IN: 0xFFF1A4BE(Code_Near_Jump)
  FFF1A406  FB22F0AA0000      mov.l   #byte_AAF0, r2  ; XREF OUT: 0x0000AAF0:byte_AAF0
  FFF1A40C  5825              movu.b  [r2], r5
  FFF1A40E  6105              cmp     #0, r5
  FFF1A410  201B              beq.b   loc_FFF1A42B  ; XREF OUT: 0xFFF1A42B:loc_FFF1A42B
  FFF1A412  FB52B9AA0000      mov.l   #byte_AAB9, r5  ; XREF OUT: 0x0000AAB9:byte_AAB9
  FFF1A418  595335            movu.b  35h[r5], r3
  FFF1A41B  452301            cmp     1[r2], r3
  FFF1A41E  200D              beq.b   loc_FFF1A42B  ; XREF OUT: 0xFFF1A42B:loc_FFF1A42B
  FFF1A420  802B              mov.b   r3, 1[r2]
  FFF1A422  FB12B9AA0000      mov.l   #byte_AAB9, r1  ; XREF OUT: 0x0000AAB9:byte_AAB9
  FFF1A428  384AFE            bra.w   loc_FFF1A272  ; XREF OUT: 0xFFF1A272:loc_FFF1A272
loc_FFF1A42B:
  ; XREF IN: 0xFFF1A410(Code_Near_Jump), 0xFFF1A41E(Code_Near_Jump)
  FFF1A42B  02                rts
