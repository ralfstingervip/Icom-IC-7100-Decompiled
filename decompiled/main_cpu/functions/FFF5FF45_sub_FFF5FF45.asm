; ============================================================================
; Function: sub_FFF5FF45
; Address:  0xFFF5FF45 - 0xFFF5FF4D (size=8 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Jump]
; ============================================================================

sub_FFF5FF45:
  ; XREF IN: 0xFFF876CC(Data_Offset)
  FFF5FF45  A889              mov.l   arg_8[sp], r1
  FFF5FF47  6602              mov.l   #0, r2
  FFF5FF49  04A29301          bra.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
