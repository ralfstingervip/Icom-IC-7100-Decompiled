; ============================================================================
; Function: sub_FFF79F05
; Address:  0xFFF79F05 - 0xFFF79F3B (size=54 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF79E2E (sub_FFF79E2E) [Code_Near_Call]
; ============================================================================

sub_FFF79F05:
  FFF79F05  6E69              pushm   r6-r9
  FFF79F07  EF19              mov.l   r1, r9
  FFF79F09  EF21              mov.l   r2, r1
  FFF79F0B  EF47              mov.l   r4, r7
  FFF79F0D  EF38              mov.l   r3, r8
  FFF79F0F  EF26              mov.l   r2, r6
  FFF79F11  391DFF            bsr.w   sub_FFF79E2E  ; XREF OUT: 0xFFF79E2E:sub_FFF79E2E
  FFF79F14  6101              cmp     #0, r1
  FFF79F16  18                bne.s   loc_FFF79F1E  ; XREF OUT: 0xFFF79F1E:loc_FFF79F1E
  FFF79F17  FB1AFAB9          mov.l   #-4606h, r1
  FFF79F1B  3F6904            rtsd    #10h, r6-r9
loc_FFF79F1E:
  ; XREF IN: 0xFFF79F16(Code_Near_Jump)
  FFF79F1E  A89D              mov.l   0Ch[r1], r5
  FFF79F20  FB1AE7B9          mov.l   #-4619h, r1
  FFF79F24  6105              cmp     #0, r5
  FFF79F26  2012              beq.b   loc_FFF79F38  ; XREF OUT: 0xFFF79F38:loc_FFF79F38
  FFF79F28  A90C              mov.l   arg_0[sp], r4
  FFF79F2A  7EA4              push.l  r4
  FFF79F2C  EF91              mov.l   r9, r1
  FFF79F2E  EF62              mov.l   r6, r2
  FFF79F30  EF83              mov.l   r8, r3
  FFF79F32  EF74              mov.l   r7, r4
  FFF79F34  7F15              jsr     r5
  FFF79F36  6240              add     #4, sp
loc_FFF79F38:
  ; XREF IN: 0xFFF79F26(Code_Near_Jump)
  FFF79F38  3F6904            rtsd    #10h, r6-r9
