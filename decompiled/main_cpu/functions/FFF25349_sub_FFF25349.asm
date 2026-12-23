; ============================================================================
; Function: sub_FFF25349
; Address:  0xFFF25349 - 0xFFF253A1 (size=88 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF253D8 (sub_FFF253A1) [Code_Near_Call]
;   <- 0xFFF257BB (sub_FFF2571E) [Code_Near_Call]
;   <- 0xFFF268B7 (sub_FFF2688F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; ============================================================================

sub_FFF25349:
  ; XREF IN: 0xFFF253D8(Code_Near_Call), 0xFFF257BB(Code_Near_Call), 0xFFF268B7(Code_Near_Jump)
  FFF25349  6E68              pushm   r6-r8
  FFF2534B  6040              sub     #4, sp
  FFF2534D  EF17              mov.l   r1, r7
  FFF2534F  DF21              mov.w   r2, r1
  FFF25351  EF48              mov.l   r4, r8
  FFF25353  6101              cmp     #0, r1
  FFF25355  1E                bne.s   loc_FFF2535B  ; XREF OUT: 0xFFF2535B:loc_FFF2535B
  FFF25356  F87420            mov.b   #20h, [r7] ; ' '
  FFF25359  2E0F              bra.b   loc_FFF25368  ; XREF OUT: 0xFFF25368:loc_FFF25368
loc_FFF2535B:
  ; XREF IN: 0xFFF25355(Code_Near_Jump)
  FFF2535B  6101              cmp     #0, r1
  FFF2535D  2B06              ble.b   loc_FFF25363  ; XREF OUT: 0xFFF25363:loc_FFF25363
  FFF2535F  F8742B            mov.b   #2Bh, [r7] ; '+'
  FFF25362  0E                bra.s   loc_FFF25368  ; XREF OUT: 0xFFF25368:loc_FFF25368
loc_FFF25363:
  ; XREF IN: 0xFFF2535D(Code_Near_Jump)
  FFF25363  F8742D            mov.b   #2Dh, [r7] ; '-'
  FFF25366  7E11              neg     r1
loc_FFF25368:
  ; XREF IN: 0xFFF25359(Code_Near_Jump), 0xFFF25362(Code_Near_Jump)
  FFF25368  EF12              mov.l   r1, r2
  FFF2536A  EF01              mov.l   sp, r1
  FFF2536C  5F22              movu.w  r2, r2
  FFF2536E  713602            add     #2, r3, r6
  FFF25371  057156FF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF25375  6040              sub     #4, sp
  FFF25377  6614              mov.l   #1, r4
  FFF25379  3C0206            mov.b   #6, 8+var_6[sp]
  FFF2537C  3C0101            mov.b   #1, 8+var_7[sp]
  FFF2537F  C306              mov.b   r6, 8+var_8[sp]
  FFF25381  717201            add     #1, r7, r2
  FFF25384  710104            add     #8+var_4, sp, r1
  FFF25387  EF43              mov.l   r4, r3
  FFF25389  39BBFC            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF2538C  6240              add     #4, sp
  FFF2538E  5B88              movu.b  r8, r8
  FFF25390  716503            add     #3, r6, r5
  FFF25393  6108              cmp     #0, r8
  FFF25395  11                beq.s   loc_FFF2539E  ; XREF OUT: 0xFFF2539E:loc_FFF2539E
  FFF25396  75446B            mov.l   #6Bh, r4 ; 'k'
  FFF25399  5B55              movu.b  r5, r5
  FFF2539B  FE0574            mov.b   r4, [r5, r7]
loc_FFF2539E:
  ; XREF IN: 0xFFF25395(Code_Near_Jump)
  FFF2539E  3F6804            rtsd    #10h, r6-r8
