; ============================================================================
; Function: sub_FFF4D4CD
; Address:  0xFFF4D4CD - 0xFFF4D4E8 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4CF6A (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF532F3 (sub_FFF532AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
; ============================================================================

sub_FFF4D4CD:
  ; XREF IN: 0xFFF4CF6A(Code_Near_Call), 0xFFF532F3(Code_Near_Call)
  FFF4D4CD  7EA6              push.l  r6
  FFF4D4CF  6040              sub     #4, sp
  FFF4D4D1  5B11              movu.b  r1, r1
  FFF4D4D3  05CB2500          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D4D7  E301              mov.l   r1, 4+var_4[sp]
  FFF4D4D9  5805              movu.b  4+var_4[sp], r5
  FFF4D4DB  7546FF            mov.l   #-1, r6
  FFF4D4DE  6115              cmp     #1, r5
  FFF4D4E0  1B                bne.s   loc_FFF4D4E3  ; XREF OUT: 0xFFF4D4E3:loc_FFF4D4E3
  FFF4D4E1  B80E              movu.w  4+var_2[sp], r6
loc_FFF4D4E3:
  ; XREF IN: 0xFFF4D4E0(Code_Near_Jump)
  FFF4D4E3  5B61              movu.b  r6, r1
  FFF4D4E5  3F6602            rtsd    #8, r6-r6
