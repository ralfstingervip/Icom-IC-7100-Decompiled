; ============================================================================
; Function: sub_FFF75DEC
; Address:  0xFFF75DEC - 0xFFF75E4E (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF763D4 (sub_FFF763C8) [Code_Near_Call]
; ============================================================================

sub_FFF75DEC:
  ; XREF IN: 0xFFF763D4(Code_Near_Call)
  FFF75DEC  7EA6              push.l  r6
  FFF75DEE  EF4F              mov.l   r4, r15
  FFF75DF0  ED0E02            mov.l   arg_0[sp], r14
  FFF75DF3  7145FF            add     #-1, r4, r5
  FFF75DF6  EDE403            mov.l   0Ch[r14], r4
  FFF75DF9  FC335F            tst     r5, r15
  FFF75DFC  214B              bne.b   loc_FFF75E47  ; XREF OUT: 0xFFF75E47:loc_FFF75E47
  FFF75DFE  6615              mov.l   #1, r5
  FFF75E00  FD6245            shll    r4, r5
  FFF75E03  475F              cmp     r5, r15
  FFF75E05  2809              bge.b   loc_FFF75E0E  ; XREF OUT: 0xFFF75E0E:loc_FFF75E0E
  FFF75E07  FB1AFCB9          mov.l   #-4604h, r1
  FFF75E0B  3F6601            rtsd    #4, r6-r6
loc_FFF75E0E:
  ; XREF IN: 0xFFF75E05(Code_Near_Jump)
  FFF75E0E  A88E              mov.l   arg_4[sp], r6
  FFF75E10  EFF5              mov.l   r15, r5
  FFF75E12  FD6145            shar    r4, r5
  FFF75E15  E76F01            mov.l   r15, 4[r6]
  FFF75E18  A0E5              mov.l   r5, 8[r6]
  FFF75E1A  A0EB              mov.l   r3, 0Ch[r6]
  FFF75E1C  A16A              mov.l   r2, 14h[r6]
  FFF75E1E  6A82              shar    #8, r2
  FFF75E20  5B24              movu.b  r2, r4
  FFF75E22  FB52247FF8FF      mov.l   #byte_FFF87F24, r5; BE32 data -> 0xFFF87F44  ; XREF OUT: 0xFFF87F24:byte_FFF87F24
  FFF75E28  6C34              shll    #3, r4
  FFF75E2A  A161              mov.l   r1, 10h[r6]
  FFF75E2C  4B45              add     r4, r5
  FFF75E2E  E45606            mov.l   [r5], 18h[r6]
  FFF75E31  A8E9              mov.l   0Ch[r6], r1
  FFF75E33  EFF3              mov.l   r15, r3
  FFF75E35  6602              mov.l   #0, r2
  FFF75E37  7F88              sstr.b
  FFF75E39  F86600            mov.l   #0, [r6]
  FFF75E3C  ED0E02            mov.l   arg_0[sp], r14
  FFF75E3F  6601              mov.l   #0, r1
  FFF75E41  E76E07            mov.l   r14, 1Ch[r6]
  FFF75E44  3F6601            rtsd    #4, r6-r6
loc_FFF75E47:
  ; XREF IN: 0xFFF75DFC(Code_Near_Jump)
  FFF75E47  FB1AEAB9          mov.l   #-4616h, r1
  FFF75E4B  3F6601            rtsd    #4, r6-r6
