; ============================================================================
; Function: sub_FFF2D54C
; Address:  0xFFF2D54C - 0xFFF2D617 (size=203 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2D881 (sub_FFF2D862) [Code_Near_Call]
;   <- 0xFFF2D8C4 (sub_FFF2D8AE) [Code_Near_Call]
;   <- 0xFFF2D90F (sub_FFF2D8EB) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
;   -> 0xFFF15698 (sub_FFF15698) [Code_Near_Call]
;   -> 0xFFF4A8A1 (sub_FFF4A8A1) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E9DE: '-----'
; ============================================================================

sub_FFF2D54C:
  ; XREF IN: 0xFFF2D881(Code_Near_Call), 0xFFF2D8C4(Code_Near_Call), 0xFFF2D90F(Code_Near_Call)
  FFF2D54C  6E68              pushm   r6-r8
  FFF2D54E  60C0              sub     #0Ch, sp
  FFF2D550  5B44              movu.b  r4, r4
  FFF2D552  EF37              mov.l   r3, r7
  FFF2D554  EF26              mov.l   r2, r6
  FFF2D556  EF18              mov.l   r1, r8
  FFF2D558  6104              cmp     #0, r4
  FFF2D55A  213B              bne.b   loc_FFF2D595  ; XREF OUT: 0xFFF2D595:loc_FFF2D595
  FFF2D55C  EC85              mov.l   [r8], r5
  FFF2D55E  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF2D564  210E              bne.b   loc_FFF2D572  ; XREF OUT: 0xFFF2D572:loc_FFF2D572
  FFF2D566  EF61              mov.l   r6, r1
  FFF2D568  6653              mov.l   #5, r3
  FFF2D56A  75422D            mov.l   #2Dh, r2 ; '-'
  FFF2D56D  7F88              sstr.b
  FFF2D56F  3F6806            rtsd    #18h, r6-r8
loc_FFF2D572:
  ; XREF IN: 0xFFF2D564(Code_Near_Jump)
  FFF2D572  F87400            mov.b   #0, [r7]
  FFF2D575  6105              cmp     #0, r5
  FFF2D577  2807              bge.b   loc_FFF2D57E  ; XREF OUT: 0xFFF2D57E:loc_FFF2D57E
  FFF2D579  7E15              neg     r5
  FFF2D57B  F87401            mov.b   #1, [r7]
loc_FFF2D57E:
  ; XREF IN: 0xFFF2D577(Code_Near_Jump)
  FFF2D57E  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2D584  59349B            movu.b  9Bh[r3], r4
  FFF2D587  6104              cmp     #0, r4
  FFF2D589  2167              bne.b   loc_FFF2D5F0  ; XREF OUT: 0xFFF2D5F0:loc_FFF2D5F0
  FFF2D58B  EF51              mov.l   r5, r1
  FFF2D58D  056ED301          bsr.a   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF2D591  EF15              mov.l   r1, r5
  FFF2D593  2E5D              bra.b   loc_FFF2D5F0  ; XREF OUT: 0xFFF2D5F0:loc_FFF2D5F0
loc_FFF2D595:
  ; XREF IN: 0xFFF2D55A(Code_Near_Jump)
  FFF2D595  FB22DEE9F9FF      mov.l   #asc_FFF9E9DE, r2; "-----"  ; XREF OUT: 0xFFF9E9DE:asc_FFF9E9DE
  FFF2D59B  6653              mov.l   #5, r3
  FFF2D59D  EF61              mov.l   r6, r1
  FFF2D59F  055CE004          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D5A3  6101              cmp     #0, r1
  FFF2D5A5  19                bne.s   loc_FFF2D5AE  ; XREF OUT: 0xFFF2D5AE:loc_FFF2D5AE
  FFF2D5A6  FB62FFFFFF7F      mov.l   #7FFFFFFFh, r6
  FFF2D5AC  2E3F              bra.b   loc_FFF2D5EB  ; XREF OUT: 0xFFF2D5EB:loc_FFF2D5EB
loc_FFF2D5AE:
  ; XREF IN: 0xFFF2D5A5(Code_Near_Jump)
  FFF2D5AE  3C0400            mov.b   #0, 0Ch+var_8[sp]
  FFF2D5B1  710105            add     #0Ch+var_7, sp, r1
  FFF2D5B4  6653              mov.l   #5, r3
  FFF2D5B6  EF62              mov.l   r6, r2
  FFF2D5B8  7F8F              smovf
  FFF2D5BA  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF2D5BD  710204            add     #0Ch+var_8, sp, r2
  FFF2D5C0  710101            add     #0Ch+var_B, sp, r1
  FFF2D5C3  6633              mov.l   #3, r3
  FFF2D5C5  0596D4FE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2D5C9  EF01              mov.l   sp, r1
  FFF2D5CB  05CAD3FE          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF2D5CF  EF15              mov.l   r1, r5
  FFF2D5D1  63A5              mul     #0Ah, r5
  FFF2D5D3  EF56              mov.l   r5, r6
  FFF2D5D5  05C380FE          bsr.a   sub_FFF15698  ; XREF OUT: 0xFFF15698:sub_FFF15698
  FFF2D5D9  6101              cmp     #0, r1
  FFF2D5DB  19                bne.s   loc_FFF2D5E4  ; XREF OUT: 0xFFF2D5E4:loc_FFF2D5E4
  FFF2D5DC  EF61              mov.l   r6, r1
  FFF2D5DE  05C3D201          bsr.a   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF2D5E2  EF16              mov.l   r1, r6
loc_FFF2D5E4:
  ; XREF IN: 0xFFF2D5DB(Code_Near_Jump)
  FFF2D5E4  5875              movu.b  [r7], r5
  FFF2D5E6  6115              cmp     #1, r5
  FFF2D5E8  1B                bne.s   loc_FFF2D5EB  ; XREF OUT: 0xFFF2D5EB:loc_FFF2D5EB
  FFF2D5E9  7E16              neg     r6
loc_FFF2D5EB:
  ; XREF IN: 0xFFF2D5AC(Code_Near_Jump), 0xFFF2D5E8(Code_Near_Jump)
  FFF2D5EB  E386              mov.l   r6, [r8]
  FFF2D5ED  3F6806            rtsd    #18h, r6-r8
loc_FFF2D5F0:
  ; XREF IN: 0xFFF2D589(Code_Near_Jump), 0xFFF2D593(Code_Near_Jump)
  FFF2D5F0  715205            add     #5, r5, r2
  FFF2D5F3  FD74820A          div     #0Ah, r2
  FFF2D5F7  EF01              mov.l   sp, r1
  FFF2D5F9  6643              mov.l   #4, r3
  FFF2D5FB  050FD4FE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2D5FF  710201            add     #0Ch+var_B, sp, r2
  FFF2D602  710104            add     #0Ch+var_8, sp, r1
  FFF2D605  6633              mov.l   #3, r3
  FFF2D607  056AD4FE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2D60B  710205            add     #0Ch+var_7, sp, r2
  FFF2D60E  6653              mov.l   #5, r3
  FFF2D610  EF61              mov.l   r6, r1
  FFF2D612  7F8F              smovf
  FFF2D614  3F6806            rtsd    #18h, r6-r8
