; ============================================================================
; Function: sub_FFF60D7D
; Address:  0xFFF60D7D - 0xFFF60D85 (size=8 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78E48 (sub_FFF78E48) [Code_Near_Jump]
; ============================================================================

sub_FFF60D7D:
  ; XREF IN: 0xFFF876E0(Data_Offset)
  FFF60D7D  A902              mov.l   arg_C[sp], r2
  FFF60D7F  A889              mov.l   arg_8[sp], r1
  FFF60D81  04C78001          bra.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
