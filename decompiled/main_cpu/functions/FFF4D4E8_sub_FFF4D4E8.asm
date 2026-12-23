; ============================================================================
; Function: sub_FFF4D4E8
; Address:  0xFFF4D4E8 - 0xFFF4D508 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4CF34 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF532E2 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF53359 (sub_FFF53336) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
; ============================================================================

sub_FFF4D4E8:
  ; XREF IN: 0xFFF4CF34(Code_Near_Call), 0xFFF532E2(Code_Near_Call), 0xFFF53359(Code_Near_Call)
  FFF4D4E8  6040              sub     #4, sp
  FFF4D4EA  5B11              movu.b  r1, r1
  FFF4D4EC  05B22500          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D4F0  E301              mov.l   r1, 4+var_4[sp]
  FFF4D4F2  5805              movu.b  4+var_4[sp], r5
  FFF4D4F4  6125              cmp     #2, r5
  FFF4D4F6  200E              beq.b   loc_FFF4D504  ; XREF OUT: 0xFFF4D504:loc_FFF4D504
  FFF4D4F8  6115              cmp     #1, r5
  FFF4D4FA  1D                bne.s   loc_FFF4D4FF  ; XREF OUT: 0xFFF4D4FF:loc_FFF4D4FF
  FFF4D4FB  6621              mov.l   #2, r1
  FFF4D4FD  6701              rtsd    #1
loc_FFF4D4FF:
  ; XREF IN: 0xFFF4D4FA(Code_Near_Jump)
  FFF4D4FF  7541FF            mov.l   #-1, r1
  FFF4D502  6701              rtsd    #1
loc_FFF4D504:
  ; XREF IN: 0xFFF4D4F6(Code_Near_Jump)
  FFF4D504  6611              mov.l   #1, r1
  FFF4D506  6701              rtsd    #1
