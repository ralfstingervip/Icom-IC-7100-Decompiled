; ============================================================================
; Function: sub_FFF23153
; Address:  0xFFF23153 - 0xFFF23188 (size=53 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23153:
  ; XREF IN: 0xFFF7F55C(Data_Offset)
  FFF23153  7EA6              push.l  r6
  FFF23155  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF2315B  B04D              movu.b  1[r4], r5
  FFF2315D  6626              mov.l   #2, r6
  FFF2315F  6105              cmp     #0, r5
  FFF23161  2113              bne.b   loc_FFF23174  ; XREF OUT: 0xFFF23174:loc_FFF23174
  FFF23163  FB224931F2FF      mov.l   #sub_FFF23149, r2  ; XREF OUT: 0xFFF23149:sub_FFF23149
  FFF23169  EF21              mov.l   r2, r1
  FFF2316B  6616              mov.l   #1, r6
  FFF2316D  6604              mov.l   #0, r4
  FFF2316F  754325            mov.l   #25h, r3 ; '%'
  FFF23172  2E0E              bra.b   loc_FFF23180  ; XREF OUT: 0xFFF23180:loc_FFF23180
loc_FFF23174:
  ; XREF IN: 0xFFF23161(Code_Near_Jump)
  FFF23174  6602              mov.l   #0, r2
  FFF23176  EF23              mov.l   r2, r3
  FFF23178  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2317E  6614              mov.l   #1, r4
loc_FFF23180:
  ; XREF IN: 0xFFF23172(Code_Near_Jump)
  FFF23180  39D0BA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23183  EF61              mov.l   r6, r1
  FFF23185  3F6601            rtsd    #4, r6-r6
