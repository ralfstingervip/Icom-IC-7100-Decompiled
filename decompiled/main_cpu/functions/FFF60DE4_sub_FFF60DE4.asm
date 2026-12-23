; ============================================================================
; Function: sub_FFF60DE4
; Address:  0xFFF60DE4 - 0xFFF60DEC (size=8 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Jump]
; ============================================================================

sub_FFF60DE4:
  ; XREF IN: 0xFFF876F0(Data_Offset)
  FFF60DE4  A902              mov.l   arg_C[sp], r2
  FFF60DE6  A889              mov.l   arg_8[sp], r1
  FFF60DE8  04038501          bra.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
