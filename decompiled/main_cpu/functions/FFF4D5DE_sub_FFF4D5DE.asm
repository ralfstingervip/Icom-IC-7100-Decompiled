; ============================================================================
; Function: sub_FFF4D5DE
; Address:  0xFFF4D5DE - 0xFFF4D5EF (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CEE9 (sub_FFF4CEA3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F97E (sub_FFF4F97E) [Code_Near_Call]
; ============================================================================

sub_FFF4D5DE:
  ; XREF IN: 0xFFF4CEE9(Code_Near_Call)
  FFF4D5DE  6040              sub     #4, sp
  FFF4D5E0  059E2300          bsr.a   sub_FFF4F97E  ; XREF OUT: 0xFFF4F97E:sub_FFF4F97E
  FFF4D5E4  E301              mov.l   r1, 4+var_4[sp]
  FFF4D5E6  5805              movu.b  4+var_4[sp], r5
  FFF4D5E8  6115              cmp     #1, r5
  FFF4D5EA  FCDB10            sceq.l  r1
  FFF4D5ED  6701              rtsd    #1
