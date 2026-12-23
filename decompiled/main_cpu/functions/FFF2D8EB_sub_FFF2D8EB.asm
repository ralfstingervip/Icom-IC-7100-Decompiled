; ============================================================================
; Function: sub_FFF2D8EB
; Address:  0xFFF2D8EB - 0xFFF2D924 (size=57 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2D54C (sub_FFF2D54C) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D8EB:
  ; XREF IN: 0xFFF85D48(Data_Offset)
  FFF2D8EB  7EA6              push.l  r6
  FFF2D8ED  6080              sub     #8, sp
  FFF2D8EF  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D8F5  5855              movu.b  [r5], r5
  FFF2D8F7  EF12              mov.l   r1, r2
  FFF2D8F9  E303              mov.l   r3, 8+var_8[sp]
  FFF2D8FB  C303              mov.b   r3, 8+var_8[sp]
  FFF2D8FD  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D903  751524            mul     #24h, r5 ; '$'
  FFF2D906  EF03              mov.l   sp, r3
  FFF2D908  710104            add     #8+var_4, sp, r1
  FFF2D90B  6614              mov.l   #1, r4
  FFF2D90D  4B56              add     r5, r6
  FFF2D90F  393DFC            bsr.w   sub_FFF2D54C  ; XREF OUT: 0xFFF2D54C:sub_FFF2D54C
  FFF2D912  EC64              mov.l   [r6], r4
  FFF2D914  A80B              mov.l   8+var_4[sp], r3
  FFF2D916  068443            cmp     [r4].l, r3
  FFF2D919  16                beq.s   loc_FFF2D91F  ; XREF OUT: 0xFFF2D91F:loc_FFF2D91F
  FFF2D91A  E343              mov.l   r3, [r4]
  FFF2D91C  391BF7            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D91F:
  ; XREF IN: 0xFFF2D919(Code_Near_Jump)
  FFF2D91F  6611              mov.l   #1, r1
  FFF2D921  3F6603            rtsd    #0Ch, r6-r6
