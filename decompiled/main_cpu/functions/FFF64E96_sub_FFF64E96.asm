; ============================================================================
; Function: sub_FFF64E96
; Address:  0xFFF64E96 - 0xFFF64ED7 (size=65 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF64E96:
  FFF64E96  7EA6              push.l  r6
  FFF64E98  6080              sub     #8, sp
  FFF64E9A  EF16              mov.l   r1, r6
  FFF64E9C  EF01              mov.l   sp, r1
  FFF64E9E  050C1700          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF64EA2  75455C            mov.l   #5Ch, r5 ; '\'
  FFF64EA5  FD2065            mov.b   r5, [r6+]
  FFF64EA8  754532            mov.l   #32h, r5 ; '2'
  FFF64EAB  FD2065            mov.b   r5, [r6+]
  FFF64EAE  754530            mov.l   #30h, r5 ; '0'
  FFF64EB1  FD2065            mov.b   r5, [r6+]
  FFF64EB4  EF02              mov.l   sp, r2
  FFF64EB6  6633              mov.l   #3, r3
  FFF64EB8  EF61              mov.l   r6, r1
  FFF64EBA  05185EFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64EBE  6266              add     #6, r6
  FFF64EC0  75455F            mov.l   #5Fh, r5 ; '_'
  FFF64EC3  FD2065            mov.b   r5, [r6+]
  FFF64EC6  710204            add     #8+var_4, sp, r2
  FFF64EC9  6633              mov.l   #3, r3
  FFF64ECB  EF61              mov.l   r6, r1
  FFF64ECD  05055EFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64ED1  3C6600            mov.b   #0, 6[r6]
  FFF64ED4  3F6603            rtsd    #0Ch, r6-r6
