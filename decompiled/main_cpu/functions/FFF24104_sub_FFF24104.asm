; ============================================================================
; Function: sub_FFF24104
; Address:  0xFFF24104 - 0xFFF2416A (size=102 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF164FB (sub_FFF164FB) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
; ============================================================================

sub_FFF24104:
  ; XREF IN: 0xFFF7F9B4(Data_Offset)
  FFF24104  7EA6              push.l  r6
  FFF24106  FB1250050000      mov.l   #byte_550, r1  ; XREF OUT: 0x00000550:byte_550
  FFF2410C  591597            movu.b  97h[r1], r5
  FFF2410F  FB22FBAA0000      mov.l   #byte_AAFB, r2  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF24115  63E5              mul     #0Eh, r5
  FFF24117  4825              add     [r2], r5
  FFF24119  FB42E9ACF9FF      mov.l   #unk_FFF9ACE9, r4  ; XREF OUT: 0xFFF9ACE9:unk_FFF9ACE9
  FFF2411F  FEC546            movu.b  [r5, r4], r6
  FFF24122  7556FF            cmp     #-1, r6
  FFF24125  2028              beq.b   loc_FFF2414D  ; XREF OUT: 0xFFF2414D:loc_FFF2414D
  FFF24127  F914A902          mov.b   #2, 0A9h[r1]
  FFF2412B  05DD9C02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF2412F  EF61              mov.l   r6, r1
  FFF24131  05CA23FF          bsr.a   sub_FFF164FB  ; XREF OUT: 0xFFF164FB:sub_FFF164FB
  FFF24135  6111              cmp     #1, r1
  FFF24137  211E              bne.b   loc_FFF24155  ; XREF OUT: 0xFFF24155:loc_FFF24155
  FFF24139  6602              mov.l   #0, r2
  FFF2413B  FB12B240F2FF      mov.l   #sub_FFF240B2, r1  ; XREF OUT: 0xFFF240B2:sub_FFF240B2
  FFF24141  6614              mov.l   #1, r4
  FFF24143  EF23              mov.l   r2, r3
  FFF24145  390BAB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF24148  6621              mov.l   #2, r1
  FFF2414A  3F6601            rtsd    #4, r6-r6
loc_FFF2414D:
  ; XREF IN: 0xFFF24125(Code_Near_Jump)
  FFF2414D  393497            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF24150  6601              mov.l   #0, r1
  FFF24152  3F6601            rtsd    #4, r6-r6
loc_FFF24155:
  ; XREF IN: 0xFFF24137(Code_Near_Jump)
  FFF24155  FB22BF40F2FF      mov.l   #sub_FFF240BF, r2  ; XREF OUT: 0xFFF240BF:sub_FFF240BF
  FFF2415B  6604              mov.l   #0, r4
  FFF2415D  754325            mov.l   #25h, r3 ; '%'
  FFF24160  EF21              mov.l   r2, r1
  FFF24162  39EEAA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF24165  6611              mov.l   #1, r1
  FFF24167  3F6601            rtsd    #4, r6-r6
