; ============================================================================
; Function: sub_FFF4C401
; Address:  0xFFF4C401 - 0xFFF4C433 (size=50 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38526 (sub_FFF38522) [Code_Near_Call]
;   <- 0xFFF38552 (sub_FFF3854E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF4FA11 (sub_FFF4FA11) [Code_Near_Call]
;   -> 0xFFF4FA47 (sub_FFF4FA47) [Code_Near_Call]
; ============================================================================

sub_FFF4C401:
  ; XREF IN: 0xFFF38526(Code_Near_Call), 0xFFF38552(Code_Near_Call)
  FFF4C401  7EA6              push.l  r6
  FFF4C403  6040              sub     #4, sp
  FFF4C405  05D63500          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF4C409  E301              mov.l   r1, 4+var_4[sp]
  FFF4C40B  5805              movu.b  4+var_4[sp], r5
  FFF4C40D  6606              mov.l   #0, r6
  FFF4C40F  6105              cmp     #0, r5
  FFF4C411  1B                bne.s   loc_FFF4C414  ; XREF OUT: 0xFFF4C414:loc_FFF4C414
  FFF4C412  6616              mov.l   #1, r6
loc_FFF4C414:
  ; XREF IN: 0xFFF4C411(Code_Near_Jump)
  FFF4C414  05FD3500          bsr.a   sub_FFF4FA11  ; XREF OUT: 0xFFF4FA11:sub_FFF4FA11
  FFF4C418  E301              mov.l   r1, 4+var_4[sp]
  FFF4C41A  5805              movu.b  4+var_4[sp], r5
  FFF4C41C  6105              cmp     #0, r5
  FFF4C41E  1B                bne.s   loc_FFF4C421  ; XREF OUT: 0xFFF4C421:loc_FFF4C421
  FFF4C41F  6616              mov.l   #1, r6
loc_FFF4C421:
  ; XREF IN: 0xFFF4C41E(Code_Near_Jump)
  FFF4C421  05263600          bsr.a   sub_FFF4FA47  ; XREF OUT: 0xFFF4FA47:sub_FFF4FA47
  FFF4C425  E301              mov.l   r1, 4+var_4[sp]
  FFF4C427  5805              movu.b  4+var_4[sp], r5
  FFF4C429  6105              cmp     #0, r5
  FFF4C42B  1B                bne.s   loc_FFF4C42E  ; XREF OUT: 0xFFF4C42E:loc_FFF4C42E
  FFF4C42C  6616              mov.l   #1, r6
loc_FFF4C42E:
  ; XREF IN: 0xFFF4C42B(Code_Near_Jump)
  FFF4C42E  EF61              mov.l   r6, r1
  FFF4C430  3F6602            rtsd    #8, r6-r6
