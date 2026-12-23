; ============================================================================
; Function: sub_FFF0D6E7
; Address:  0xFFF0D6E7 - 0xFFF0D705 (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B664 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B8E0 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF0D6E7:
  ; XREF IN: 0xFFF1B664(Code_Near_Call), 0xFFF1B8E0(Code_Near_Call)
  FFF0D6E7  6040              sub     #4, sp
  FFF0D6E9  6605              mov.l   #0, r5
  FFF0D6EB  735185C301        add     #1C385h, r5, r1
  FFF0D6F0  6604              mov.l   #0, r4
  FFF0D6F2  EF02              mov.l   sp, r2
  FFF0D6F4  4341              sub     r4, r1
  FFF0D6F6  6613              mov.l   #1, r3
  FFF0D6F8  05B69E00          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D6FC  5805              movu.b  4+var_4[sp], r5
  FFF0D6FE  6125              cmp     #2, r5
  FFF0D700  FCDB11            scne.l  r1
  FFF0D703  6701              rtsd    #1
