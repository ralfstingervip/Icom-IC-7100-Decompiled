; ============================================================================
; Function: sub_FFF4D48E
; Address:  0xFFF4D48E - 0xFFF4D4AC (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3C823 (sub_FFF3C7F9) [Code_Near_Call]
;   <- 0xFFF3C90A (sub_FFF3C8E0) [Code_Near_Call]
;   <- 0xFFF532A3 (sub_FFF5329A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
; ============================================================================

sub_FFF4D48E:
  ; XREF IN: 0xFFF3C823(Code_Near_Call), 0xFFF3C90A(Code_Near_Call), 0xFFF532A3(Code_Near_Call)
  FFF4D48E  6040              sub     #4, sp
  FFF4D490  5B11              movu.b  r1, r1
  FFF4D492  050C2600          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D496  E301              mov.l   r1, 4+var_4[sp]
  FFF4D498  5805              movu.b  4+var_4[sp], r5
  FFF4D49A  6115              cmp     #1, r5
  FFF4D49C  200C              beq.b   loc_FFF4D4A8  ; XREF OUT: 0xFFF4D4A8:loc_FFF4D4A8
  FFF4D49E  6125              cmp     #2, r5
  FFF4D4A0  10                beq.s   loc_FFF4D4A8  ; XREF OUT: 0xFFF4D4A8:loc_FFF4D4A8
  FFF4D4A1  6135              cmp     #3, r5
  FFF4D4A3  15                beq.s   loc_FFF4D4A8  ; XREF OUT: 0xFFF4D4A8:loc_FFF4D4A8
  FFF4D4A4  6601              mov.l   #0, r1
  FFF4D4A6  6701              rtsd    #1
loc_FFF4D4A8:
  ; XREF IN: 0xFFF4D49C(Code_Near_Jump), 0xFFF4D4A0(Code_Near_Jump), 0xFFF4D4A3(Code_Near_Jump)
  FFF4D4A8  6611              mov.l   #1, r1
  FFF4D4AA  6701              rtsd    #1
