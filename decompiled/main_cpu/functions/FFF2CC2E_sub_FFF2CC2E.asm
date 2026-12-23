; ============================================================================
; Function: sub_FFF2CC2E
; Address:  0xFFF2CC2E - 0xFFF2CC3B (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2CCE4 (sub_FFF2CCBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Jump]
; ============================================================================

sub_FFF2CC2E:
  ; XREF IN: 0xFFF2CCE4(Code_Near_Call)
  FFF2CC2E  5B24              movu.b  r2, r4
  FFF2CC30  754363            mov.l   #63h, r3 ; 'c'
  FFF2CC33  6602              mov.l   #0, r2
  FFF2CC35  5B11              movu.b  r1, r1
  FFF2CC37  0432E1FE          bra.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
