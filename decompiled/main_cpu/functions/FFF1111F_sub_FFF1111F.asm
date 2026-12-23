; ============================================================================
; Function: sub_FFF1111F
; Address:  0xFFF1111F - 0xFFF1117C (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23ABC (sub_FFF23B01) [Code_Near_Call]
; ============================================================================

sub_FFF1111F:
  ; XREF IN: 0xFFF23ABC(Code_Near_Call)
  FFF1111F  7EA6              push.l  r6
  FFF11121  6040              sub     #4, sp
  FFF11123  EF26              mov.l   r2, r6
  FFF11125  FB2210040000      mov.l   #byte_410, r2  ; XREF OUT: 0x00000410:byte_410
  FFF1112B  8029              mov.b   r1, 1[r2]
  FFF1112D  5B11              movu.b  r1, r1
  FFF1112F  6121              cmp     #2, r1
  FFF11131  FCFD2005          bmeq    #7, 5[r2].b
  FFF11135  6623              mov.l   #2, r3
  FFF11137  F80401            mov.b   #1, 4+var_4[sp]
  FFF1113A  F52605            btst    #6, 5[r2].b
  FFF1113D  2111              bne.b   loc_FFF1114E  ; XREF OUT: 0xFFF1114E:loc_FFF1114E
  FFF1113F  6101              cmp     #0, r1
  FFF11141  210D              bne.b   loc_FFF1114E  ; XREF OUT: 0xFFF1114E:loc_FFF1114E
  FFF11143  A8A5              mov.l   8[r2], r5
  FFF11145  6105              cmp     #0, r5
  FFF11147  2012              beq.b   loc_FFF11159  ; XREF OUT: 0xFFF11159:loc_FFF11159
  FFF11149  EF01              mov.l   sp, r1
  FFF1114B  7F15              jsr     r5
  FFF1114D  0A                bra.s   loc_FFF11157  ; XREF OUT: 0xFFF11157:loc_FFF11157
loc_FFF1114E:
  ; XREF IN: 0xFFF1113D(Code_Near_Jump), 0xFFF11141(Code_Near_Jump)
  FFF1114E  A8AD              mov.l   0Ch[r2], r5
  FFF11150  6105              cmp     #0, r5
  FFF11152  17                beq.s   loc_FFF11159  ; XREF OUT: 0xFFF11159:loc_FFF11159
  FFF11153  EF01              mov.l   sp, r1
  FFF11155  7F15              jsr     r5
loc_FFF11157:
  ; XREF IN: 0xFFF1114D(Code_Near_Jump)
  FFF11157  EF13              mov.l   r1, r3
loc_FFF11159:
  ; XREF IN: 0xFFF11147(Code_Near_Jump), 0xFFF11152(Code_Near_Jump)
  FFF11159  6113              cmp     #1, r3
  FFF1115B  201A              beq.b   loc_FFF11175  ; XREF OUT: 0xFFF11175:loc_FFF11175
  FFF1115D  6123              cmp     #2, r3
  FFF1115F  12                beq.s   loc_FFF11169  ; XREF OUT: 0xFFF11169:loc_FFF11169
  FFF11160  6143              cmp     #4, r3
  FFF11162  17                beq.s   loc_FFF11169  ; XREF OUT: 0xFFF11169:loc_FFF11169
  FFF11163  6153              cmp     #5, r3
  FFF11165  14                beq.s   loc_FFF11169  ; XREF OUT: 0xFFF11169:loc_FFF11169
  FFF11166  6133              cmp     #3, r3
  FFF11168  1A                bne.s   loc_FFF11172  ; XREF OUT: 0xFFF11172:loc_FFF11172
loc_FFF11169:
  ; XREF IN: 0xFFF1115F(Code_Near_Jump), 0xFFF11162(Code_Near_Jump), 0xFFF11165(Code_Near_Jump)
  FFF11169  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1116F  F054              bset    #4, [r5].b
  FFF11171  0C                bra.s   loc_FFF11175  ; XREF OUT: 0xFFF11175:loc_FFF11175
loc_FFF11172:
  ; XREF IN: 0xFFF11168(Code_Near_Jump)
  FFF11172  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF11175:
  ; XREF IN: 0xFFF1115B(Code_Near_Jump), 0xFFF11171(Code_Near_Jump)
  FFF11175  C363              mov.b   r3, [r6]
  FFF11177  5801              movu.b  4+var_4[sp], r1
  FFF11179  3F6602            rtsd    #8, r6-r6
