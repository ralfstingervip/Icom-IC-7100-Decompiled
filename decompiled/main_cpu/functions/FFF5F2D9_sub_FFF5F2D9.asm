; ============================================================================
; Function: sub_FFF5F2D9
; Address:  0xFFF5F2D9 - 0xFFF5F3B9 (size=224 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F741 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5EF90 (sub_FFF5EF90) [Code_Near_Call]
;   -> 0xFFF5E772 (sub_FFF5E772) [Code_Near_Call]
;   -> 0xFFF64ADB (sub_FFF64ADB) [Code_Near_Call]
;   -> 0xFFF64AAD (sub_FFF64AAD) [Code_Near_Call]
;   -> 0xFFF6D8A4 (sub_FFF6D8A4) [Code_Near_Call]
;   -> 0xFFF6EC13 (sub_FFF6EC13) [Code_Near_Call]
;   -> 0xFFF6FE3F (sub_FFF6FE3F) [Code_Near_Call]
;   -> 0xFFF5F01A (sub_FFF5F01A) [Code_Near_Call]
;   -> 0xFFF5F1C9 (sub_FFF5F1C9) [Code_Near_Call]
; ============================================================================

sub_FFF5F2D9:
  ; XREF IN: 0xFFF5F741(Code_Near_Call)
  FFF5F2D9  6E69              pushm   r6-r9
  FFF5F2DB  39B5FC            bsr.w   sub_FFF5EF90  ; XREF OUT: 0xFFF5EF90:sub_FFF5EF90
  FFF5F2DE  EF15              mov.l   r1, r5
  FFF5F2E0  6101              cmp     #0, r1
  FFF5F2E2  3BCC00            bne.w   loc_FFF5F3AE  ; XREF OUT: 0xFFF5F3AE:loc_FFF5F3AE
  FFF5F2E5  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF5F2EB  F84400            mov.b   #0, [r4]
  FFF5F2EE  3984F4            bsr.w   sub_FFF5E772  ; XREF OUT: 0xFFF5E772:sub_FFF5E772
  FFF5F2F1  6615              mov.l   #1, r5
  FFF5F2F3  FB421D160100      mov.l   #byte_1161D, r4  ; XREF OUT: 0x0001161D:byte_1161D
  FFF5F2F9  C345              mov.b   r5, [r4]
  FFF5F2FB  FB421E160100      mov.l   #byte_1161E, r4  ; XREF OUT: 0x0001161E:byte_1161E
  FFF5F301  C345              mov.b   r5, [r4]
  FFF5F303  FB421F160100      mov.l   #byte_1161F, r4  ; XREF OUT: 0x0001161F:byte_1161F
  FFF5F309  C345              mov.b   r5, [r4]
  FFF5F30B  FB4220160100      mov.l   #byte_11620, r4  ; XREF OUT: 0x00011620:byte_11620
  FFF5F311  C345              mov.b   r5, [r4]
  FFF5F313  6601              mov.l   #0, r1
  FFF5F315  FB42BD200100      mov.l   #byte_120BD, r4  ; XREF OUT: 0x000120BD:byte_120BD
  FFF5F31B  C341              mov.b   r1, [r4]
  FFF5F31D  FB4283270100      mov.l   #byte_12783, r4  ; XREF OUT: 0x00012783:byte_12783
  FFF5F323  C341              mov.b   r1, [r4]
  FFF5F325  FB429D2B0100      mov.l   #byte_12B9D, r4  ; XREF OUT: 0x00012B9D:byte_12B9D
  FFF5F32B  C341              mov.b   r1, [r4]
  FFF5F32D  05AE5700          bsr.a   sub_FFF64ADB  ; XREF OUT: 0xFFF64ADB:sub_FFF64ADB
  FFF5F331  6601              mov.l   #0, r1
  FFF5F333  057A5700          bsr.a   sub_FFF64AAD  ; XREF OUT: 0xFFF64AAD:sub_FFF64AAD
  FFF5F337  FB42A7160100      mov.l   #byte_116A7, r4  ; XREF OUT: 0x000116A7:byte_116A7
  FFF5F33D  F84400            mov.b   #0, [r4]
  FFF5F340  0564E500          bsr.a   sub_FFF6D8A4  ; XREF OUT: 0xFFF6D8A4:sub_FFF6D8A4
  FFF5F344  05CFF800          bsr.a   sub_FFF6EC13  ; XREF OUT: 0xFFF6EC13:sub_FFF6EC13
  FFF5F348  05F70A01          bsr.a   sub_FFF6FE3F  ; XREF OUT: 0xFFF6FE3F:sub_FFF6FE3F
  FFF5F34C  6607              mov.l   #0, r7
  FFF5F34E  EF75              mov.l   r7, r5
  FFF5F350  FB62A8170000      mov.l   #byte_17A8, r6  ; XREF OUT: 0x000017A8:byte_17A8
  FFF5F356  716901            add     #1, r6, r9
  FFF5F359  6648              mov.l   #4, r8
loc_FFF5F35B:
  ; XREF IN: 0xFFF5F376(Code_Near_Jump)
  FFF5F35B  C365              mov.b   r5, [r6]
  FFF5F35D  FF2197            add     r9, r7, r1
  FFF5F360  754310            mov.l   #10h, r3
  FFF5F363  754220            mov.l   #20h, r2 ; ' '
  FFF5F366  7F88              sstr.b
  FFF5F368  6605              mov.l   #0, r5
  FFF5F36A  846D              mov.b   r5, 11h[r6]
  FFF5F36C  84E5              mov.b   r5, 12h[r6]
  FFF5F36E  717718            add     #18h, r7, r7
  FFF5F371  716618            add     #18h, r6, r6
  FFF5F374  6018              sub     #1, r8
  FFF5F376  21E5              bne.b   loc_FFF5F35B  ; XREF OUT: 0xFFF5F35B:loc_FFF5F35B
  FFF5F378  6601              mov.l   #0, r1
  FFF5F37A  39A0FC            bsr.w   sub_FFF5F01A  ; XREF OUT: 0xFFF5F01A:sub_FFF5F01A
  FFF5F37D  FB4289160100      mov.l   #byte_11689, r4  ; XREF OUT: 0x00011689:byte_11689
  FFF5F383  F84401            mov.b   #1, [r4]
  FFF5F386  6601              mov.l   #0, r1
  FFF5F388  FB42C4140000      mov.l   #byte_14C4, r4  ; XREF OUT: 0x000014C4:byte_14C4
  FFF5F38E  E341              mov.l   r1, [r4]
  FFF5F390  FB42C8140000      mov.l   #byte_14C8, r4  ; XREF OUT: 0x000014C8:byte_14C8
  FFF5F396  E341              mov.l   r1, [r4]
  FFF5F398  3931FE            bsr.w   sub_FFF5F1C9  ; XREF OUT: 0xFFF5F1C9:sub_FFF5F1C9
  FFF5F39B  6611              mov.l   #1, r1
  FFF5F39D  392CFE            bsr.w   sub_FFF5F1C9  ; XREF OUT: 0xFFF5F1C9:sub_FFF5F1C9
  FFF5F3A0  6621              mov.l   #2, r1
  FFF5F3A2  3927FE            bsr.w   sub_FFF5F1C9  ; XREF OUT: 0xFFF5F1C9:sub_FFF5F1C9
  FFF5F3A5  EF15              mov.l   r1, r5
  FFF5F3A7  7501FB            cmp     #-5, r1
  FFF5F3AA  1C                bne.s   loc_FFF5F3AE  ; XREF OUT: 0xFFF5F3AE:loc_FFF5F3AE
  FFF5F3AB  6605              mov.l   #0, r5
  FFF5F3AD  0F                bra.s   loc_FFF5F3B4  ; XREF OUT: 0xFFF5F3B4:loc_FFF5F3B4
loc_FFF5F3AE:
  ; XREF IN: 0xFFF5F2E2(Code_Near_Jump), 0xFFF5F3AA(Code_Near_Jump)
  FFF5F3AE  6105              cmp     #0, r5
  FFF5F3B0  14                beq.s   loc_FFF5F3B4  ; XREF OUT: 0xFFF5F3B4:loc_FFF5F3B4
  FFF5F3B1  FB56EE            mov.l   #-12h, r5
loc_FFF5F3B4:
  ; XREF IN: 0xFFF5F3AD(Code_Near_Jump), 0xFFF5F3B0(Code_Near_Jump)
  FFF5F3B4  EF51              mov.l   r5, r1
  FFF5F3B6  3F6904            rtsd    #10h, r6-r9
