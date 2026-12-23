; ============================================================================
; Function: sub_FFF0D4F9
; Address:  0xFFF0D4F9 - 0xFFF0D598 (size=159 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C344 (sub_FFF0C33E) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF52319 (sub_FFF52319) [Code_Near_Call]
;   -> 0xFFF1D658 (sub_FFF1D658) [Code_Near_Call]
;   -> 0xFFF0D4CA (sub_FFF0D4CA) [Code_Near_Call]
;   -> 0xFFF0D498 (sub_FFF0D498) [Code_Near_Call]
;   -> 0xFFF0D49E (sub_FFF0D49E) [Code_Near_Call]
;   -> 0xFFF0D4BC (sub_FFF0D4BC) [Code_Near_Call]
;   -> 0xFFF0D4A6 (sub_FFF0D4A6) [Code_Near_Call]
;   -> 0xFFF0D4AC (sub_FFF0D4AC) [Code_Near_Call]
;   -> 0xFFF0D4B4 (sub_FFF0D4B4) [Code_Near_Call]
;   -> 0xFFF05600 (sub_FFF05600) [Code_Near_Call]
;   -> 0xFFF0D4C2 (sub_FFF0D4C2) [Code_Near_Call]
; ============================================================================

sub_FFF0D4F9:
  ; XREF IN: 0xFFF0C344(Code_Near_Call)
  FFF0D4F9  6E67              pushm   r6-r7
  FFF0D4FB  5B16              movu.b  r1, r6
  FFF0D4FD  6605              mov.l   #0, r5
  FFF0D4FF  6106              cmp     #0, r6
  FFF0D501  210F              bne.b   loc_FFF0D510  ; XREF OUT: 0xFFF0D510:loc_FFF0D510
  FFF0D503  FB32C48A0000      mov.l   #byte_8AC4, r3  ; XREF OUT: 0x00008AC4:byte_8AC4
  FFF0D509  5834              movu.b  [r3], r4
  FFF0D50B  6104              cmp     #0, r4
  FFF0D50D  13                beq.s   loc_FFF0D510  ; XREF OUT: 0xFFF0D510:loc_FFF0D510
  FFF0D50E  6615              mov.l   #1, r5
loc_FFF0D510:
  ; XREF IN: 0xFFF0D501(Code_Near_Jump), 0xFFF0D50D(Code_Near_Jump)
  FFF0D510  EF57              mov.l   r5, r7
  FFF0D512  6105              cmp     #0, r5
  FFF0D514  15                beq.s   loc_FFF0D519  ; XREF OUT: 0xFFF0D519:loc_FFF0D519
  FFF0D515  05044E04          bsr.a   sub_FFF52319  ; XREF OUT: 0xFFF52319:sub_FFF52319
loc_FFF0D519:
  ; XREF IN: 0xFFF0D514(Code_Near_Jump)
  FFF0D519  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D51F  EF61              mov.l   r6, r1
  FFF0D521  F15812            bclr    #0, 12h[r5].b
  FFF0D524  05340101          bsr.a   sub_FFF1D658  ; XREF OUT: 0xFFF1D658:sub_FFF1D658
  FFF0D528  6111              cmp     #1, r1
  FFF0D52A  1D                bne.s   loc_FFF0D52F  ; XREF OUT: 0xFFF0D52F:loc_FFF0D52F
  FFF0D52B  6604              mov.l   #0, r4
  FFF0D52D  2E66              bra.b   loc_FFF0D593  ; XREF OUT: 0xFFF0D593:loc_FFF0D593
loc_FFF0D52F:
  ; XREF IN: 0xFFF0D52A(Code_Near_Jump)
  FFF0D52F  6121              cmp     #2, r1
  FFF0D531  1C                bne.s   loc_FFF0D535  ; XREF OUT: 0xFFF0D535:loc_FFF0D535
  FFF0D532  3998FF            bsr.w   sub_FFF0D4CA  ; XREF OUT: 0xFFF0D4CA:sub_FFF0D4CA
loc_FFF0D535:
  ; XREF IN: 0xFFF0D531(Code_Near_Jump)
  FFF0D535  6621              mov.l   #2, r1
  FFF0D537  3961FF            bsr.w   sub_FFF0D498  ; XREF OUT: 0xFFF0D498:sub_FFF0D498
  FFF0D53A  711400            add     #0, r1, r4
  FFF0D53D  12                beq.s   loc_FFF0D547  ; XREF OUT: 0xFFF0D547:loc_FFF0D547
  FFF0D53E  EF62              mov.l   r6, r2
  FFF0D540  EF41              mov.l   r4, r1
  FFF0D542  395CFF            bsr.w   sub_FFF0D49E  ; XREF OUT: 0xFFF0D49E:sub_FFF0D49E
  FFF0D545  EF14              mov.l   r1, r4
loc_FFF0D547:
  ; XREF IN: 0xFFF0D53D(Code_Near_Jump)
  FFF0D547  6101              cmp     #0, r1
  FFF0D549  10                beq.s   loc_FFF0D551  ; XREF OUT: 0xFFF0D551:loc_FFF0D551
  FFF0D54A  EF41              mov.l   r4, r1
  FFF0D54C  3970FF            bsr.w   sub_FFF0D4BC  ; XREF OUT: 0xFFF0D4BC:sub_FFF0D4BC
  FFF0D54F  EF14              mov.l   r1, r4
loc_FFF0D551:
  ; XREF IN: 0xFFF0D549(Code_Near_Jump)
  FFF0D551  6101              cmp     #0, r1
  FFF0D553  10                beq.s   loc_FFF0D55B  ; XREF OUT: 0xFFF0D55B:loc_FFF0D55B
  FFF0D554  EF41              mov.l   r4, r1
  FFF0D556  3950FF            bsr.w   sub_FFF0D4A6  ; XREF OUT: 0xFFF0D4A6:sub_FFF0D4A6
  FFF0D559  EF14              mov.l   r1, r4
loc_FFF0D55B:
  ; XREF IN: 0xFFF0D553(Code_Near_Jump)
  FFF0D55B  6101              cmp     #0, r1
  FFF0D55D  12                beq.s   loc_FFF0D567  ; XREF OUT: 0xFFF0D567:loc_FFF0D567
  FFF0D55E  EF62              mov.l   r6, r2
  FFF0D560  EF41              mov.l   r4, r1
  FFF0D562  394AFF            bsr.w   sub_FFF0D4AC  ; XREF OUT: 0xFFF0D4AC:sub_FFF0D4AC
  FFF0D565  EF14              mov.l   r1, r4
loc_FFF0D567:
  ; XREF IN: 0xFFF0D55D(Code_Near_Jump)
  FFF0D567  6101              cmp     #0, r1
  FFF0D569  12                beq.s   loc_FFF0D573  ; XREF OUT: 0xFFF0D573:loc_FFF0D573
  FFF0D56A  EF62              mov.l   r6, r2
  FFF0D56C  EF41              mov.l   r4, r1
  FFF0D56E  3946FF            bsr.w   sub_FFF0D4B4  ; XREF OUT: 0xFFF0D4B4:sub_FFF0D4B4
  FFF0D571  EF14              mov.l   r1, r4
loc_FFF0D573:
  ; XREF IN: 0xFFF0D569(Code_Near_Jump)
  FFF0D573  6101              cmp     #0, r1
  FFF0D575  2012              beq.b   loc_FFF0D587  ; XREF OUT: 0xFFF0D587:loc_FFF0D587
  FFF0D577  FB52CB8A0000      mov.l   #byte_8ACB, r5  ; XREF OUT: 0x00008ACB:byte_8ACB
  FFF0D57D  5852              movu.b  [r5], r2
  FFF0D57F  EF41              mov.l   r4, r1
  FFF0D581  057F80FF          bsr.a   sub_FFF05600  ; XREF OUT: 0xFFF05600:sub_FFF05600
  FFF0D585  EF14              mov.l   r1, r4
loc_FFF0D587:
  ; XREF IN: 0xFFF0D575(Code_Near_Jump)
  FFF0D587  6101              cmp     #0, r1
  FFF0D589  12                beq.s   loc_FFF0D593  ; XREF OUT: 0xFFF0D593:loc_FFF0D593
  FFF0D58A  EF72              mov.l   r7, r2
  FFF0D58C  EF41              mov.l   r4, r1
  FFF0D58E  3934FF            bsr.w   sub_FFF0D4C2  ; XREF OUT: 0xFFF0D4C2:sub_FFF0D4C2
  FFF0D591  EF14              mov.l   r1, r4
loc_FFF0D593:
  ; XREF IN: 0xFFF0D52D(Code_Near_Jump), 0xFFF0D589(Code_Near_Jump)
  FFF0D593  EF41              mov.l   r4, r1
  FFF0D595  3F6702            rtsd    #8, r6-r7
