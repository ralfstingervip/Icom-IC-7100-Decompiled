; ============================================================================
; Function: sub_FFF4D54B
; Address:  0xFFF4D54B - 0xFFF4D576 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53440 (sub_FFF533BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
;   -> 0xFFF58E7A (sub_FFF58E7A) [Code_Near_Call]
; ============================================================================

sub_FFF4D54B:
  ; XREF IN: 0xFFF53440(Code_Near_Call)
  FFF4D54B  7EA6              push.l  r6
  FFF4D54D  6040              sub     #4, sp
  FFF4D54F  EF16              mov.l   r1, r6
  FFF4D551  5B21              movu.b  r2, r1
  FFF4D553  054B2500          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D557  E301              mov.l   r1, 4+var_4[sp]
  FFF4D559  5805              movu.b  4+var_4[sp], r5
  FFF4D55B  6125              cmp     #2, r5
  FFF4D55D  200E              beq.b   loc_FFF4D56B  ; XREF OUT: 0xFFF4D56B:loc_FFF4D56B
  FFF4D55F  EF61              mov.l   r6, r1
  FFF4D561  6683              mov.l   #8, r3
  FFF4D563  754220            mov.l   #20h, r2 ; ' '
  FFF4D566  7F88              sstr.b
  FFF4D568  3F6602            rtsd    #8, r6-r6
loc_FFF4D56B:
  ; XREF IN: 0xFFF4D55D(Code_Near_Jump)
  FFF4D56B  B80A              movu.w  4+var_2[sp], r2
  FFF4D56D  EF61              mov.l   r6, r1
  FFF4D56F  050BB900          bsr.a   sub_FFF58E7A  ; XREF OUT: 0xFFF58E7A:sub_FFF58E7A
  FFF4D573  3F6602            rtsd    #8, r6-r6
