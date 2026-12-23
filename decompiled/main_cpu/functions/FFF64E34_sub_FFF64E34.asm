; ============================================================================
; Function: sub_FFF64E34
; Address:  0xFFF64E34 - 0xFFF64E63 (size=47 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF64E34:
  FFF64E34  7EA6              push.l  r6
  FFF64E36  6080              sub     #8, sp
  FFF64E38  EF16              mov.l   r1, r6
  FFF64E3A  EF01              mov.l   sp, r1
  FFF64E3C  056E1700          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF64E40  75455C            mov.l   #5Ch, r5 ; '\'
  FFF64E43  FD2065            mov.b   r5, [r6+]
  FFF64E46  EF02              mov.l   sp, r2
  FFF64E48  6633              mov.l   #3, r3
  FFF64E4A  EF61              mov.l   r6, r1
  FFF64E4C  6266              add     #6, r6
  FFF64E4E  05845EFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64E52  710204            add     #8+var_4, sp, r2
  FFF64E55  6633              mov.l   #3, r3
  FFF64E57  EF61              mov.l   r6, r1
  FFF64E59  05795EFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64E5D  3C6600            mov.b   #0, 6[r6]
  FFF64E60  3F6603            rtsd    #0Ch, r6-r6
