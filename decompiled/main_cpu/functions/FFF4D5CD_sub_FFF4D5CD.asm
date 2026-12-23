; ============================================================================
; Function: sub_FFF4D5CD
; Address:  0xFFF4D5CD - 0xFFF4D5DE (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CEBA (sub_FFF4CEA3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F97E (sub_FFF4F97E) [Code_Near_Call]
; ============================================================================

sub_FFF4D5CD:
  ; XREF IN: 0xFFF4CEBA(Code_Near_Call)
  FFF4D5CD  6040              sub     #4, sp
  FFF4D5CF  05AF2300          bsr.a   sub_FFF4F97E  ; XREF OUT: 0xFFF4F97E:sub_FFF4F97E
  FFF4D5D3  E301              mov.l   r1, 4+var_4[sp]
  FFF4D5D5  5805              movu.b  4+var_4[sp], r5
  FFF4D5D7  6125              cmp     #2, r5
  FFF4D5D9  FCDB10            sceq.l  r1
  FFF4D5DC  6701              rtsd    #1
