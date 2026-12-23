; ============================================================================
; Function: sub_FFF1A79B
; Address:  0xFFF1A79B - 0xFFF1A89B (size=256 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0868F (sub_FFF0860D) [Code_Near_Call]
;   <- 0xFFF10CD4 (sub_FFF10C32) [Code_Near_Call]
;   <- 0xFFF1A732 (sub_FFF1A6AC) [Code_Near_Jump]
;   <- 0xFFF21295 (sub_FFF21262) [Code_Near_Call]
;   <- 0xFFF3AD19 (sub_FFF3AD03) [Code_Near_Call]
;   <- 0xFFF3CCD7 (sub_FFF3CCBF) [Code_Near_Call]
;   <- 0xFFF43526 (sub_FFF43507) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A62E (sub_FFF1A62E) [Code_Near_Call]
;   -> 0xFFF1A734 (sub_FFF1A734) [Code_Near_Call]
; ============================================================================

sub_FFF1A79B:
  ; XREF IN: 0xFFF0868F(Code_Near_Call), 0xFFF10CD4(Code_Near_Call), 0xFFF1A732(Code_Near_Jump), 0xFFF21295(Code_Near_Call), 0xFFF3AD19(Code_Near_Call), 0xFFF3CCD7(Code_Near_Call), 0xFFF43526(Code_Near_Call)
  FFF1A79B  6E6D              pushm   r6-r13
  FFF1A79D  6040              sub     #4, sp
  FFF1A79F  FBC2EAD50000      mov.l   #byte_D5EA, r12  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1A7A5  59C108            movu.b  8[r12], r1
  FFF1A7A8  F5C709            btst    #7, 9[r12].b
  FFF1A7AB  FCDB22            scgeu.l r2
  FFF1A7AE  64F1              and     #0Fh, r1
  FFF1A7B0  05D73CFF          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF1A7B4  FB7262340000      mov.l   #byte_3462, r7  ; XREF OUT: 0x00003462:byte_3462
  FFF1A7BA  EF1B              mov.l   r1, r11
  FFF1A7BC  5871              movu.b  [r7], r1
  FFF1A7BE  B87B              movu.w  2[r7], r3
  FFF1A7C0  59C608            movu.b  8[r12], r6
  FFF1A7C3  EFB2              mov.l   r11, r2
  FFF1A7C5  EF1D              mov.l   r1, r13
  FFF1A7C7  3967FE            bsr.w   sub_FFF1A62E  ; XREF OUT: 0xFFF1A62E:sub_FFF1A62E
  FFF1A7CA  6846              shlr    #4, r6
  FFF1A7CC  EF1A              mov.l   r1, r10
  FFF1A7CE  E30D              mov.l   r13, 4+var_4[sp]
  FFF1A7D0  611D              cmp     #1, r13
  FFF1A7D2  2119              bne.b   loc_FFF1A7EB  ; XREF OUT: 0xFFF1A7EB:loc_FFF1A7EB
  FFF1A7D4  5B66              movu.b  r6, r6
  FFF1A7D6  EFB4              mov.l   r11, r4
  FFF1A7D8  6C16              shll    #1, r6
  FFF1A7DA  6364              mul     #6, r4
  FFF1A7DC  FB3259C10000      mov.l   #byte_C159, r3  ; XREF OUT: 0x0000C159:byte_C159
  FFF1A7E2  4B46              add     r4, r6
  FFF1A7E4  4B63              add     r6, r3
  FFF1A7E6  883E              mov.b   1[r3], r6
  FFF1A7E8  CC37              mov.b   [r3], r7
  FFF1A7EA  0D                bra.s   loc_FFF1A7EF  ; XREF OUT: 0xFFF1A7EF:loc_FFF1A7EF
loc_FFF1A7EB:
  ; XREF IN: 0xFFF1A7D2(Code_Near_Jump)
  FFF1A7EB  6606              mov.l   #0, r6
  FFF1A7ED  EF67              mov.l   r6, r7
loc_FFF1A7EF:
  ; XREF IN: 0xFFF1A7EA(Code_Near_Jump)
  FFF1A7EF  FB8262340000      mov.l   #byte_3462, r8  ; XREF OUT: 0x00003462:byte_3462
  FFF1A7F5  D78A04            mov.w   r10, 8[r8]
  FFF1A7F8  C7870A            mov.b   r7, 0Ah[r8]
  FFF1A7FB  C7860B            mov.b   r6, 0Bh[r8]
  FFF1A7FE  5D8901            movu.w  2[r8], r9
  FFF1A801  6608              mov.l   #0, r8
  FFF1A803  610B              cmp     #0, r11
  FFF1A805  12                beq.s   loc_FFF1A80F  ; XREF OUT: 0xFFF1A80F:loc_FFF1A80F
  FFF1A806  611B              cmp     #1, r11
  FFF1A808  17                beq.s   loc_FFF1A80F  ; XREF OUT: 0xFFF1A80F:loc_FFF1A80F
  FFF1A809  612B              cmp     #2, r11
  FFF1A80B  14                beq.s   loc_FFF1A80F  ; XREF OUT: 0xFFF1A80F:loc_FFF1A80F
  FFF1A80C  613B              cmp     #3, r11
  FFF1A80E  19                bne.s   loc_FFF1A817  ; XREF OUT: 0xFFF1A817:loc_FFF1A817
loc_FFF1A80F:
  ; XREF IN: 0xFFF1A805(Code_Near_Jump), 0xFFF1A808(Code_Near_Jump), 0xFFF1A80B(Code_Near_Jump)
  FFF1A80F  7609F401          cmp     #1F4h, r9
  FFF1A813  2A04              bgt.b   loc_FFF1A817  ; XREF OUT: 0xFFF1A817:loc_FFF1A817
  FFF1A815  6618              mov.l   #1, r8
loc_FFF1A817:
  ; XREF IN: 0xFFF1A80E(Code_Near_Jump), 0xFFF1A813(Code_Near_Jump)
  FFF1A817  F5C707            btst    #7, 7[r12].b
  FFF1A81A  2118              bne.b   loc_FFF1A832  ; XREF OUT: 0xFFF1A832:loc_FFF1A832
  FFF1A81C  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1A822  F457              btst    #7, [r5].b
  FFF1A824  FCDB42            scgeu.l r4
  FFF1A827  7E04              not     r4
  FFF1A829  F456              btst    #6, [r5].b
  FFF1A82B  FCDB52            scgeu.l r5
  FFF1A82E  FC3354            tst     r5, r4
  FFF1A831  15                beq.s   loc_FFF1A836  ; XREF OUT: 0xFFF1A836:loc_FFF1A836
loc_FFF1A832:
  ; XREF IN: 0xFFF1A81A(Code_Near_Jump)
  FFF1A832  6606              mov.l   #0, r6
  FFF1A834  EF67              mov.l   r6, r7
loc_FFF1A836:
  ; XREF IN: 0xFFF1A831(Code_Near_Jump)
  FFF1A836  FBC262340000      mov.l   #byte_3462, r12  ; XREF OUT: 0x00003462:byte_3462
  FFF1A83C  C7C80C            mov.b   r8, 0Ch[r12]
  FFF1A83F  6040              sub     #4, sp
  FFF1A841  C306              mov.b   r6, 8+var_8[sp]
  FFF1A843  FB126E340000      mov.l   #byte_346E, r1  ; XREF OUT: 0x0000346E:byte_346E
  FFF1A849  EFA3              mov.l   r10, r3
  FFF1A84B  EF74              mov.l   r7, r4
  FFF1A84D  EF92              mov.l   r9, r2
  FFF1A84F  39E5FE            bsr.w   sub_FFF1A734  ; XREF OUT: 0xFFF1A734:sub_FFF1A734
  FFF1A852  6240              add     #4, sp
  FFF1A854  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF1A85A  59454D            movu.b  4Dh[r4], r5
  FFF1A85D  6105              cmp     #0, r5
  FFF1A85F  201D              beq.b   loc_FFF1A87C  ; XREF OUT: 0xFFF1A87C:loc_FFF1A87C
  FFF1A861  EC0F              mov.l   4+var_4[sp], r15
  FFF1A863  611F              cmp     #1, r15
  FFF1A865  1E                bne.s   loc_FFF1A86B  ; XREF OUT: 0xFFF1A86B:loc_FFF1A86B
  FFF1A866  FD7849F401        max     #1F4h, r9
loc_FFF1A86B:
  ; XREF IN: 0xFFF1A865(Code_Near_Jump)
  FFF1A86B  EFB2              mov.l   r11, r2
  FFF1A86D  EFD1              mov.l   r13, r1
  FFF1A86F  5F93              movu.w  r9, r3
  FFF1A871  39BDFD            bsr.w   sub_FFF1A62E  ; XREF OUT: 0xFFF1A62E:sub_FFF1A62E
  FFF1A874  6606              mov.l   #0, r6
  FFF1A876  EF1A              mov.l   r1, r10
  FFF1A878  EF67              mov.l   r6, r7
  FFF1A87A  EF68              mov.l   r6, r8
loc_FFF1A87C:
  ; XREF IN: 0xFFF1A85F(Code_Near_Jump)
  FFF1A87C  FBC262340000      mov.l   #byte_3462, r12  ; XREF OUT: 0x00003462:byte_3462
  FFF1A882  C7C81C            mov.b   r8, 1Ch[r12]
  FFF1A885  6040              sub     #4, sp
  FFF1A887  C306              mov.b   r6, 8+var_8[sp]
  FFF1A889  FB127E340000      mov.l   #byte_347E, r1  ; XREF OUT: 0x0000347E:byte_347E
  FFF1A88F  EFA3              mov.l   r10, r3
  FFF1A891  EF74              mov.l   r7, r4
  FFF1A893  5F92              movu.w  r9, r2
  FFF1A895  399FFE            bsr.w   sub_FFF1A734  ; XREF OUT: 0xFFF1A734:sub_FFF1A734
  FFF1A898  3F6D0A            rtsd    #28h, r6-r13
