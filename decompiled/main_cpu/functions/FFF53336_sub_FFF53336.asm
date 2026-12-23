; ============================================================================
; Function: sub_FFF53336
; Address:  0xFFF53336 - 0xFFF533B5 (size=127 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38B4A (sub_FFF38B48) [Code_Near_Jump]
;   <- 0xFFF38B60 (sub_FFF38B4E) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF522D2 (sub_FFF522D2) [Code_Near_Call]
;   -> 0xFFF4D4E8 (sub_FFF4D4E8) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
;   -> 0xFFF57AB7 (sub_FFF57AB7) [Code_Near_Call]
;   -> 0xFFF51217 (sub_FFF51217) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF53336:
  ; XREF IN: 0xFFF38B4A(Code_Near_Jump), 0xFFF38B60(Code_Near_Call)
  FFF53336  7EA6              push.l  r6
  FFF53338  7100E8            add     #-18h, sp, sp
  FFF5333B  5B16              movu.b  r1, r6
  FFF5333D  0595EFFF          bsr.a   sub_FFF522D2  ; XREF OUT: 0xFFF522D2:sub_FFF522D2
  FFF53341  6101              cmp     #0, r1
  FFF53343  210E              bne.b   loc_FFF53351  ; XREF OUT: 0xFFF53351:loc_FFF53351
  FFF53345  6106              cmp     #0, r6
  FFF53347  2069              beq.b   loc_FFF533B0  ; XREF OUT: 0xFFF533B0:loc_FFF533B0
  FFF53349  6603              mov.l   #0, r3
  FFF5334B  6612              mov.l   #1, r2
  FFF5334D  6631              mov.l   #3, r1
  FFF5334F  2E1C              bra.b   loc_FFF5336B  ; XREF OUT: 0xFFF5336B:loc_FFF5336B
loc_FFF53351:
  ; XREF IN: 0xFFF53343(Code_Near_Jump)
  FFF53351  FB52E7EB0000      mov.l   #byte_EBE7, r5  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF53357  5851              movu.b  [r5], r1
  FFF53359  058FA1FF          bsr.a   sub_FFF4D4E8  ; XREF OUT: 0xFFF4D4E8:sub_FFF4D4E8
  FFF5335D  6111              cmp     #1, r1
  FFF5335F  2112              bne.b   loc_FFF53371  ; XREF OUT: 0xFFF53371:loc_FFF53371
  FFF53361  6106              cmp     #0, r6
  FFF53363  204D              beq.b   loc_FFF533B0  ; XREF OUT: 0xFFF533B0:loc_FFF533B0
  FFF53365  6603              mov.l   #0, r3
  FFF53367  6612              mov.l   #1, r2
  FFF53369  6621              mov.l   #2, r1
loc_FFF5336B:
  ; XREF IN: 0xFFF5334F(Code_Near_Jump)
  FFF5336B  0543DCFB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF5336F  2E41              bra.b   loc_FFF533B0  ; XREF OUT: 0xFFF533B0:loc_FFF533B0
loc_FFF53371:
  ; XREF IN: 0xFFF5335F(Code_Near_Jump)
  FFF53371  6106              cmp     #0, r6
  FFF53373  2038              beq.b   loc_FFF533AB  ; XREF OUT: 0xFFF533AB:loc_FFF533AB
  FFF53375  FB52E7EB0000      mov.l   #byte_EBE7, r5  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF5337B  5852              movu.b  [r5], r2
  FFF5337D  EF01              mov.l   sp, r1
  FFF5337F  0589A1FF          bsr.a   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF53383  EF02              mov.l   sp, r2
  FFF53385  710108            add     #18h+var_10, sp, r1
  FFF53388  052F4700          bsr.a   sub_FFF57AB7  ; XREF OUT: 0xFFF57AB7:sub_FFF57AB7
  FFF5338C  710110            add     #18h+var_8, sp, r1
  FFF5338F  710208            add     #18h+var_10, sp, r2
  FFF53392  6683              mov.l   #8, r3
  FFF53394  7F8F              smovf
  FFF53396  3C8747            mov.b   #47h, 18h+var_1[sp] ; 'G'
  FFF53399  710210            add     #18h+var_8, sp, r2
  FFF5339C  710108            add     #18h+var_10, sp, r1
  FFF5339F  6694              mov.l   #9, r4
  FFF533A1  6603              mov.l   #0, r3
  FFF533A3  0574DEFF          bsr.a   sub_FFF51217  ; XREF OUT: 0xFFF51217:sub_FFF51217
  FFF533A7  053740FE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF533AB:
  ; XREF IN: 0xFFF53373(Code_Near_Jump)
  FFF533AB  6611              mov.l   #1, r1
  FFF533AD  3F6607            rtsd    #1Ch, r6-r6
loc_FFF533B0:
  ; XREF IN: 0xFFF53347(Code_Near_Jump), 0xFFF53363(Code_Near_Jump), 0xFFF5336F(Code_Near_Jump)
  FFF533B0  6621              mov.l   #2, r1
  FFF533B2  3F6607            rtsd    #1Ch, r6-r6
