; ============================================================================
; Function: sub_FFF2CCAF
; Address:  0xFFF2CCAF - 0xFFF2CCBC (size=13 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CD92 (sub_FFF2CD5F) [Code_Near_Call]
;   <- 0xFFF2CD9C (sub_FFF2CD5F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Jump]
; ============================================================================

sub_FFF2CCAF:
  ; XREF IN: 0xFFF2CD92(Code_Near_Call), 0xFFF2CD9C(Code_Near_Call)
  FFF2CCAF  5B24              movu.b  r2, r4
  FFF2CCB1  75433B            mov.l   #3Bh, r3 ; ';'
  FFF2CCB4  6602              mov.l   #0, r2
  FFF2CCB6  5B11              movu.b  r1, r1
  FFF2CCB8  04B1E0FE          bra.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
