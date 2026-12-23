; ============================================================================
; Function: sub_FFF4D5BC
; Address:  0xFFF4D5BC - 0xFFF4D5CD (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CEB0 (sub_FFF4CEA3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F97E (sub_FFF4F97E) [Code_Near_Call]
; ============================================================================

sub_FFF4D5BC:
  ; XREF IN: 0xFFF4CEB0(Code_Near_Call)
  FFF4D5BC  6040              sub     #4, sp
  FFF4D5BE  05C02300          bsr.a   sub_FFF4F97E  ; XREF OUT: 0xFFF4F97E:sub_FFF4F97E
  FFF4D5C2  E301              mov.l   r1, 4+var_4[sp]
  FFF4D5C4  5805              movu.b  4+var_4[sp], r5
  FFF4D5C6  6105              cmp     #0, r5
  FFF4D5C8  FCDB10            sceq.l  r1
  FFF4D5CB  6701              rtsd    #1
