; ============================================================================
; Function: sub_FFF2D758
; Address:  0xFFF2D758 - 0xFFF2D791 (size=57 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2D4F9 (sub_FFF2D4F9) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D758:
  ; XREF IN: 0xFFF85BE0(Data_Offset)
  FFF2D758  7EA6              push.l  r6
  FFF2D75A  6080              sub     #8, sp
  FFF2D75C  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D762  5855              movu.b  [r5], r5
  FFF2D764  EF12              mov.l   r1, r2
  FFF2D766  E303              mov.l   r3, 8+var_8[sp]
  FFF2D768  C303              mov.b   r3, 8+var_8[sp]
  FFF2D76A  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D770  751524            mul     #24h, r5 ; '$'
  FFF2D773  EF03              mov.l   sp, r3
  FFF2D775  710104            add     #8+var_4, sp, r1
  FFF2D778  6614              mov.l   #1, r4
  FFF2D77A  4B56              add     r5, r6
  FFF2D77C  397DFD            bsr.w   sub_FFF2D4F9  ; XREF OUT: 0xFFF2D4F9:sub_FFF2D4F9
  FFF2D77F  EC64              mov.l   [r6], r4
  FFF2D781  9883              mov.w   8+var_4[sp], r3
  FFF2D783  064443            cmp     [r4].w, r3
  FFF2D786  16                beq.s   loc_FFF2D78C  ; XREF OUT: 0xFFF2D78C:loc_FFF2D78C
  FFF2D787  D343              mov.w   r3, [r4]
  FFF2D789  39AEF8            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D78C:
  ; XREF IN: 0xFFF2D786(Code_Near_Jump)
  FFF2D78C  6611              mov.l   #1, r1
  FFF2D78E  3F6603            rtsd    #0Ch, r6-r6
