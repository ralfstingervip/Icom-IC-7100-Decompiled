; ============================================================================
; Function: sub_FFF4D5EF
; Address:  0xFFF4D5EF - 0xFFF4D617 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CEC1 (sub_FFF4CEA3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4F97E (sub_FFF4F97E) [Code_Near_Call]
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
; ============================================================================

sub_FFF4D5EF:
  ; XREF IN: 0xFFF4CEC1(Code_Near_Call)
  FFF4D5EF  7EA6              push.l  r6
  FFF4D5F1  6040              sub     #4, sp
  FFF4D5F3  058B2300          bsr.a   sub_FFF4F97E  ; XREF OUT: 0xFFF4F97E:sub_FFF4F97E
  FFF4D5F7  E301              mov.l   r1, 4+var_4[sp]
  FFF4D5F9  5805              movu.b  4+var_4[sp], r5
  FFF4D5FB  6606              mov.l   #0, r6
  FFF4D5FD  6125              cmp     #2, r5
  FFF4D5FF  2113              bne.b   loc_FFF4D612  ; XREF OUT: 0xFFF4D612:loc_FFF4D612
  FFF4D601  394EFB            bsr.w   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF4D604  6101              cmp     #0, r1
  FFF4D606  200C              beq.b   loc_FFF4D612  ; XREF OUT: 0xFFF4D612:loc_FFF4D612
  FFF4D608  B809              movu.w  4+var_2[sp], r1
  FFF4D60A  3979FC            bsr.w   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF4D60D  6101              cmp     #0, r1
  FFF4D60F  13                beq.s   loc_FFF4D612  ; XREF OUT: 0xFFF4D612:loc_FFF4D612
  FFF4D610  6616              mov.l   #1, r6
loc_FFF4D612:
  ; XREF IN: 0xFFF4D5FF(Code_Near_Jump), 0xFFF4D606(Code_Near_Jump), 0xFFF4D60F(Code_Near_Jump)
  FFF4D612  EF61              mov.l   r6, r1
  FFF4D614  3F6602            rtsd    #8, r6-r6
