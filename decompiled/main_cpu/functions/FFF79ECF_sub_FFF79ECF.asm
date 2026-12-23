; ============================================================================
; Function: sub_FFF79ECF
; Address:  0xFFF79ECF - 0xFFF79F05 (size=54 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF79E2E (sub_FFF79E2E) [Code_Near_Call]
; ============================================================================

sub_FFF79ECF:
  FFF79ECF  6E69              pushm   r6-r9
  FFF79ED1  EF19              mov.l   r1, r9
  FFF79ED3  EF21              mov.l   r2, r1
  FFF79ED5  EF47              mov.l   r4, r7
  FFF79ED7  EF38              mov.l   r3, r8
  FFF79ED9  EF26              mov.l   r2, r6
  FFF79EDB  3953FF            bsr.w   sub_FFF79E2E  ; XREF OUT: 0xFFF79E2E:sub_FFF79E2E
  FFF79EDE  6101              cmp     #0, r1
  FFF79EE0  18                bne.s   loc_FFF79EE8  ; XREF OUT: 0xFFF79EE8:loc_FFF79EE8
  FFF79EE1  FB1AFAB9          mov.l   #-4606h, r1
  FFF79EE5  3F6904            rtsd    #10h, r6-r9
loc_FFF79EE8:
  ; XREF IN: 0xFFF79EE0(Code_Near_Jump)
  FFF79EE8  A895              mov.l   8[r1], r5
  FFF79EEA  FB1AE7B9          mov.l   #-4619h, r1
  FFF79EEE  6105              cmp     #0, r5
  FFF79EF0  2012              beq.b   loc_FFF79F02  ; XREF OUT: 0xFFF79F02:loc_FFF79F02
  FFF79EF2  A90C              mov.l   arg_0[sp], r4
  FFF79EF4  7EA4              push.l  r4
  FFF79EF6  EF91              mov.l   r9, r1
  FFF79EF8  EF62              mov.l   r6, r2
  FFF79EFA  EF83              mov.l   r8, r3
  FFF79EFC  EF74              mov.l   r7, r4
  FFF79EFE  7F15              jsr     r5
  FFF79F00  6240              add     #4, sp
loc_FFF79F02:
  ; XREF IN: 0xFFF79EF0(Code_Near_Jump)
  FFF79F02  3F6904            rtsd    #10h, r6-r9
